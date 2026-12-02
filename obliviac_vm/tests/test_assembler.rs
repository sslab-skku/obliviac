#![cfg(test)]
#![allow(unused)]
use anyhow::Result;
use obv::oarch::{assembler::assemble, codec::Program};
use std::{env::temp_dir, fs, path::PathBuf};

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
