use crate::data_helper;
use anyhow::{anyhow, bail, Result};
use colored::Colorize;
use log::info;
use obv::oarch::Program;
use obv::omachine::machine::data;
use std::collections::{HashMap, HashSet};
use std::fs::File;
use std::io::Write;
use std::path::Path;
// use log::{info, warn};

// Import necessary items from wasmparser 0.226.0.
use wasmparser::{
    DataSectionReader,
    ElementItems,
    ElementKind,
    ElementSectionReader,
    ExportSectionReader,
    FuncType,
    FunctionBody,
    FunctionSectionReader,
    GlobalSectionReader,
    ImportSectionReader,
    Operator,
    Parser,
    Payload,
    RefType,
    Table,
    TableSectionReader,
    TableType,
    // Section reader traits are implemented so we can use iterator-style loops.
    TypeSectionReader,
    ValType,
};

// Configs //////////////////////////////////
const USE_SEEK_SP: bool = false;
const DEBUG_PRINT: bool = false;
//////////////////////////////////////////////////////

/// A simple label generator that produces unique labels.
pub struct LabelGenerator {
    counter: usize,
}

impl LabelGenerator {
    pub fn new() -> Self {
        Self { counter: 0 }
    }

    pub fn next(&mut self, prefix: &str) -> String {
        let label = format!("{}{}", prefix, self.counter);
        self.counter += 1;
        label
    }
}

/// Simple metadata about a function's characteristics
#[derive(Debug, Clone)]
pub struct FunctionMetadata {
    /// Whether the function uses global.set
    pub use_global_set: bool,
    /// Whether the function uses store with offset
    pub use_store_with_offset: bool,
    /// Whether the function uses br_table
    pub use_brtable: bool,
    /// Whether the function uses indirect call
    pub use_indirect_call: bool,
    /// Bitmap for tracking uninitialized locals (0 = used without initialization)
    pub initial_local_set_bitmap: Vec<bool>,
    pub uninitialized_local_get_bitmap: Vec<bool>,
}

impl FunctionMetadata {
    pub fn new(local_count: usize) -> Self {
        Self {
            use_global_set: false,
            use_store_with_offset: false,
            use_brtable: false,
            use_indirect_call: false,
            initial_local_set_bitmap: vec![false; local_count],
            uninitialized_local_get_bitmap: vec![false; local_count],
        }
    }
}

/// Our transpiler structure.
#[derive(Debug)]
pub struct WasmToObvTranspiler {
    pub func_index: usize,
    pub func_count: u32,
    pub func_types: Vec<FuncType>,
    pub func_type_indices: Vec<u32>,
    pub memory_info: Option<(u64, u64)>, // (initial_pages, maximum_pages)
    pub func_names: HashMap<u32, String>, // Map function index to exported name
    pub global_exports: HashMap<String, u32>, // Map exported name to global index
    pub tables: Vec<(u32, u32, Vec<Option<u32>>)>, // (initial_size, max_size, elements)
    pub element_segments: Vec<(u32, u32, Vec<u32>)>, // (table_idx, offset, function_indices)
    // pub globals: Vec<(usize, i32)>, // (index, initial_value)
    output: Vec<String>,
    dbg_logs: Vec<String>,
    unimplemented_ops: HashSet<String>, // Change to HashSet
    /// Metadata for each function
    pub function_metadatas: Vec<FunctionMetadata>,
    pub use_indirect_call: bool,
    pub use_select: bool,
}

impl WasmToObvTranspiler {
    /// Smartly convert a file into a Program, depending on the file extension
    pub fn file_into_program(file_path: &str) -> Result<Program> {
        // Get file extension
        let ext = Path::new(file_path).extension().unwrap_or_default();
        let prog = match ext.to_str() {
            Some("wat") => {
                let wat_str = std::fs::read_to_string(file_path)?;
                let mut transpiler = WasmToObvTranspiler::new()?;
                transpiler.parse_wat(&wat_str)?;
                transpiler.into_obv_program()?
            }
            Some("wasm") => {
                let wasm_bytes = std::fs::read(file_path)?;
                let mut transpiler = WasmToObvTranspiler::new()?;
                transpiler.parse_wasm(&wasm_bytes)?;
                transpiler.into_obv_program()?
            }
            Some("asm") => {
                let asm_str = std::fs::read_to_string(file_path)?;
                Program::from_asm_str(&asm_str)?
            }
            _ => {
                return Err(anyhow!("Unsupported file extension: {:?}", ext));
            }
        };
        Ok(prog)
    }

    pub fn new() -> Result<Self> {
        Ok(Self {
            func_index: 0,
            func_count: 0,
            func_types: Vec::new(),
            func_type_indices: Vec::new(),
            memory_info: None,
            func_names: HashMap::new(),
            global_exports: HashMap::new(),
            tables: Vec::new(),
            element_segments: Vec::new(),
            // globals: Vec::new(),
            output: Vec::new(),
            dbg_logs: Vec::new(),
            unimplemented_ops: HashSet::new(),
            function_metadatas: Vec::new(),
            use_indirect_call: false,
            use_select: false,
        })
    }

    pub fn output_string(&self) -> String {
        self.output.join("\n")
    }

    /// Save the output and debug logs into path_base_{obv.asm, debug.txt}
    pub fn save_results_into_file(&self, path_base: &str) -> Result<()> {
        let output_path = format!("{}_obv.asm", path_base);
        let debug_path = format!("{}_debug.txt", path_base);
        let mut output_file = File::create(&output_path)?;
        let mut debug_file = File::create(&debug_path)?;
        for line in self.output.iter() {
            writeln!(output_file, "{}", line)?;
        }
        for line in self.dbg_logs.iter() {
            writeln!(debug_file, "{}", line)?;
        }
        Ok(())
    }

    /// Save the output and debug logs into path_base_{obv.asm, debug.txt}
    pub fn save_obv(&self, output_path: &str) -> Result<()> {
        let mut output_file = File::create(&output_path)?;
        for line in self.output.iter() {
            writeln!(output_file, "{}", line)?;
        }
        Ok(())
    }

    fn write_line(&mut self, line: &str) -> Result<()> {
        self.output.push(line.to_string());
        Ok(())
    }

    fn write_with_target_stack_depth(&mut self, line: &str, target_depth: i32) -> Result<()> {
        if !self.output.is_empty() {
            let len = self.output.len() - 1;

            // Find insertion point by traversing backwards until we hit target_depth
            let mut insert_idx = len;
            while insert_idx > 0 {
                let line = &self.output[insert_idx - 1];
                if let Some(depth_pos) = line.rfind("; stack_depth = ") {
                    let rest = &line[depth_pos + 16..];
                    let depth_end = rest
                        .find(|c: char| !(c.is_ascii_digit() || c == '-'))
                        .unwrap_or(rest.len());
                    if let Ok(depth) = rest[..depth_end].trim().parse::<i32>() {
                        if depth == target_depth {
                            // Found matching depth, insert after this line
                            // insert_idx += 1;
                            break;
                        }
                    }
                }
                insert_idx -= 1;
            }

            // Insert the new line after finding correct depth
            self.output.insert(insert_idx, line.to_string());
        } else {
            panic!("No lines to insert before");
        }
        Ok(())
    }

    fn write_debug(&mut self, line: &str) -> Result<()> {
        self.dbg_logs.push(line.to_string());
        Ok(())
    }

    fn generate_indirect_call_wrapper_function(&mut self) -> Result<()> {
        if (self.tables.len() == 0) {
            return Ok(());
        }

        let call_table = &self.tables[0];
        let size = call_table.0;
        let max_size = call_table.1;
        let elements = call_table.2.clone();
        if (size != max_size) {
            panic!("Table size mismatch");
        }
        let mut indent = 0;
        let mut writer = FunctionWriter::new(self, indent);
        writer.label("@indirect_call_wrapper", Some(0), None)?;
        indent += 1;
        for call_idx in 0..size {
            writer.label(
                &format!(".call_block_{}_start", call_idx),
                Some(indent),
                None,
            )?;
            indent += 1;
        }

        for call_idx in 0..size {
            writer.push_op(&format!("LOCAL_GET -1"), Some(indent), None)?;
            writer.push_op(&format!("CONST {}", call_idx), Some(indent), None)?;
            writer.binary_op("EQ", Some(indent), None)?;
            writer.pop();
            writer.op_with_label(
                "JIF",
                &format!(".call_block_{}_end", call_idx),
                Some(indent),
                None,
            )?;
        }
        writer.write_line(
            "EXIT",
            Some(indent),
            Some("No Matching Call Index in Table"),
        )?;

        for call_idx in (0..size).rev() {
            indent -= 1;
            writer.label(&format!(".call_block_{}_end", call_idx), Some(indent), None)?;
            writer.seek_sp(-1);
            writer.write_line(&format!("SEEK_SP -1"), Some(indent), None)?;
            if (elements[call_idx as usize] != None) {
                let target = writer.get_function_name(elements[call_idx as usize].unwrap());
                writer.write_line(&format!("CALL @{}", target), Some(indent), None)?;
                writer.write_line("RET", Some(indent), None)?;
            } else {
                writer.write_line(
                    "EXIT",
                    Some(indent),
                    Some("No Matching Call Index in Table"),
                )?;
            }
        }
        writer.write_line("", None, None)?;
        writer.write_line("", None, None)?;

        Ok(())
    }

