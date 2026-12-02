use std::fs;

use anyhow::{bail, Result};
use colored::Colorize;
use log::{info, warn};
use wasmparser::{FuncType, Parser, Payload::*, RecGroup};

/// Print wasm stat that we can understand
/// Starting point for wasm analysis
pub fn print_wasm_stat(wasm_bytes: &[u8]) -> Result<()> {
    let parser = Parser::new(0);

    let mut types = Vec::<FuncType>::new();

    for payload in parser.parse_all(wasm_bytes) {
        let payload = payload?;
        match payload {
            Version {
                num,
                encoding,
                range,
            } => {
                println!("-> Version: {:?} {:?} {:?}", num, encoding, range);
            }
            TypeSection(reader) => {
                println!("-> Type section with {} types", reader.count());
                let header_msg = format!("{:>2} {:<10}", "index".underline(), "type".underline());
                println!("\t {}", header_msg);
                for (i, ty) in reader.into_iter().enumerate() {
                    let ty = ty?;
                    let mut tys = ty.types();
                    if tys.len() != 1 {
                        bail!("Expect 1 type in type section, but got {}", tys.len());
                    }
                    let ty = tys.next().unwrap().unwrap_func();
                    types.push(ty.clone());
                    let params = ty
                        .params()
                        .iter()
                        .map(|ty| ty.to_string())
                        .collect::<Vec<String>>()
                        .into_boxed_slice();
                    let results = ty
                        .results()
                        .iter()
                        .map(|ty| ty.to_string())
                        .collect::<Vec<String>>()
                        .into_boxed_slice();

                    // let ty_ty = &ty.inner;
                    let row = format!("{:>2} {:<10}", i, format!("{:?}", ty));
                    println!("\t {row}");
                }
            }
            ImportSection(reader) => {
                println!("-> Import section with {} imports", reader.count());
            }
            FunctionSection(reader) => {
                println!("-> Function section with {} functions", reader.count());

                let header_msg = format!(
                    "{:<10} {:<10}",
                    "(type index)".underline(),
                    "type".underline()
                );
                for func in reader {
                    let ty_idx = func?;
                    let row = format!(
                        "{:<10} {:<10}",
                        format!("{:?}", ty_idx),
                        format!("{:?}", types[ty_idx as usize])
                    );
                    println!("\t {row}");
                }
            }
            TableSection(section_limited) => {
                println!("-> Table section: {:?}", section_limited);
                println!("\t {:<10} {:<10}", "init".underline(), "type".underline());
                for table in section_limited {
                    let table = table?;
                    let row = format!(
                        "{:<10} {:<10}",
                        format!("{:?}", table.init),
                        format!("{:?}", table.ty)
                    );
                    println!("\t {row}");
                }
            }
            MemorySection(section_limited) => {
                // println!("-> Memory section: {:?}", section_limited);
                println!("-> {}", "Memory section".bold());
                let header_msg = format!(
                    "{:<10} {:<10} {:<10}",
                    "initial", "maximum", "page_size_log2"
                )
                .underline();
                println!("\t {}", header_msg);
                for memory_type in section_limited {
                    let memory_type = memory_type?;
                    let row = format!(
                        "{:<10} {:<10} {:<10}",
                        memory_type.initial,
                        format!("{:?}", memory_type.maximum),
                        format!("{:?}", memory_type.page_size_log2)
                    );
                    println!("\t {row}");
                }
            }
            GlobalSection(section_limited) => {
                println!("-> {}", "Global section".bold());
                let header_msg =
                    format!("{:<60} {:<40}", "init_expr".underline(), "type".underline());
                println!("\t {}", header_msg);
                for global in section_limited {
                    let global = global?;
                    let init_expr = &global.init_expr;
                    let ty = &global.ty;

                    let row = format!(
                        "{:<60} {:<40}",
                        format!("{:?}", init_expr),
                        format!("{:?}", ty)
                    );
                    println!("\t {row}");
                }
            }
            ExportSection(section_limited) => {
                println!("-> Export section: {:?}", section_limited);
                println!(
                    "\t {:<10} {:<10} {:<10}",
                    "name".underline(),
                    "kind".underline(),
                    "index".underline()
                );
                for export in section_limited {
                    let export = export?;
                    println!(
                        "\t {:<10} {:<10} {:<10}",
                        export.name,
                        format!("{:?}", export.kind),
                        export.index
                    );
                }
            }
            StartSection { func, range } => {
                println!("-> Start section: {:?} {:?}", func, range);
            }
            ElementSection(section_limited) => {
                println!("-> Element section: {:?}", section_limited);
            }
            DataSection(section_limited) => {
                println!("-> Data section: {:?}", section_limited);
            }
            CodeSectionStart { count, range, size } => {
                println!("-> Code section start: {:?} {:?} {:?}", count, range, size);
            }
            CodeSectionEntry(function_body) => {
                println!("-> Code section entry: {:?}", function_body);
            }
            ModuleSection {
                parser,
                unchecked_range,
            } => {
                warn!("Unhandled Module section");
            }
            CustomSection(custom_section_reader) => {
                println!(
                    "{}",
                    format!("..SKIP: Custom section: {:?}", custom_section_reader).dimmed()
                );
            }
            End(size) => {
                println!("-> End section: {:?}", size);
            }
            _ => {
                bail!("Unsupported payload: {:?}", payload);
            }
        }
        println!();
    }
    Ok(())
}

pub fn collect_stat(wasm_bytes: &[u8]) -> Result<()> {
    // let parser = Parser::new(0);

    Ok(())
}

#[cfg(test)]
mod test_stat {
    use super::*;
    use crate::test::test_data_path;

    #[test]
    fn test_collect_stat() -> Result<()> {
        println!("test_collect_stat");
        // let wasm_bytes = fs::read(test_data_path().join("simple/add_i32.wasm"))?;
        // let wasm_bytes = parse_bytes(&wasm_bytes)?;
        // collect_stat(&wasm_bytes)?;
        Ok(())
    }

    fn init_logger() {
        let mut builder = env_logger::Builder::new();
        builder.filter_level(log::LevelFilter::Debug);
        builder.init();
    }

    #[test]
    fn test_print_wasm_stat() -> Result<()> {
        init_logger();
        let test_targets = vec![
            "simple/add_i32.wasm",
            "simple/qsort_i32.wasm",
            "mbedtls/eval_base64.O0.wasm",
            "mbedtls/eval_aes.O0.wasm",
        ];

        for target in test_targets {
            let wasm_bytes = fs::read(test_data_path().join(target))?;
            println!();
            println!("{}", target.bold().underline());
            print_wasm_stat(&wasm_bytes)?;
        }
        Ok(())
    }
}
