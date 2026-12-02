use std::collections::{HashMap, VecDeque};

use anyhow::{bail, Context, Result};

use super::{codec::Program, ImmType, OpCode};

#[derive(Debug, Clone)]
struct ParsedOp {
    op: OpCode,
    /// Imm value might be a label or a number
    imm: Option<String>,
}

impl ParsedOp {
    fn get_size(&self) -> usize {
        let op_size = 1;
        let imm_size = self.op.get_imm_size();
        op_size + imm_size
    }
}

struct ParsedOps {
    pub ops: Vec<ParsedOp>,
    pub size: usize,
}

impl ParsedOps {
    fn new() -> Self {
        Self {
            ops: vec![],
            size: 0,
        }
    }

    /// Push op
    fn push(&mut self, op: ParsedOp) {
        self.size += op.get_size();
        self.ops.push(op);
    }

    /// Pad with NOPs to align to n_align - off
    fn _align_to(&mut self, n_align: i64, off: i64) {
        while (self.size as i64 + off) % n_align != 0 {
            self.ops.push(ParsedOp {
                op: OpCode::NOP,
                imm: None,
            });
            self.size += 1;
        }
    }
}

// #[derive(Debug, Clone)]
// struct ParsedData {
//     elem_type: String,
//     elem_num: usize,
//     elem_strs: Vec<String>,
// }

// impl ParsedData {
//     fn get_size(&self) -> Result<usize> {
//         let elem_size = match self.elem_type.as_str() {
//             "u32" => 4,
//             "u16" => 2,
//             "u8" => 1,
//             _ => bail!("Unsupported data type: {}", self.elem_type),
//         };
//         Ok(self.elem_num * elem_size)
//     }
// }

pub struct LineTokens {
    tokens: Vec<String>,
    line_num: u32,
    _comment: String,
}

impl LineTokens {
    pub fn from_line(line: &str, line_num: u32) -> Self {
        let mut tokens = vec![];
        let (line, comment) = line.split_once(";").unwrap_or((line, ""));

        // TODO: handle literal strings

        let line = line.trim();
        for tok in line.split_whitespace() {
            tokens.push(tok.to_string());
        }
        Self {
            tokens,
            line_num,
            _comment: comment.to_string(),
        }
    }

    pub fn get_label(&self) -> Option<String> {
        if self.tokens[0].ends_with(':') {
            Some(self.tokens[0].strip_suffix(':').unwrap().to_string())
        } else {
            None
        }
    }
}

// pub fn show_error(orig_txt: &str, line_toks: &LineTokens, msg: &str) -> Result<()> {
//     let mut lines = orig_txt.lines().collect::<Vec<_>>();
//     lines.insert(line_toks.line_num as usize, format!("{}", msg));
//     for line in lines {
//         eprintln!("{}", line);
//     }
//     bail!(msg)
// }

fn parse_u32(s: &str) -> Result<u32> {
    let s = s.replace('_', "");

    let num = if s.starts_with("0b") {
        u32::from_str_radix(s.strip_prefix("0b").unwrap(), 2)?
    } else if s.starts_with("0x") {
        u32::from_str_radix(s.strip_prefix("0x").unwrap(), 16)?
    } else if s.starts_with("-") {
        s.strip_prefix("-")
            .unwrap()
            .parse::<u32>()?
            .overflowing_neg()
            .0
    } else {
        s.parse::<u32>()?
    };
    Ok(num)
}

fn parse_s8(s: &str) -> Result<i8> {
    let s = s.replace('_', "");
    let num = if s.starts_with("0b") {
        i8::from_str_radix(s.strip_prefix("0b").unwrap(), 2)?
    } else if s.starts_with("0x") {
        i8::from_str_radix(s.strip_prefix("0x").unwrap(), 16)?
    } else {
        s.parse::<i8>()?
    };
    Ok(num)
}

fn parse_u8(s: &str) -> Result<u8> {
    let s = s.replace('_', "");
    let num = if s.starts_with("0b") {
        u8::from_str_radix(s.strip_prefix("0b").unwrap(), 2)?
    } else if s.starts_with("0x") {
        u8::from_str_radix(s.strip_prefix("0x").unwrap(), 16)?
    } else {
        s.parse::<u8>()?
    };
    Ok(num)
}