    fn write_preliminary_functions(&mut self) -> Result<()> {
        let select_func = r#"@select:
    ; select(condition, first, second) -> result
    ; if condition is non-zero, return first, otherwise return second
    LOCAL_GET $-1  ; condition

    JZ .select_false
        LOCAL_GET $-3  ;
        JMP .select_end
    .select_false:
        LOCAL_GET $-2  ;
    .select_end:
    LOCAL_SET $-3
    ; SEEK_SP -2  ;
    RET

"#;
        let i32_clz_func = r#"@i32_clz:
    ; i32_clz(value) -> result
    ; Count leading zeros in a 32-bit integer
    SEEK_SP 2
    CONST 0
    LOCAL_SET $0
    CONST -2147483648
    LOCAL_SET $1
    .block_0_start: ;; label = @1
        .loop_0_start: ;; label = @2
            LOCAL_GET $1
            CONST 0
            EQ
            JIF .block_0_end ;relative depth = 1
            LOCAL_GET $-1
            LOCAL_GET $1
            AND
            CONST 0
            NE
            JIF .block_0_end ;relative depth = 1
            LOCAL_GET $0
            CONST 1
            ADD
            LOCAL_SET $0
            LOCAL_GET $1
            CONST 1
            SHR_U
            LOCAL_SET $1
            JMP .loop_0_start ;relative depth = 0
        .loop_0_end:
    .block_0_end:
    LOCAL_GET $0
    LOCAL_SET $-1
    ; SEEK_SP -2
    RET

"#;
        self.write_line(select_func)?;
        // self.write_line(i32_clz_func)?;
        Ok(())
    }

    pub fn parse_wat(&mut self, wat_str: &str) -> Result<()> {
        let wasm_bytes = wat::parse_str(wat_str)?;
        self.parse_wasm(&wasm_bytes)
    }

    /// Parses the WASM bytes and fills in our internal state.
    pub fn parse_wasm(&mut self, wasm_bytes: &[u8]) -> Result<()> {
        let parser = Parser::new(0);
        let mut globals: Vec<(usize, i32)> = Vec::new();
        let mut unimplemented_counts: HashMap<String, u32> = HashMap::new();
        let mut data_entries: Vec<(u32, Vec<u8>)> = Vec::new();

        // First Pass to track function metadata
        for payload in parser.parse_all(wasm_bytes) {
            let payload = payload?;
            match payload {
                Payload::Version {
                    num,
                    encoding,
                    range,
                } => {
                    // The version marker; usually 1 (for MVP).
                    self.write_debug(&format!("Version: {:?} {:?}", num, encoding))?;
                    // check if it's mvp
                    if num != 1 {
                        return Err(anyhow!("Unsupported WASM version: {}", num));
                    }
                }
                Payload::TypeSection(types) => {
                    self.write_debug(
                        "========== Type Section =================================================",
                    )?;
                    self.handle_type_section(types)?;
                }
                Payload::ImportSection(imports) => {
                    self.write_debug("========== Import Section =================================================")?;
                    // If there are imports, return error
                    // return Err(anyhow!("Import section found"));
                    // self.handle_import_section(imports)?;
                    panic!("Import section found");
                }
                Payload::ExportSection(exports) => {
                    self.write_debug("========== Export Section =================================================")?;
                    self.handle_export_section(exports)?;
                }
                Payload::FunctionSection(funcs) => {
                    self.write_debug("========== Function Section =================================================")?;
                    self.func_count = funcs.count();
                    self.handle_function_section(funcs)?;
                }
                Payload::CodeSectionStart { count, .. } => {
                    self.write_debug(
                        "========== Code Section =================================================",
                    )?;
                    self.write_debug(&format!(
                        "Found code section with {} function bodies.",
                        count
                    ))?;
                }
                Payload::CodeSectionEntry(body) => {
                    self.write_debug("========== Code Section Entry =================================================")?;
                    self.scan_func(body)?;
                }
                Payload::MemorySection(memory_section) => {
                    self.write_debug("========== Memory Section =================================================")?;
                    let header_msg = format!(
                        "{:<10} {:<10} {:<10}",
                        "initial", "maximum", "page_size_log2"
                    )
                    .underline();
                    self.write_debug(&format!("\t {}", header_msg))?;
                    let mut memory_count = 0;
                    for memory_type in memory_section {
                        let memory_type = memory_type?;
                        let row = format!(
                            "{:<10} {:<10} {:<10}",
                            memory_type.initial,
                            format!("{:?}", memory_type.maximum),
                            format!("{:?}", memory_type.page_size_log2)
                        );
                        self.write_debug(&format!("\t {row}"))?;
                        // Store memory info
                        if memory_count == 0 {
                            self.memory_info = Some((
                                memory_type.initial,
                                memory_type.maximum.unwrap_or(u64::MAX),
                            ));
                        }
                        memory_count += 1;
                    }
                    if memory_count > 1 {
                        panic!(
                            "Multiple memories not supported (found {} memories)",
                            memory_count
                        );
                    }
                }
                Payload::GlobalSection(global_section) => {
                    self.write_debug("========== Global Section =================================================")?;
                    let header_msg =
                        format!("{:<60} {:<40}", "init_expr".underline(), "type".underline());
                    self.write_debug(&format!("\t {}", header_msg))?;

                    for (i, global) in global_section.into_iter().enumerate() {
                        let global = global?;
                        let init_expr = &global.init_expr;
                        let ty = &global.ty;

                        // Write debug info
                        let row = format!(
                            "{:<60} {:<40}",
                            format!("{:?}", init_expr),
                            format!("{:?}", ty)
                        );
                        self.write_debug(&format!("\t {row}"))?;

                        // Check if the type is i32
                        if ty.content_type != wasmparser::ValType::I32 {
                            self.write_debug(&format!(
                                "** ERROR: Unsupported global type: {:?}",
                                ty.content_type
                            ))?;
                            panic!("Unsupported global type: {:?}", ty.content_type);
                            continue;
                        }

                        // Extract the initial value from the init_expr
                        let mut reader = init_expr.get_operators_reader();
                        let value = match reader.into_iter().next() {
                            Some(Ok(wasmparser::Operator::I32Const { value })) => value,
                            _ => bail!("Unsupported global initializer: {:?}", init_expr),
                        };

                        globals.push((i, value));
                    }
                }
                Payload::DataSection(data_reader) => {
                    self.write_debug(
                        "========== Data Section =================================================",
                    )?;
                    // Store data entries for later use
                    for (i, data) in data_reader.into_iter().enumerate() {
                        let data = data?;
                        match data.kind {
                            wasmparser::DataKind::Active {
                                memory_index,
                                offset_expr,
                            } => {
                                let offset = data_helper::evaluate_offset_expr(&offset_expr)?;
                                data_entries.push((offset, data.data.to_vec()));
                            }
                            wasmparser::DataKind::Passive => {
                                data_entries.push((0, data.data.to_vec()));
                            }
                        }
                    }
                }
                Payload::ElementSection(element_section) => {
                    self.write_debug("========== Element Section =================================================")?;
                    self.handle_element_section(element_section)?;
                }
                Payload::TableSection(table_section) => {
                    self.write_debug("========== Table Section =================================================")?;
                    self.handle_table_section(table_section)?;
                }
                // Skip other payloads (custom sections, etc.)
                _ => {
                    self.write_debug(&format!("Skipping payload: {:?}", payload))?;
                }
            }
        }

        // Transpile functions
        let parser = Parser::new(0);
        self.func_index = 0;
        for payload in parser.parse_all(wasm_bytes) {
            let payload = payload?;
            match payload {
                Payload::CodeSectionStart { count, .. } => {
                    self.write_line("!CODE:")?;
                    if (self.use_select) {
                        self.write_preliminary_functions()?;
                    }
                    if (self.use_indirect_call) {
                        self.generate_indirect_call_wrapper_function()?;
                    }
                }
                Payload::CodeSectionEntry(body) => {
                    self.transpile_func(body)?;
                }
                Payload::End(_) => {
                    self.write_debug("Done reading WASM module.")?;

                    // Write data section first
                    self.write_line("\n\n!DATA:")?;

                    // Calculate initial allocation size based on first data entry's offset
                    let initial_size = if let Some((offset, _)) = data_entries.first() {
                        *offset
                    } else {
                        0
                    };
                    if initial_size > 0 && initial_size < 64 {
                        panic!("Initial size is smaller than 64 {}", initial_size);
                    }

                    let mut global_offset: u32 = 0;
                    let max_supported_globals = 16;

                    // Check allocation for global
                    //      -> if so allocate on global_allocation array
                    //      -> if not allocate starting from 0

                    if self.global_exports.contains_key("global_allocation") {
                        let global_index = self.global_exports["global_allocation"];
                        for (i, value) in globals.iter() {
                            if *i == global_index as usize {
                                global_offset = *value as u32;
                            }
                        }
                    }

                    if globals.len() > max_supported_globals {
                        panic!("More than 16 globals are not supported");
                    }

                    // Create memory manager
                    let mut memory_manager = MemoryManager::new();

                    for (offset, data) in data_entries.iter() {
                        memory_manager.add_data_slot(*offset, data.clone());
                    }
                    if global_offset > 0 {
                        memory_manager
                            .add_global_slot(global_offset, (max_supported_globals * 4) as u32);
                    }

                    let mut dummy_counter = 0;
                    let mut data_counter = 0;
                    let mut cur_pos: u64 = 0;
                    let mut is_global_written = false;

                    if global_offset == 0 {
                        const DEFAULT_GLOBAL_OFFSET: u32 = 0;
                        // self.write_line(&format!(
                        //     "@global_offset:\n    u8[{}]= 0",
                        //     DEFAULT_GLOBAL_OFFSET
                        // ))?;
                        cur_pos += DEFAULT_GLOBAL_OFFSET as u64;
                        // Write globals
                        self.write_line(&format!(
                            ";; Globals pos={} ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;",
                            cur_pos
                        ))?;

                        for (i, value) in globals.iter() {
                            self.write_line(&format!("@global_{}:", i))?;
                            self.write_line(&format!("    u32[1]= {}", value))?;
                            self.write_line("")?;
                            cur_pos += 4;
                        }

                        self.write_line(
                            ";; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;",
                        )?;
                        is_global_written = true;
                    }

                    // Process slots in order
                    for slot in memory_manager.get_slots() {
                        if cur_pos < u64::from(slot.offset) {
                            self.write_line(&format!("@dummy_{}:", dummy_counter))?;
                            self.write_line(&format!(
                                "    u8[{}]= 0",
                                u64::from(slot.offset) - cur_pos
                            ))?;
                            self.write_line("")?;
                            dummy_counter += 1;
                            cur_pos += (u64::from(slot.offset) - cur_pos);
                        }
                        match slot.slot_type {
                            SlotType::Data => {
                                if let Some(data) = &slot.data {
                                    let values: String = data
                                        .iter()
                                        .map(|&b| b.to_string())
                                        .collect::<Vec<_>>()
                                        .join(" ");
                                    self.write_line(&format!("@data_{}:", data_counter))?;
                                    self.write_line(&format!(";pos={}", cur_pos))?;
                                    self.write_line(&format!("    u8[{}]= {}", slot.size, values))?;
                                    self.write_line("")?;
                                    data_counter += 1;
                                    cur_pos += u64::from(slot.size);
                                }
                            }
                            SlotType::Global => {
                                // Write globals
                                self.write_line(
                                    &format!(";; Globals pos={} ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;", cur_pos),
                                )?;

                                for (i, value) in globals.iter() {
                                    self.write_line(&format!("@global_{}:", i))?;
                                    self.write_line(&format!("    u32[1]= {}", value))?;
                                    self.write_line("")?;
                                    cur_pos += 4;
                                }

                                self.write_line(
                                    ";; Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;",
                                )?;
                                is_global_written = true;
                            }
                        }
                    }

                    // Add final dummy allocation if there's remaining memory space
                    if let Some((initial_pages, _)) = self.memory_info {
                        let total_memory = initial_pages * 65536; // 64KB per page
                        let prev_offset_u64 = u64::from(cur_pos);
                        if prev_offset_u64 < total_memory {
                            let remaining = total_memory - prev_offset_u64;
                            self.write_line(&format!("@dummy_{}:", dummy_counter))?;
                            self.write_line(&format!("    u8[{}]= 0 ;{}", remaining, cur_pos))?;
                            self.write_line("")?;
                            dummy_counter += 1;
                            cur_pos += remaining;
                            self.write_line(&format!(";end of data pos={}", cur_pos))?;
                        }
                    }

                    if !is_global_written {
                        self.write_line(
                            "// Globals ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;",
                        )?;
                        for (i, value) in globals.iter() {
                            self.write_line(&format!("@global_{}:", i))?;
                            self.write_line(&format!("    u32[1]= {}", value))?;
                            self.write_line("")?;
                        }
                    }
                }
                _ => {}
            }
        }
        // Count occurrences of unimplemented operators
        for op in self.unimplemented_ops.iter() {
            *unimplemented_counts.entry(op.clone()).or_insert(0) += 1;
        }

        // Print summary of unimplemented operators at the very end
        if !unimplemented_counts.is_empty() {
            self.write_debug("\n========== Unimplemented Operators Summary =================================================")?;
            println!("\n========== Unimplemented Operators Summary =================================================");

            self.write_debug("The following operators were encountered but not implemented:")?;
            println!("The following operators were encountered but not implemented:");

            let mut ops: Vec<_> = unimplemented_counts.iter().collect();
            ops.sort_by(|a, b| b.1.cmp(a.1)); // Sort by count in descending order
            for (op, count) in ops {
                self.write_debug(&format!("  {:?}: {} occurrences", op, count))?;
                println!("  {:?}: {} occurrences", op, count);
            }
            self.write_debug("")?;
            println!("");

            panic!("Unimplemented operators encountered");
        }

        Ok(())
    }

    /// Consumes the transpiler and returns a ObvProgram.
    pub fn into_obv_program(self) -> Result<Program> {
        let txt = self.output.join("\n");
        obv::oarch::assembler::assemble(&txt)
    }

    // --- Section Handlers ---

    fn handle_type_section(&mut self, types: TypeSectionReader) -> Result<()> {
        self.write_debug(&format!("[-] Total types: {}", types.count()))?;
        let header_msg = format!("{:>2} {:<10}", "index".underline(), "type".underline());
        self.write_debug(&format!("\t {}", header_msg))?;
        for (i, ty) in types.into_iter().enumerate() {
            let ty = ty?;
            let mut tys = ty.types();
            if tys.len() != 1 {
                bail!("Expect 1 type in type section, but got {}", tys.len());
            }
            // check if the type is a function
            let ty = tys.next().unwrap().unwrap_func();
            self.func_types.push(ty.clone());
            // let ty_ty = &ty.inner;
            let row = format!("{:>2} {:<10}", i, format!("{:?}", ty));
            self.write_debug(&format!("\t {row}"))?;
        }
        Ok(())
    }

    fn handle_function_section(&mut self, funcs: FunctionSectionReader) -> Result<()> {
        self.write_debug(&format!("[-] Total functions: {}", funcs.count()))?;
        let mut func_type_indices = Vec::new();
        for func in funcs {
            let type_idx = func?;
            func_type_indices.push(type_idx);
            let row = format!(
                "{:<10} {:<10}",
                format!("{:?}", type_idx),
                format!("{:?}", self.func_types[type_idx as usize])
            );
            self.write_debug(&format!("\t {row}"))?;
        }
        // Store the function type indices for later use
        self.func_type_indices = func_type_indices;
        Ok(())
    }

    fn handle_export_section(&mut self, exports: ExportSectionReader) -> Result<()> {
        for export in exports {
            let export = export?;
            self.write_debug(&format!("Export: {:?}", export))?;

            // Handle function exports
            if export.kind == wasmparser::ExternalKind::Func {
                let name = export.name.to_string();
                if name == "select" {
                    panic!("Function name 'select' is reserved and cannot be used");
                }

                if name == "entry" {
                    self.func_names.insert(export.index, name);
                } else {
                    // TODO: Handle other exports
                    self.func_names.insert(export.index, name);
                }
            }
            // Handle global exports
            if export.kind == wasmparser::ExternalKind::Global {
                let name = export.name.to_string();
                self.global_exports.insert(name, export.index);
            }
        }
        Ok(())
    }

    fn handle_table_section(&mut self, tables: TableSectionReader) -> Result<()> {
        self.write_debug(
            "========== Table Section =================================================",
        )?;
        let header_msg = format!(
            "{:<10} {:<10}",
            "initial".underline(),
            "maximum".underline()
        );
        self.write_debug(&format!("\t {}", header_msg))?;

        for table in tables {
            let table = table?;
            // println!("Table: {:?}", table);
            if (table.ty.table64) {
                panic!("64-bit tables are not supported");
            }
            if (table.ty.element_type != RefType::FUNCREF) {
                panic!("Only funcref tables are supported");
            }
            let initial = table.ty.initial as u32;
            let maximum = table.ty.maximum.unwrap_or(u64::MAX) as u32;
            // println!(
            //     "initial: {}, maximum: {} type: {:?}",
            //     initial, maximum, table.ty.element_type
            // );
            let elements = vec![None; initial as usize];
            match table.init {
                wasmparser::TableInit::RefNull => (),
                _ => panic!("Only Null initialized tables are supported"),
            }
            self.tables.push((initial, maximum, elements));
            // Only handle funcref tables for now

            // let initial = match table.init {
            //     wasmparser::TableInit::Fixed(size) => size,
            //     _ => bail!("Only fixed-size tables are supported"),
            // // };
            // let maximum = u32::MAX; // Always use max size for now

            // // Create a vector to store table elements, initialized to None
            // let elements = vec![None; initial as usize];

            // let row = format!(
            //     "{:<10} {:<10}",
            //     format!("{}", initial),
            //     "unlimited"
            // );
            // self.write_debug(&format!("\t {row}"))?;
        }
        Ok(())
    }