pub fn assemble(txt: &str) -> Result<Program> {
    // let orig_txt_lines = txt.lines().collect::<Vec<_>>();
    let mut code_lines: Vec<LineTokens> = vec![];
    let mut data_lines: Vec<LineTokens> = vec![];

    // -----------------------------------------------------------------------------------------
    //                          Parse sections and collect lines
    // -----------------------------------------------------------------------------------------
    enum Section {
        None,
        Code,
        Data,
    }
    let mut current_section = Section::None;
    let mut line_num = 0;

    for line in txt.lines() {
        line_num += 1;
        let line = line.trim();
        if line.is_empty() || line.starts_with(';') {
            continue;
        }

        // Skip section markers
        if line == "!CODE:" {
            current_section = Section::Code;
            continue;
        } else if line == "!DATA:" {
            current_section = Section::Data;
            continue;
        }

        let line_tokens = LineTokens::from_line(line, line_num);

        match current_section {
            Section::Code => {
                code_lines.push(line_tokens);
            }
            Section::Data => {
                data_lines.push(line_tokens);
            }
            Section::None => {
                bail!(
                    "Found content before !CODE: or !DATA: section markers at line {}",
                    line_num
                );
            }
        }
    }

    // -----------------------------------------------------------------------------------------
    //                                     Parse code lines
    // -----------------------------------------------------------------------------------------
    // let mut addr = 0;
    let mut code_labels = HashMap::new();
    let mut func_labels: Vec<String> = Vec::new();

    let mut parsed_ops = ParsedOps::new();

    let local_label_markers = ['.', '\''];

    for line_toks in code_lines {
        let tokens = line_toks.tokens.clone();
        let (tok0, tok_rest) = tokens.split_first().unwrap();

        // Handle Label
        if let Some(label) = tok0.strip_suffix(':') {
            let label_prefix = label.chars().next().unwrap();
            let label = match label_prefix {
                '@' => {
                    func_labels.push(label.to_string());
                    label.to_string()
                }
                // rewrite '<label> into @<cur_func>'<label>
                '\'' | '.' => {
                    let cur_func = func_labels.last()
                        .context("No function label defined. \n\t['.]<label>:' must be preceded by '@<func_label>:'")?;
                    format!("{}{}", cur_func, label)
                }
                _ => {
                    bail!(
                        "Failed to parse label ' {label} '. Expected @<func_label>: or ['.]<label>: at line {}",
                        line_toks.line_num
                    );
                }
            };

            if code_labels.contains_key(&label) {
                bail!("Label {} already defined", label);
            }
            code_labels.insert(label.to_string(), parsed_ops.size);
            continue;
        }

        // Handle Op
        let op = match tok0.to_ascii_uppercase().parse::<OpCode>() {
            Ok(op) => op,
            Err(_) => {
                bail!("Invalid opcode: {}", tok0);
            }
        };

        // - Handle Imm

        // Preprocess tok_rest

        // Remove '`' comments
        let tok_rest = tok_rest
            .iter()
            .map(|s| s.split('`').next().unwrap())
            .collect::<Vec<_>>();

        // Convert local labels
        // 'label -> @cur_func'label
        // .label -> @cur_func.label
        let mut imms: VecDeque<String> = tok_rest
            .iter()
            .map(
                |s| match local_label_markers.contains(&s.chars().next().unwrap()) {
                    true => format!("{}{}", func_labels.last().unwrap(), s),
                    false => s.to_string(),
                },
            )
            .collect();

        let imm = match op.get_imm_type() {
            Some(_imm_type) => Some(
                imms.pop_front()
                    .context(format!("No immediate value provided for opcode: {}", tok0))?,
            ),
            None => None,
        };

        // Process rest pseudo immediates
        for tok in imms {
            // Pseudo Local imm
            let opcode = if tok.starts_with("$") {
                OpCode::LOCAL_GET
            }
            // Pseudo Const imm
            else {
                OpCode::CONST
            };
            let op = ParsedOp {
                op: opcode,
                imm: Some(tok.to_string()),
            };
            // addr += op.get_size();
            parsed_ops.push(op);
        }

        let parsed_op = ParsedOp { op, imm };
        parsed_ops.push(parsed_op.clone());
        // addr += parsed_op.get_size();
    }

    // -----------------------------------------------------------------------------------------
    //                                      Parse data lines
    // -----------------------------------------------------------------------------------------
    let mut data_bytes: Vec<u8> = Vec::new();
    let mut data_labels = HashMap::new();
    // let base_addr = parsed_ops.size;
    let base_addr = 0;
    // Create a regex that captures a type (word characters) and a number (digits) inside brackets
    {
        // Capture `TYPE=`
        let re_atom = regex::Regex::new(r"^(\w+)=$").unwrap();

        // Capture `TYPE[]=`
        let re_arr_no_num = regex::Regex::new(r"^(\w+)\[\]=$").unwrap();

        // Capture `TYPE[NUM]=`
        let re_arr = regex::Regex::new(r"^(\w+)\[(\d+)\]=$").unwrap();

        for line_toks in data_lines {
            let tokens = line_toks.tokens.clone();
            let (tok0, tok_rest) = tokens.split_first().unwrap();

            // Handle Label
            if let Some(label) = tok0.strip_suffix(':') {
                if data_labels.contains_key(label) {
                    bail!("Label {} already defined", label);
                }
                data_labels.insert(label.to_string(), base_addr + data_bytes.len());
                continue;
            }

            // Handle Data

            // TODO: Reshape tok_rest for char[]= "aaa.....aa"

            // Reshape `TYPE=` into `TYPE[1]=`
            let tok0 = match re_atom.captures(tok0) {
                Some(caps) => format!("{}[1]=", caps.get(1).unwrap().as_str()),
                None => tok0.to_string(),
            };

            // Reshape `TYPE[]=` into `TYPE[NUM]=`
            let tok0 = match re_arr_no_num.captures(tok0.as_str()) {
                Some(caps) => format!("{}[{}]=", caps.get(1).unwrap().as_str(), tok_rest.len()),
                None => tok0.to_string(),
            };

            // Final: Parse `TYPE[NUM]=`
            match re_arr.captures(tok0.as_str()) {
                Some(caps) => {
                    let dtype = caps.get(1).unwrap().as_str();
                    let num = caps.get(2).unwrap().as_str().parse::<usize>()?;
                    macro_rules! impl_re_match {
                        ($type:ty, $func:expr) => {{
                            let mut vals: Vec<$type> = tok_rest
                                .iter()
                                .map(|s| $func(s))
                                .collect::<Result<Vec<$type>, _>>()?;
                            if vals.len() > num {
                                bail!("Too many elements for {}", dtype);
                            }
                            vals.resize(num, 0);
                            for val in vals {
                                data_bytes.extend_from_slice(&val.to_le_bytes());
                            }
                        }};
                    }
                    match dtype {
                        "hex" => {
                            let mut val: Vec<u8> = tok_rest
                                .iter()
                                .map(|s| u8::from_str_radix(s, 16).unwrap())
                                .collect();
                            val.resize(num, 0);
                            data_bytes.extend_from_slice(&val);
                        }
                        "char" => {
                            unimplemented!();
                        }
                        "u32" => impl_re_match!(u32, parse_u32),
                        "u16" => unimplemented!(),
                        "u8" => impl_re_match!(u8, parse_u8),
                        "s32" => unimplemented!(),
                        "s16" => unimplemented!(),
                        "s8" => impl_re_match!(i8, parse_s8),
                        _ => {
                            bail!("Unsupported data type: {:?}", tok0);
                        }
                    };
                }
                None => {
                    bail!("Invalid data definition: {}", tok0);
                }
            }
        }
    }

    // -----------------------------------------------------------------------------------------
    //                                      Write code bytes
    // -----------------------------------------------------------------------------------------
    let mut code_bytes = Vec::new();
    for op in parsed_ops.ops {
        // Write 1byte opcode
        code_bytes.push(op.op as u8);

        // Current ops with imm: CONST32, CONST16, CONST8,LOCAL_GET, LOCAL_SET
        // TODO: Generalize imm parsing
        if let Some(imm_str) = op.imm {
            // Process imm_str
            let imm_str = match code_labels.get(imm_str.as_str()) {
                // If imm is a label
                Some(imm_val) => imm_val.to_string(),

                None => {
                    match data_labels.get(imm_str.as_str()) {
                        Some(imm_val) => imm_val.to_string(),
                        None => {
                            // If imm is a local
                            if imm_str.starts_with("$") {
                                imm_str.strip_prefix("$").unwrap().to_string()
                            }
                            // Just a number
                            else {
                                imm_str.to_string()
                            }
                        }
                    }
                }
            };
            let imm_str = imm_str.as_str();

            use ImmType::*;
            let imm_vals = match op.op.get_imm_type() {
                Some(imm_type) => match imm_type {
                    // CONST
                    U32 => parse_u32(imm_str)
                        .context(format!("Invalid immediate value: {}", imm_str))?
                        .to_le_bytes().to_vec()
                        ,
                    // Local Get/Set
                    S8 => parse_s8(imm_str)
                        .context(format!("Invalid immediate value: {}", imm_str))?
                        .to_le_bytes()
                        .to_vec(),
                    //
                    U16 => todo!(),
                    U8 => todo!(),
                    S32 => todo!(),
                    S16 => todo!(),
                },
                None => bail!("Op {:?} cannot have immediate value", op.op),
            };

            code_bytes.extend_from_slice(&imm_vals);
        }
    }

    // Data bytes are already written

    Ok(Program::new(
        code_bytes,
        data_bytes,
        code_labels,
        data_labels,
    ))
}