    fn handle_element_section(&mut self, elements: ElementSectionReader) -> Result<()> {
        self.write_debug(
            "========== Element Section =================================================",
        )?;
        let header_msg = format!(
            "{:<10} {:<10} {:<20}",
            "table".underline(),
            "offset".underline(),
            "functions".underline()
        );
        self.write_debug(&format!("\t {}", header_msg))?;

        for element in elements {
            let element = element?;
            let table_idx: u32;
            let offset: u32;
            match element.kind {
                wasmparser::ElementKind::Active {
                    table_index,
                    offset_expr,
                } => {
                    table_idx = table_index.unwrap_or(0);
                    offset = data_helper::evaluate_offset_expr(&offset_expr)?;
                }
                _ => panic!("Only active element segments are supported"),
            }

            match element.items {
                wasmparser::ElementItems::Functions(functions) => {
                    let mut element_idx = offset;
                    for function in functions {
                        // println!("Function: {:?}", function);
                        self.tables[table_idx as usize].2[element_idx as usize] = Some(function?);
                        element_idx += 1;
                    }
                }
                _ => panic!("Only function indices are supported"),
            }

            // match element.kind {
            //     ElementKind::Active { table_index, offset_expr } => {
            //         // Evaluate the offset expression
            //         let offset = data_helper::evaluate_offset_expr(&offset_expr)?;

            //         // Get function indices
            //         let mut func_indices = Vec::new();
            //         let items = element.items;
            //         for i in 0..items.count() {
            //             if let Ok(Some(idx)) = items.get(i) {
            //                 func_indices.push(idx);
            //             }
            //         }

            //         // Update the table elements
            //         if let Some((_, _, elements)) = self.tables.get_mut(usize::try_from(table_index)
            //             .map_err(|_| anyhow!("Table index too large"))?) {
            //             for (i, &func_idx) in func_indices.iter().enumerate() {
            //                 let idx = offset.checked_add(u32::try_from(i)
            //                     .map_err(|_| anyhow!("Element index too large"))?)
            //                     .ok_or_else(|| anyhow!("Table index overflow"))?;
            //                 let idx_usize = usize::try_from(idx)
            //                     .map_err(|_| anyhow!("Table index too large"))?;
            //                 if idx_usize < elements.len() {
            //                     elements[idx_usize] = Some(func_idx);
            //                 }
            //             }
            //         }

            //         let row = format!(
            //             "{:<10} {:<10} {:<20}",
            //             format!("{}", table_index),
            //             format!("{}", offset),
            //             format!("{:?}", func_indices)
            //         );
            //         self.write_debug(&format!("\t {row}"))?;

            //         // Write table initialization code
            //         self.write_line("\n!CODE:")?;
            //         self.write_line("@init_table:")?;

            //         // Initialize each function reference in the table
            //         for (i, &func_idx) in func_indices.iter().enumerate() {
            //             let table_idx = offset + u32::try_from(i)
            //                 .map_err(|_| anyhow!("Element index too large"))?;
            //             self.write_line(&format!("    ; Initialize table[{}] = func_{}", table_idx, func_idx))?;
            //             self.write_line(&format!("    CONST {}", table_idx))?;
            //             self.write_line(&format!("    CONST @func_{}", func_idx))?;
            //             self.write_line("    TABLE_SET")?;
            //         }
            //         self.write_line("    RET\n")?;
            //     },
            //     _ => bail!("Only active element segments are supported"),
            // }
        }
        Ok(())
    }

    fn get_function_name(&self, func_idx: u32) -> String {
        self.func_names
            .get(&func_idx)
            .unwrap_or(&format!("func_{}", func_idx))
            .clone()
    }

    // --- Function Body (Code) Handler ---
    fn transpile_func(&mut self, body: FunctionBody) -> Result<()> {
        // Write debug info to debug file
        self.write_debug(&format!("=== Start of function {} ===", self.func_index))?;
        let mut unimplemented_ops = Vec::new();

        // Store memory info and function types at the start
        let memory_info = self.memory_info;
        let func_types: Vec<_> = self.func_types.iter().map(|t| t.clone()).collect();
        let func_type_indices: Vec<_> = self.func_type_indices.clone();
        let type_idx = func_type_indices[self.func_index];
        let func_type = func_types[type_idx as usize].clone();
        let args = func_type.params().to_vec();
        let args_len = args.len() as i32;
        let ret = func_type.results().len() as i32;

        self.write_debug(&format!("Function type: {:?}", func_type))?;
        self.write_debug(&format!("Args: {:?}", args))?;
        self.write_debug(&format!("Return type: {:?}", ret))?;

        let func_metadata = self.function_metadatas[self.func_index].clone();

        // get total local count for stack allocation
        let locals = body.get_locals_reader()?;
        let mut local_count: i32 = 0;
        for local in locals {
            let (count, ty) = local?;
            // if type is not i32, panic
            if ty != wasmparser::ValType::I32 {
                panic!("Unsupported local type: {:?}", ty);
            }
            local_count += count as i32;
        }
        // MUST CHECK ADDING 1 LOCAL for BR_TABLE
        // MUST CHECK ADDING 1 LOCAL FOR STORE
        let mut local_tmp_store_offset = 1;
        let mut local_tmp_br_talbe_offset = 1;

        if DEBUG_PRINT {
            info!(
                "[{}] local_get_bitmap: {:?}",
                self.func_index,
                func_metadata.uninitialized_local_get_bitmap[args_len as usize..].to_vec()
            );
        }

        if (func_metadata.use_brtable) {
            local_count += 1;
        }

        if (func_metadata.use_store_with_offset || func_metadata.use_global_set) {
            local_count += 1;
            if (func_metadata.use_brtable) {
                local_tmp_store_offset = 2;
            }
        }

        ////////////////////////////////////////////////////////

        // Write transpiled code to output file
        self.write_line(&format!(
            "@{}:",
            self.get_function_name(self.func_index as u32)
        ))?;

        // We'll use a simple counter for new block labels.
        let mut block_counter = 0;
        let mut loop_counter = 0;
        let mut if_counter = 0;
        // Stack to track nested blocks with their types and stack depths
        let mut label_stack: Vec<(String, String, ControlType)> = Vec::new();
        // Current indent level (number of indentation units).
        let mut indent = 1; // start with indent level 1 for inner instructions
        let mut writer = FunctionWriter::new(self, indent);

        if local_count > 0 {
            // writer.write_line(
            //     &format!("SEEK_SP {}", local_count),
            //     Some(indent),
            //     Some(&format!("local_count = {}", local_count)),
            // )?;
            for i in 0..local_count {
                writer.write_line(
                    &format!("CONST 0"),
                    Some(indent),
                    Some(&format!("{}/{} local", i, local_count)),
                )?;
            }
        }

        let mut prev_op = None;
        // Process the operator instructions.
        let ops = body.get_operators_reader()?;
        for op in ops {
            let op = op?;
            let op_clone = op.clone();
            match op {
                // Control Flow OPs /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
                Operator::Block { blockty } => {
                    let start_label = format!(".block_{}_start", block_counter);
                    let end_label = format!(".block_{}_end", block_counter);
                    block_counter += 1;

                    label_stack.push((
                        start_label.clone(),
                        end_label.clone(),
                        ControlType::Block {
                            stack_depth: writer.get_current_depth(),
                        },
                    ));
                    writer.label(
                        &start_label,
                        Some(indent),
                        Some(&format!("label = @{}", label_stack.len())),
                    )?;
                    indent += 1;
                }
                Operator::Loop { blockty } => {
                    let start_label = format!(".loop_{}_start", loop_counter);
                    let end_label = format!(".loop_{}_end", loop_counter);
                    loop_counter += 1;

                    label_stack.push((
                        start_label.clone(),
                        end_label.clone(),
                        ControlType::Loop {
                            stack_depth: writer.get_current_depth(),
                        },
                    ));

                    writer.label(
                        &start_label,
                        Some(indent),
                        Some(&format!("label = @{}", label_stack.len())),
                    )?;

                    indent += 1;
                }
                Operator::If { blockty } => {
                    let else_label = format!(".if_{}_else", if_counter);
                    let end_label = format!(".if_{}_end", if_counter);
                    if_counter += 1;

                    writer.pop();

                    label_stack.push((
                        else_label.clone(),
                        end_label.clone(),
                        ControlType::If {
                            has_else: false,
                            stack_depth: writer.get_current_depth(),
                        },
                    ));

                    writer.op_with_label(
                        "JZ",
                        &else_label,
                        Some(indent),
                        Some(&format!("label = @{}", label_stack.len())),
                    )?;

                    indent += 1;
                }
                Operator::Else => {
                    let stack_len = label_stack.len();
                    if let Some((else_label, end_label, control_type)) = label_stack.last_mut() {
                        if let ControlType::If {
                            has_else,
                            stack_depth,
                        } = control_type
                        {
                            if let Some(prev_op) = prev_op {
                                // NEED CHECK
                                if !(matches!(prev_op, Operator::Br { .. } | Operator::Return)) {
                                    writer.op_with_label(
                                        "JMP",
                                        &end_label,
                                        Some(indent),
                                        Some(&format!("Jumping over else")),
                                    )?;
                                }
                            }

                            *has_else = true;
                            indent = indent.saturating_sub(1);
                            writer.label(
                                &else_label,
                                Some(indent),
                                Some(&format!(
                                    "label = @{} entry depth = {}",
                                    stack_len, *stack_depth
                                )),
                            )?;
                            writer.restore_depth(*stack_depth)?; // MUST CHECK
                            indent += 1;
                        }
                    } else {
                        writer.write_debug(
                            "** ERROR: ELSE encountered with empty label stack",
                            Some(indent),
                            None,
                        )?;
                        panic!("** ERROR: ELSE encountered with empty label stack");
                    }
                }
                // End: finish the current control construct.
                // MUST CHECK
                Operator::End => {
                    if let Some((else_label, end_label, control_type)) = label_stack.pop() {
                        indent = indent.saturating_sub(1);
                        match control_type {
                            ControlType::If {
                                has_else,
                                stack_depth,
                            } => {
                                if !has_else {
                                    // For if without else, emit the else label
                                    writer.label(
                                        &else_label,
                                        Some(indent),
                                        Some(&format!(
                                            "label = @{} entry depth = {}",
                                            label_stack.len(),
                                            stack_depth
                                        )),
                                    )?;
                                }
                                // writer.restore_depth(stack_depth)?;
                                writer.label(
                                    &end_label,
                                    Some(indent),
                                    Some(&format!(
                                        "label = @{} entry depth = {}",
                                        label_stack.len(),
                                        stack_depth
                                    )),
                                )?;
                            }
                            ControlType::Block { stack_depth } => {
                                // writer.restore_depth(stack_depth)?;
                                writer.label(
                                    &end_label,
                                    Some(indent),
                                    Some(&format!(
                                        "label = @{} entry depth = {}",
                                        label_stack.len(),
                                        stack_depth
                                    )),
                                )?;
                            }
                            ControlType::Loop { stack_depth } => {
                                // writer.restore_depth(stack_depth)?;
                                writer.label(
                                    &end_label,
                                    Some(indent),
                                    Some(&format!(
                                        "label = @{} entry depth = {}",
                                        label_stack.len(),
                                        stack_depth
                                    )),
                                )?;
                            }
                        }
                    } else {
                        if let Some(prev_op) = prev_op {
                            if prev_op == Operator::Return {
                                writer.write_line(
                                    "",
                                    Some(indent),
                                    Some("Should have returned"),
                                )?;
                            } else {
                                writer.write_line(
                                    "",
                                    Some(indent),
                                    Some("End with no matching block-> Inserting return"),
                                )?;
                                if ret > 0 {
                                    writer.pop_op(
                                        &format!("LOCAL_SET ${}", -(args_len)),
                                        Some(indent),
                                        None,
                                    )?;
                                }

                                // self.write_line(&format!(
                                //     "{}SEEK_SP {}",
                                //     "    ".repeat(indent),
                                //     -(local_count + args.len() as i32 - ret.len() as i32)
                                // ))?;
                                writer.write_line(&format!("RET"), Some(indent), None)?;
                                writer.write_debug(
                                    "End with no matching block-> Inserting return",
                                    Some(indent),
                                    None,
                                )?;
                            }
                        }
                    }
                }
                // Handle a branch (Br) instruction using relative depth.
                Operator::Br { relative_depth } => {
                    let mut entry_depth = -1;
                    let depth = relative_depth as usize;
                    if depth < label_stack.len() {
                        let (start_label, end_label, control_type) =
                            &label_stack[label_stack.len() - 1 - depth];
                        let target = match control_type {
                            ControlType::Block { stack_depth } => {
                                // writer.restore_depth(*stack_depth)?;
                                entry_depth = *stack_depth;
                                end_label
                            }
                            ControlType::Loop { stack_depth } => {
                                // writer.restore_depth(*stack_depth)?;
                                entry_depth = *stack_depth;
                                start_label
                            }
                            ControlType::If { stack_depth, .. } => {
                                // writer.restore_depth(*stack_depth)?;
                                entry_depth = *stack_depth;
                                end_label
                            }
                        };
                        writer.op_with_label(
                            "JMP",
                            target,
                            Some(indent),
                            Some(&format!(
                                "relative depth = {} entry depth = {}",
                                depth, entry_depth
                            )),
                        )?;
                    } else {
                        writer.write_debug(
                            &format!("** ERROR: Br depth {} exceeds stack length", depth),
                            Some(indent),
                            None,
                        )?;
                        panic!("** ERROR: Br depth {} exceeds stack length", depth);
                    }
                }
                Operator::BrIf { relative_depth } => {
                    // NEED CHECK
                    let depth = relative_depth as usize;
                    let mut entry_depth = -1;
                    if depth < label_stack.len() {
                        let (start_label, end_label, control_type) =
                            &label_stack[label_stack.len() - 1 - depth];
                        let target = match control_type {
                            ControlType::Block { stack_depth } => {
                                // writer.restore_depth(*stack_depth)?;
                                entry_depth = *stack_depth;
                                end_label
                            }
                            ControlType::Loop { stack_depth } => {
                                // writer.restore_depth(*stack_depth)?;
                                entry_depth = *stack_depth;
                                start_label
                            }
                            ControlType::If { stack_depth, .. } => {
                                // writer.restore_depth(*stack_depth)?;
                                entry_depth = *stack_depth;
                                end_label
                            }
                        };
                        writer.pop();
                        writer.op_with_label(
                            "JIF",
                            target,
                            Some(indent),
                            Some(&format!(
                                "relative depth = {} entry depth = {}",
                                depth, entry_depth
                            )),
                        )?;
                    } else {
                        writer.write_debug(
                            &format!("** ERROR: BrIf depth {} exceeds stack length", depth),
                            Some(indent),
                            None,
                        )?;
                        panic!("** ERROR: BrIf depth {} exceeds stack length", depth);
                    }
                }
                Operator::Return => {
                    if ret > 0 {
                        writer.pop_op(
                            &format!("LOCAL_SET ${}", -(args.len() as i32)),
                            Some(indent),
                            None,
                        )?;
                    }
                    // self.write_line(&format!(
                    //     "{}SEEK_SP {}",
                    //     "    ".repeat(indent),
                    //     -(local_count + args.len() as i32 - ret.len() as i32)
                    // ))?;
                    writer.write_line("RET", Some(indent), None)?;
                }
                Operator::Call { function_index } => {
                    // Get the function type to calculate stack effect
                    let func_type_idx = func_type_indices
                        .get(function_index as usize)
                        .copied()
                        .ok_or_else(|| anyhow::anyhow!("Function type index not found"))?;

                    let calling_func_type = &func_types[func_type_idx as usize];
                    let params = calling_func_type.params().len() as i32;
                    let results = calling_func_type.results().len() as i32;

                    let func_name = writer.get_function_name(function_index as u32);
                    writer.write_line(&format!("CALL @{}", func_name), Some(indent), None)?;

                    // Only adjust stack pointer if there's a net change
                    if params != results {
                        writer.seek_sp(-(params - results));
                        writer.write_line(
                            &format!("SEEK_SP {}", -(params - results)),
                            Some(indent),
                            Some(&format!(
                                "Adjust stack after call (args: {}, rets: {})",
                                params, results
                            )),
                        )?;
                    }
                }
                Operator::Unreachable => {
                    writer.write_line("EXIT", Some(indent), Some("Unreachable"))?;
                }
                Operator::Nop => {
                    // Do nothing
                }

                Operator::CallIndirect {
                    type_index,
                    table_index,
                } => {
                    if (table_index != 0) {
                        panic!("Other than table index 0 is not supported");
                    }
                    let func_type_idx = type_index as usize;
                    let calling_func_type = &func_types[func_type_idx as usize];
                    let params = calling_func_type.params().len() as i32;
                    let results = calling_func_type.results().len() as i32;
                    writer.write_line(
                        &format!("CALL @indirect_call_wrapper"),
                        Some(indent),
                        Some(&format!("CALL_INDIRECT {:?}", op)),
                    )?;

                    let sp_diff = -(params - results) - 1;
                    if sp_diff != 0 {
                        writer.seek_sp(sp_diff);
                        writer.write_line(
                            &format!("SEEK_SP {}", sp_diff),
                            Some(indent),
                            Some(&format!(
                                "Adjust stack after call (args: {}, rets: {})",
                                params, results
                            )),
                        )?;
                    }
                }

                Operator::BrTable { targets } => {
                    let mut target_indices = Vec::new();
                    let default_target = targets.default();
                    for target in targets.targets() {
                        target_indices.push(target?);
                    }
                    let target_strings: Vec<String> =
                        target_indices.iter().map(|x| x.to_string()).collect();
                    writer.write_line(
                        "",
                        Some(indent),
                        Some(&format!(
                            ";;BR_TABLE {} ;;;;;;;;;;;;;;;;;;;;;;;;;;",
                            target_strings.join(", ")
                        )),
                    )?;
                    // println!("BR_TABLE {}", target_strings.join(", "));
                    writer.write_line("", Some(indent), Some(&format!("{:?}", op_clone)))?;
                    let mut idx = 0;

                    for relative_depth in target_indices {
                        if (idx == 0) {
                            writer.write_line(
                                &format!("LOCAL_TEE ${}", local_count - local_tmp_br_talbe_offset),
                                Some(indent),
                                None,
                            )?;
                        } else {
                            writer.push_op(
                                &format!("LOCAL_GET ${}", local_count - local_tmp_br_talbe_offset),
                                Some(indent),
                                None,
                            )?;
                        }

                        writer.push_op(&format!("CONST {}", idx), Some(indent), None)?;
                        writer.binary_op("EQ", Some(indent), None)?;

                        let mut depth = relative_depth as usize;
                        if depth < label_stack.len() {
                            let (start_label, end_label, control_type) =
                                &label_stack[label_stack.len() - 1 - depth];
                            let target = match control_type {
                                ControlType::Block { stack_depth } => {
                                    // writer.restore_depth(*stack_depth)?;
                                    end_label
                                }
                                ControlType::Loop { stack_depth } => {
                                    // writer.restore_depth(*stack_depth)?;
                                    start_label
                                }
                                ControlType::If { stack_depth, .. } => {
                                    // writer.restore_depth(*stack_depth)?;
                                    end_label
                                }
                            };
                            writer.pop();
                            writer.op_with_label(
                                "JIF",
                                target,
                                Some(indent),
                                Some(&format!("relative depth = {}", depth)),
                            )?;
                        } else {
                            writer.write_debug(
                                &format!("** ERROR: Br depth {} exceeds stack length", depth),
                                Some(indent),
                                None,
                            )?;
                            panic!("** ERROR: Br depth {} exceeds stack length", depth);
                        }
                        idx += 1;
                    }

                    let depth = default_target as usize;
                    // DOES it always have default target?
                    if depth < label_stack.len() {
                        let (start_label, end_label, control_type) =
                            &label_stack[label_stack.len() - 1 - depth];
                        let target = match control_type {
                            ControlType::Block { stack_depth } => {
                                // writer.restore_depth(*stack_depth)?;
                                end_label
                            }
                            ControlType::Loop { stack_depth } => {
                                // writer.restore_depth(*stack_depth)?;
                                start_label
                            }
                            ControlType::If { stack_depth, .. } => {
                                // writer.restore_depth(*stack_depth)?;
                                end_label
                            }
                        };
                        writer.op_with_label(
                            "JMP",
                            target,
                            Some(indent),
                            Some(&format!("DEFAULT TARGET relative depth = {}", depth)),
                        )?;
                    } else {
                        writer.write_debug(
                            &format!("** ERROR: Br depth {} exceeds stack length", depth),
                            Some(indent),
                            None,
                        )?;
                        panic!("** ERROR: Br depth {} exceeds stack length", depth);
                    }

                    writer.write_line(
                        "",
                        Some(indent),
                        Some(&format!(
                            ";;BR_TABLE {} ;;;;;;;;;;;;;;;;;;;;;;;;;;",
                            target_strings.join(", ")
                        )),
                    )?;
                }
                // Control Flow OPs /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

                // Constants & Locals ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
                // For an I32Const, print the instruction.
                Operator::I32Const { value } => {
                    writer.push_op(&format!("CONST {}", value), Some(indent), None)?;
                }

                // Locals
                Operator::LocalGet { local_index } => {
                    writer.push_op(
                        &format!("LOCAL_GET ${}", local_index as i32 - args_len),
                        Some(indent),
                        None,
                    )?;
                }
                Operator::LocalSet { local_index } => {
                    writer.pop_op(
                        &format!("LOCAL_SET ${}", local_index as i32 - args_len),
                        Some(indent),
                        None,
                    )?;
                }
                Operator::LocalTee { local_index } => {
                    writer.unary_op(
                        &format!("LOCAL_TEE ${}", local_index as i32 - args_len),
                        Some(indent),
                        None,
                    )?;
                }
                // Constants & Locals ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

                // Memory OPs /////// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
                Operator::I32Load { memarg } => {
                    // First add the offset to the address
                    if memarg.offset != 0 {
                        writer.push_op(&format!("CONST {}", memarg.offset), Some(indent), None)?;
                        writer.binary_op("ADD", Some(indent), None)?;
                    }
                    if memarg.align != 2 {
                        writer.write_line(
                            "",
                            Some(indent),
                            Some(&format!(
                                "** ERROR: memarg.align is not 2 for LOAD32 algin= {} ",
                                memarg.align
                            )),
                        )?;

                        panic!("Memalign mismatch: I32Load{:?}: {:?}", op, memarg);
                    }
                    // Then load with proper alignment
                    writer.load_op(
                        "LOAD32",
                        Some(indent),
                        Some(&format!("memarg = {:?}", memarg)),
                    )?;
                }
                Operator::I32Load16S { memarg } => {
                    // First add the offset to the address
                    if memarg.offset != 0 {
                        writer.push_op(&format!("CONST {}", memarg.offset), Some(indent), None)?;
                        writer.binary_op("ADD", Some(indent), None)?;
                    }
                    if memarg.align != 1 {
                        writer.write_line(
                            "",
                            Some(indent),
                            Some(&format!(
                                "** ERROR: memarg.align is not 1 for LOAD16U algin= {} ",
                                memarg.align
                            )),
                        )?;
                    }
                    // Then load with proper alignment
                    writer.load_op(
                        "LOAD16_S",
                        Some(indent),
                        Some(&format!("memarg = {:?}", memarg)),
                    )?;
                }
                Operator::I32Load16U { memarg } => {
                    // First add the offset to the address
                    if memarg.offset != 0 {
                        writer.push_op(&format!("CONST {}", memarg.offset), Some(indent), None)?;
                        writer.binary_op("ADD", Some(indent), None)?;
                    }
                    if memarg.align != 1 {
                        writer.write_line(
                            "",
                            Some(indent),
                            Some(&format!(
                                "** ERROR: memarg.align is not 1 for LOAD16U algin= {} ",
                                memarg.align
                            )),
                        )?;
                    }
                    // Then load with proper alignment
                    writer.load_op(
                        "LOAD16",
                        Some(indent),
                        Some(&format!("memarg = {:?}", memarg)),
                    )?;
                }
                Operator::I32Load8U { memarg } => {
                    // First add the offset to the address
                    if memarg.offset != 0 {
                        writer.push_op(&format!("CONST {}", memarg.offset), Some(indent), None)?;
                        writer.binary_op("ADD", Some(indent), None)?;
                    }
                    // Then load the 8-bit value with zero extension
                    writer.load_op(
                        "LOAD8",
                        Some(indent),
                        Some(&format!("memarg = {:?}", memarg)),
                    )?;
                }

                Operator::I32Load8S { memarg } => {
                    // First add the offset to the address
                    if memarg.offset != 0 {
                        writer.push_op(&format!("CONST {}", memarg.offset), Some(indent), None)?;
                        writer.binary_op("ADD", Some(indent), None)?;
                    }
                    if memarg.align != 2 {
                        writer.write_line(
                            "",
                            Some(indent),
                            Some(&format!(
                                "** ERROR: memarg.align is not 2 for LOAD8S algin= {} ",
                                memarg.align
                            )),
                        )?;
                    }
                    // Load the 8-bit value
                    writer.load_op(
                        "LOAD8_S",
                        Some(indent),
                        Some(&format!("memarg = {:?}", memarg)),
                    )?;
                }
                Operator::I32Store { memarg } => {
                    // First add the offset to the address
                    if memarg.offset != 0 {
                        // writer.write_with_target_stack_depth(
                        //     &format!("CONST {}\n{}ADD", memarg.offset, "    ".repeat(indent)),
                        //     writer.get_current_depth() - 1,
                        //     Some(indent),
                        //     Some("Handling store offset, stack_depth may be wrong"),
                        // )?;
                        // Using additional local variable to store the offset

                        writer.pop_op(
                            &format!("LOCAL_SET ${}", local_count - local_tmp_store_offset),
                            Some(indent),
                            Some("Pop value into temp local"),
                        )?;
                        writer.push_op(
                            &format!("CONST {}", memarg.offset),
                            Some(indent),
                            Some("Push offset"),
                        )?;
                        writer.binary_op("ADD", Some(indent), None)?;
                        writer.push_op(
                            &format!("LOCAL_GET ${}", local_count - local_tmp_store_offset),
                            Some(indent),
                            Some("Restore Value"),
                        )?;
                    }
                    if memarg.align != 2 {
                        writer.write_line(
                            "",
                            Some(indent),
                            Some(&format!(
                                "** ERROR: memarg.align is not 2 for STORE32 algin= {} ",
                                memarg.align
                            )),
                        )?;
                        panic!("Memalign mismatch: I32Store{:?}: {:?}", op, memarg);
                    }
                    // Then store with proper alignment
                    writer.store_op(
                        "STORE32",
                        Some(indent),
                        Some(&format!("memarg = {:?}", memarg)),
                    )?;
                }
                Operator::I32Store16 { memarg } => {
                    // First add the offset to the address
                    if memarg.offset != 0 {
                        // writer.write_with_target_stack_depth(
                        //     &format!("CONST {}\n{}ADD", memarg.offset, "    ".repeat(indent)),
                        //     writer.get_current_depth() - 1,
                        //     Some(indent),
                        //     Some("Handling store offset, stack_depth may be wrong"),
                        // )?;
                        writer.pop_op(
                            &format!("LOCAL_SET ${}", local_count - local_tmp_store_offset),
                            Some(indent),
                            Some("Pop value into temp local"),
                        )?;
                        writer.push_op(
                            &format!("CONST {}", memarg.offset),
                            Some(indent),
                            Some("Push offset"),
                        )?;
                        writer.binary_op("ADD", Some(indent), None)?;
                        writer.push_op(
                            &format!("LOCAL_GET ${}", local_count - local_tmp_store_offset),
                            Some(indent),
                            Some("Restore Value"),
                        )?;
                    }
                    if memarg.align != 1 {
                        writer.write_line(
                            "",
                            Some(indent),
                            Some(&format!(
                                "** ERROR: memarg.align is not 1 for STORE16 algin= {} ",
                                memarg.align
                            )),
                        )?;
                        panic!("Memalign mismatch: I16Store{:?}: {:?}", op, memarg);
                    }
                    // Then store with proper alignment
                    writer.store_op(
                        "STORE16",
                        Some(indent),
                        Some(&format!("memarg = {:?}", memarg)),
                    )?;
                }
                Operator::I32Store8 { memarg } => {
                    if memarg.offset != 0 {
                        // writer.write_with_target_stack_depth(
                        //     &format!("CONST {}\n{}ADD", memarg.offset, "    ".repeat(indent)),
                        //     writer.get_current_depth() - 1,
                        //     Some(indent),
                        //     Some("Handling store offset, stack_depth may be wrong"),
                        // )?;
                        writer.pop_op(
                            &format!("LOCAL_SET ${}", local_count - local_tmp_store_offset),
                            Some(indent),
                            Some("Pop value into temp local"),
                        )?;
                        writer.push_op(
                            &format!("CONST {}", memarg.offset),
                            Some(indent),
                            Some("Push offset"),
                        )?;
                        writer.binary_op("ADD", Some(indent), None)?;
                        writer.push_op(
                            &format!("LOCAL_GET ${}", local_count - local_tmp_store_offset),
                            Some(indent),
                            Some("Restore Value"),
                        )?;
                    }

                    writer.store_op(
                        "STORE8",
                        Some(indent),
                        Some(&format!("memarg = {:?}", memarg)),
                    )?;
                }
                Operator::MemorySize { .. } => {
                    // Return the current size of the linear memory in pages
                    let initial_pages = if let Some((pages, _)) = memory_info {
                        pages
                    } else {
                        writer.write_debug(
                            "** ERROR: memory.size called but no memory section found",
                            Some(indent),
                            None,
                        )?;
                        panic!("memory.size called but no memory section found");
                    };
                    writer.push_op(
                        &format!("CONST {}", initial_pages),
                        Some(indent),
                        Some(&format!("memory.size")),
                    )?;
                }
                // Memory OPs ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

                // Global OPs ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
                Operator::GlobalSet { global_index } => {
                    // Store the value to the global variable
                    // let current_depth = writer.get_current_depth();
                    // writer.write_with_target_stack_depth(
                    //     &format!("CONST @global_{}", global_index),
                    //     current_depth - 1,
                    //     Some(indent),
                    //     Some("Handling global set, stack_depth may be wrong"),
                    // )?;
                    // writer.push();

                    // Using additional local variable to store the global value
                    writer.pop_op(
                        &format!("LOCAL_SET ${}", local_count - local_tmp_store_offset),
                        Some(indent),
                        Some("Pop value into temp local"),
                    )?;
                    writer.push_op(
                        &format!("CONST @global_{}", global_index),
                        Some(indent),
                        Some("Push global address"),
                    )?;
                    writer.push_op(
                        &format!("LOCAL_GET ${}", local_count - local_tmp_store_offset),
                        Some(indent),
                        Some("Restore Value"),
                    )?;

                    writer.store_op(
                        "STORE32",
                        Some(indent),
                        Some(&format!("global.set {}", global_index)),
                    )?;
                }
                Operator::GlobalGet { global_index } => {
                    writer.push_op(
                        &format!("CONST @global_{}", global_index),
                        Some(indent),
                        None,
                    )?;
                    // Load the value from the global variable
                    writer.load_op(
                        "LOAD32",
                        Some(indent),
                        Some(&format!("global.get {}", global_index)),
                    )?;
                }
                // Global OPs ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

                // Binary Operators /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
                Operator::I32Add => {
                    writer.binary_op("ADD", Some(indent), None)?;
                }
                Operator::I32Sub => {
                    writer.binary_op("SUB", Some(indent), None)?;
                }
                Operator::I32Mul => {
                    writer.binary_op("MUL", Some(indent), None)?;
                }
                //
                Operator::I32DivU => {
                    writer.binary_op("DIV", Some(indent), None)?;
                }
                Operator::I32DivS => {
                    writer.binary_op("DIV_S", Some(indent), None)?;
                }
                Operator::I32RemU => {
                    writer.binary_op("REM", Some(indent), None)?;
                }
                Operator::I32RemS => {
                    writer.binary_op("REM_S", Some(indent), None)?;
                }
                //
                Operator::I32And => {
                    writer.binary_op("AND", Some(indent), None)?;
                }
                Operator::I32Or => {
                    writer.binary_op("OR", Some(indent), None)?;
                }
                Operator::I32Xor => {
                    writer.binary_op("XOR", Some(indent), None)?;
                }
                //
                Operator::I32Shl => {
                    writer.binary_op("SHL", Some(indent), None)?;
                }
                Operator::I32ShrU => {
                    writer.binary_op("SHR_U", Some(indent), None)?;
                }
                Operator::I32ShrS => {
                    writer.binary_op("SHR_S", Some(indent), None)?;
                }
                Operator::I32Rotl => {
                    writer.binary_op("ROTL", Some(indent), None)?;
                }
                Operator::I32Rotr => {
                    writer.binary_op("ROTR", Some(indent), None)?;
                }
                // Binary OPs ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

                // CMP OPs //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
                Operator::I32Eq => {
                    writer.binary_op("EQ", Some(indent), None)?;
                }
                Operator::I32Eqz => {
                    // Compare with zero using EQ
                    writer.push_op("CONST 0", Some(indent), None)?;
                    writer.binary_op("EQ", Some(indent), None)?;
                }
                Operator::I32GtU => {
                    writer.binary_op("GT_U", Some(indent), None)?;
                }
                Operator::I32LtU => {
                    writer.binary_op("LT_U", Some(indent), None)?;
                }
                Operator::I32GtS => {
                    writer.binary_op("GT_S", Some(indent), None)?;
                }
                Operator::I32LtS => {
                    writer.binary_op("LT_S", Some(indent), None)?;
                }
                //
                Operator::I32Ne => {
                    writer.binary_op("NE", Some(indent), None)?;
                }
                Operator::I32GeU => {
                    writer.binary_op("GE_U", Some(indent), None)?;
                }
                Operator::I32LeU => {
                    writer.binary_op("LE_U", Some(indent), None)?;
                }
                Operator::I32GeS => {
                    writer.binary_op("GE_S", Some(indent), None)?;
                }
                Operator::I32LeS => {
                    writer.binary_op("LE_S", Some(indent), None)?;
                }
                // CMP OPs //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

                // Miscellaneous ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
                Operator::Select => {
                    writer.write_line(&format!("CALL @select"), Some(indent), None)?;
                    writer.seek_sp(-2);
                    writer.write_line(
                        &format!("SEEK_SP -2"),
                        Some(indent),
                        Some(&format!("Adjust stack after select")),
                    )?;
                }
                Operator::I32Extend8S => {
                    // NEED CHECK
                    // Sign extend by shifting left 24 bits then arithmetic shift right 24 bits
                    writer.push_op("CONST 24", Some(indent), None)?;
                    writer.binary_op("SHL", Some(indent), None)?;
                    writer.push_op("CONST 24", Some(indent), None)?;
                    writer.binary_op("SHR_S", Some(indent), None)?;
                    panic!("I32Extend8S {:?}", op);
                }
                Operator::Drop => {
                    // Drop the top value from the stack by moving stack pointer down by 1
                    // NEED CHECK
                    writer.seek_sp(-1);
                    writer.write_line(
                        &format!("SEEK_SP -1"),
                        Some(indent),
                        Some(&format!("DROP")),
                    )?;
                }
                Operator::I32Clz => {
                    writer.unary_op(&format!("CLZ"), Some(indent), None)?;
                }
                // For other operators, print an unhandled marker and track it
                op => {
                    let op_name = format!("{:?}", op);
                    writer.write_line(
                        &format!("exit ;; {}** UNHANDLED: {:?}", "    ".repeat(indent), op),
                        Some(indent),
                        None,
                    )?;
                    writer.write_debug(&format!("** UNHANDLED: {:?}", op), Some(indent), None)?;
                    unimplemented_ops.push(op_name);
                }
            }
            prev_op = Some(op_clone);
        }

        // if ret.len() > 0 {
        //     writer.pop_op(
        //         &format!("LOCAL_SET ${}", -(args.len() as i32)),
        //         Some(indent),
        //         None,
        //     )?;
        // }

        // // self.write_line(&format!(
        // //     "{}SEEK_SP {}",
        // //     "    ".repeat(indent),
        // //     -(local_count + args.len() as i32 - ret.len() as i32)
        // // ))?;
        // writer.write_line(&format!("RET"), Some(indent), None)?;
        self.write_debug(&format!("=== End of function {} ===", self.func_index))?;

        for op_name in unimplemented_ops {
            self.unimplemented_ops.insert(op_name);
        }
        self.func_index += 1;
        Ok(())
    }