#[cfg(test)]
mod tests {
    use std::{env::temp_dir, fs, path::PathBuf};

    use super::*;

    fn test_dir() -> Result<PathBuf> {
        let tmpdir = temp_dir().as_path().join("test_dir");
        fs::create_dir_all(&tmpdir)?;

        Ok(tmpdir)
    }

    #[test]
    fn parse_vasm_t01() -> Result<()> {
        let txt = r#"
!CODE:
@func_label:     
    const 1
    CONST 2 
    ADD 
"#;
        let _code = assemble(txt)?;
        Ok(())
    }

    fn tmpl_01(s: &str) -> String {
        format!(
            r#"

        !CODE:
        @func_label:
        {}

        "#,
            s
        )
    }

    fn tmpl_01_a(s0: &str, s1: &str) -> String {
        tmpl_01(
            format!(
                r#"
        const {}
        const {}
        ADD"#,
                s0, s1
            )
            .as_str(),
        )
    }

    #[test]
    fn parse_vasm_t02() -> Result<()> {
        let code1 = assemble(
            tmpl_01(
                r#"
        const 1
        CONST 2 
        ADD 
        "#,
            )
            .as_str(),
        )?;

        let code2 = assemble(
            tmpl_01(
                r#"
        ADD  1 2
        "#,
            )
            .as_str(),
        )?;

        assert_eq!(code1, code2);

        let code3 = assemble(tmpl_01_a("1", "2").as_str())?;
        let code4 = assemble(tmpl_01_a("0x1", "2").as_str())?;
        let code5 = assemble(tmpl_01_a("0b1", "2").as_str())?;
        assert_eq!(code3, code4);
        assert_eq!(code3, code5);

        Ok(())
    }