    fn scan_func(&mut self, body: FunctionBody) -> Result<()> {
        // Store memory info and function types at the start
        let func_types: Vec<_> = self.func_types.iter().map(|t| t.clone()).collect();
        let func_type_indices: Vec<_> = self.func_type_indices.clone();
        let type_idx = func_type_indices[self.func_index];
        let func_type = func_types[type_idx as usize].clone();
        let args = func_type.params().to_vec();
        let args_len = args.len() as i32;

        // get total local count for stack allocation
        let locals = body.get_locals_reader()?;
        let mut local_count: i32 = 0;
        for local in locals {
            let (count, ty) = local?;
            if ty != wasmparser::ValType::I32 {
                panic!("Unsupported local type: {:?}", ty);
            }
            local_count += count as i32;
        }

        // Create metadata for this function
        let mut func_metadata = FunctionMetadata::new(local_count as usize + args_len as usize);

        // Process the operator instructions to gather metadata
        let ops = body.get_operators_reader()?;
        for op in ops {
            let op = op?;
            match op {
                Operator::CallIndirect { .. } => {
                    self.use_indirect_call = true;
                    func_metadata.use_indirect_call = true;
                }
                Operator::BrTable { .. } => {
                    func_metadata.use_brtable = true;
                }
                Operator::GlobalSet { .. } => {
                    func_metadata.use_global_set = true;
                }
                Operator::LocalSet { local_index } | Operator::LocalTee { local_index } => {
                    if !func_metadata.uninitialized_local_get_bitmap[local_index as usize] {
                        func_metadata.initial_local_set_bitmap[local_index as usize] = true;
                    }
                }
                Operator::LocalGet { local_index } => {
                    if !func_metadata.initial_local_set_bitmap[local_index as usize] {
                        func_metadata.uninitialized_local_get_bitmap[local_index as usize] = true;
                    }
                }

                Operator::I32Store { memarg }
                | Operator::I32Store8 { memarg }
                | Operator::I32Store16 { memarg } => {
                    if memarg.offset != 0 {
                        func_metadata.use_store_with_offset = true;
                    }
                }
                Operator::Select => {
                    self.use_select = true;
                }
                _ => {}
            }
        }

        // Add metadata for this function
        self.function_metadatas.push(func_metadata);
        self.func_index += 1;
        Ok(())
    }

    fn get_function_from_table(&self, table_index: u32, func_index: u32) -> Result<u32> {
        // Find the element segment that contains this function index
        for (seg_table_idx, offset, func_indices) in &self.element_segments {
            if *seg_table_idx == table_index {
                let table_idx = (func_index as u64)
                    .checked_sub(*offset as u64)
                    .ok_or_else(|| anyhow!("Function index underflow"))?;
                if let Some(&target_func) = func_indices.get(table_idx as usize) {
                    return Ok(target_func);
                }
            }
        }
        bail!("Function not found in table at index {}", func_index)
    }
}

#[derive(Debug, Clone)]
enum ReturnType {
    None,
    I32,
}

#[derive(Debug)]
enum ControlType {
    Block { stack_depth: i32 },
    Loop { stack_depth: i32 },
    If { has_else: bool, stack_depth: i32 },
}

#[derive(Debug)]
struct FunctionWriter<'a> {
    current_depth: i32,
    transpiler: &'a mut WasmToObvTranspiler,
    indent: usize,
    show_stack_depth: bool,
}

impl<'a> FunctionWriter<'a> {
    fn new(transpiler: &'a mut WasmToObvTranspiler, indent: usize) -> Self {
        Self {
            current_depth: 0,
            transpiler,
            indent,
            show_stack_depth: true,
        }
    }