    #[test]
    fn parse_vasm_t10() -> Result<()> {
        let txt = r#"
        !CODE:
        @add_u32:
            'entry:
            const @g1 ; Just a comment
            const @g2
            ADD
            'exit:

        !DATA:
        @g0:
        hex[]= 00 14 15 00 11

        @g1:
        u32= 1447

        @u1:
        u8= 12

        @data0:
        u8[1000]= 00

        @g2:
        hex[]= 43 21 00 00

        @g3:
        s8[]= -10 -20

        @g4:
        u8[]= 10 20

        "#;
        let code = assemble(txt)?;

        // Test Save & Load
        let tmpdir = test_dir()?;
        let bin_path = tmpdir.join("test.bin");
        code.save(bin_path.to_str().unwrap())?;

        let code = Program::from_bin_file(bin_path)?;

        println!("{}", code.info());

        let g1: u32 = code.read_u32("@g1")?;
        println!("g1: {}", g1);
        assert_eq!(g1, 1447);

        let g2: u32 = code.read_u32("@g2")?;
        println!("g2: {:x}", g2);
        assert_eq!(g2, 0x2143);

        let g2: Vec<u8> = code.read("@g2", 2)?;
        println!("g2: {:?}", g2);
        assert_eq!(g2, vec![0x43, 0x21]);

        let g3: Vec<i8> = code.read("@g3", 2)?;
        println!("g3: {:?}", g3);
        assert_eq!(g3, vec![-10, -20]);

        let g3_u8: Vec<u8> = code.read("@g3", 2)?;
        println!("g3_u8: {:?}", g3_u8);
        assert_eq!(g3_u8, vec![-10_i8 as u8, -20_i8 as u8]);

        assert_eq!(code.sym("@g2")? - code.sym("@data0")?, 1000);

        Ok(())
    }

    #[test]
    fn parse_vasm_t11() -> Result<()> {
        let txt = r#"
        !CODE:
        @add_u32:
            'entry:
            const @u1 ; Just a comment
            const @g2
            ADD
            'exit:

        !DATA:
        @g0:
        hex[]= 00 14 15 00 11

        @u1:
        u8= 12

        @g2:
        hex[]= 43 21 00 00
        "#;
        let code = assemble(txt)?;
        println!("{}", code.info());
        Ok(())
    }
    #[test]
    fn test_parse_num_str() -> Result<()> {
        assert_eq!(parse_u32("0b1010")?, 10);
        assert_eq!(parse_u32("0b1_010")?, 10);
        assert_eq!(parse_u32("10")?, 10);
        assert_eq!(parse_u32("-10")?, -10_i32 as u32);
        assert_eq!(parse_u32("0x___10")?, 16);

        assert_eq!(parse_u32("0xffff_ffff")?, -1_i32 as u32);
        assert_eq!(parse_u32("0x1")?, 1_i32 as u32);

        assert_eq!(parse_u32("-00008")? as i8, -8_i8);

        parse_s8("1000000000").expect_err("should be error");
        parse_s8("0xff").expect_err("should be error");
        parse_s8("0x7f")?;

        Ok(())
    }
}