    fn get_function_name(&self, func_idx: u32) -> String {
        self.transpiler.get_function_name(func_idx)
    }

    fn push(&mut self) {
        self.current_depth += 1;
    }

    fn pop(&mut self) {
        self.current_depth -= 1;
    }

    fn adjust_stack_depth(&mut self, target_depth: i32) -> Result<()> {
        let adjustment = target_depth - self.current_depth;
        if adjustment != 0 {
            // self.write_line_with_indent(&format!("SEEK_SP {}", adjustment), self.indent)?;
            self.current_depth = target_depth;
        }
        Ok(())
    }

    fn get_current_depth(&self) -> i32 {
        self.current_depth
    }

    fn restore_depth(&mut self, saved_depth: i32) -> Result<()> {
        self.adjust_stack_depth(saved_depth)
    }

    fn format_line(&mut self, line: &str, indent: Option<usize>, comment: Option<&str>) -> String {
        let indent_str = "    ".repeat(indent.unwrap_or(self.indent));
        let comment_str = comment.unwrap_or("");
        let comment_str = if !comment_str.is_empty() && !comment_str.starts_with(';') {
            format!(" ; {}", comment_str)
        } else {
            comment_str.to_string()
        };
        let stack_depth_comment = if self.show_stack_depth {
            format!(" ; stack_depth = {}", self.current_depth)
        } else {
            String::new()
        };

        // Calculate total length of existing content
        let content_len = indent_str
            .len()
            .saturating_add(line.len())
            .saturating_add(comment_str.len());

        // Calculate padding width with a minimum of 0 to prevent underflow
        let padding_width = (200_usize).saturating_sub(content_len).max(50);

        format!(
            "{}{}{}{:>width$}",
            indent_str,
            line,
            comment_str,
            stack_depth_comment,
            width = padding_width
        )
    }

    // Core write methods with all parameters
    fn write_line(
        &mut self,
        line: &str,
        indent: Option<usize>,
        comment: Option<&str>,
    ) -> Result<()> {
        let formatted_line = self.format_line(line, indent, comment);
        self.transpiler.write_line(&formatted_line)
    }

    fn write_with_target_stack_depth(
        &mut self,
        line: &str,
        target_depth: i32,
        indent: Option<usize>,
        comment: Option<&str>,
    ) -> Result<()> {
        let formatted_line = self.format_line(line, indent, comment);
        self.transpiler
            .write_with_target_stack_depth(&formatted_line, target_depth)
    }

    fn write_debug(
        &mut self,
        line: &str,
        indent: Option<usize>,
        comment: Option<&str>,
    ) -> Result<()> {
        let formatted_line = self.format_line(line, indent, comment);
        self.transpiler.write_debug(&formatted_line)
    }

    // Simplified instruction methods
    fn label(&mut self, name: &str, indent: Option<usize>, comment: Option<&str>) -> Result<()> {
        self.write_line(&format!("{}:", name), indent, comment)
    }

    fn op_with_label(
        &mut self,
        op: &str,
        label: &str,
        indent: Option<usize>,
        comment: Option<&str>,
    ) -> Result<()> {
        self.write_line(&format!("{} {}", op, label), indent, comment)
    }

    fn seek_sp(&mut self, change: i32) {
        self.current_depth += change;
    }

    fn binary_op(&mut self, op: &str, indent: Option<usize>, comment: Option<&str>) -> Result<()> {
        self.pop(); // Pop one value for binary op
        self.write_line(op, indent, comment)
    }

    fn load_op(&mut self, op: &str, indent: Option<usize>, comment: Option<&str>) -> Result<()> {
        self.write_line(op, indent, comment)
    }

    fn store_op(&mut self, op: &str, indent: Option<usize>, comment: Option<&str>) -> Result<()> {
        self.pop();
        self.pop(); // Pop one value for binary op
        self.write_line(op, indent, comment)
    }

    fn unary_op(&mut self, op: &str, indent: Option<usize>, comment: Option<&str>) -> Result<()> {
        self.write_line(op, indent, comment)
    }

    fn push_op(&mut self, op: &str, indent: Option<usize>, comment: Option<&str>) -> Result<()> {
        self.push();
        self.write_line(op, indent, comment)
    }

    fn pop_op(&mut self, op: &str, indent: Option<usize>, comment: Option<&str>) -> Result<()> {
        self.pop();
        self.write_line(op, indent, comment)
    }

    fn set_show_stack_depth(&mut self, show: bool) {
        self.show_stack_depth = show;
    }
}

#[derive(Debug, Clone)]
enum SlotType {
    Data,
    Global,
}

#[derive(Debug, Clone)]
struct MemorySlot {
    offset: u32,
    size: u32,
    slot_type: SlotType,
    data: Option<Vec<u8>>,
}

struct MemoryManager {
    slots: Vec<MemorySlot>,
}

impl MemoryManager {
    fn new() -> Self {
        Self { slots: Vec::new() }
    }

    fn add_data_slot(&mut self, offset: u32, data: Vec<u8>) {
        let size = data.len() as u32;
        self.slots.push(MemorySlot {
            offset,
            size,
            slot_type: SlotType::Data,
            data: Some(data),
        });
    }

    fn add_global_slot(&mut self, offset: u32, size: u32) {
        let mut new_slots = Vec::new();
        let global_end = offset + size;

        // First, collect all non-overlapping slots and split overlapping ones
        for slot in self.slots.iter() {
            let slot_end = slot.offset + slot.size;

            if slot.offset < global_end && slot_end > offset {
                // Handle overlap
                if let SlotType::Data = slot.slot_type {
                    if let Some(ref data) = slot.data {
                        // Add portion before global if it exists
                        if slot.offset < offset {
                            let before_size = offset - slot.offset;
                            new_slots.push(MemorySlot {
                                offset: slot.offset,
                                size: before_size,
                                slot_type: SlotType::Data,
                                data: Some(data[..before_size as usize].to_vec()),
                            });
                        }

                        // Add portion after global if it exists
                        if slot_end > global_end {
                            let after_offset = global_end;
                            let after_start = (global_end - slot.offset) as usize;
                            let after_size = slot_end - global_end;
                            new_slots.push(MemorySlot {
                                offset: after_offset,
                                size: after_size,
                                slot_type: SlotType::Data,
                                data: Some(data[after_start..].to_vec()),
                            });
                        }
                    }
                }
                // Skip overlapping globals as we'll replace them
            } else {
                // No overlap, keep original slot
                new_slots.push(slot.clone());
            }
        }

        // Add the global slot
        new_slots.push(MemorySlot {
            offset,
            size,
            slot_type: SlotType::Global,
            data: None,
        });

        // Sort slots by offset to maintain proper ordering
        new_slots.sort_by(|a, b| a.offset.cmp(&b.offset));
        self.slots = new_slots;
    }

    fn get_slots(&self) -> &[MemorySlot] {
        &self.slots
    }
}
