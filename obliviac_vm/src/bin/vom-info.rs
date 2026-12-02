use anyhow::Result;
use clap::Parser;
// use std::fs;
// use std::path::PathBuf;
use obv::oarch;

use oarch::opcode::*;

#[derive(Parser)]
#[command(version, about, long_about = None)]
struct Args {
    /// Enable verbose output
    #[arg(long, default_value_t = false)]
    instrs: bool,
}

/// Obv Assembler
/// Translate Human-readable Obv Assembly to Machine Code
fn main() -> Result<()> {
    let args = Args::parse();

    if args.instrs {
        println!("Supported instructions:");
        println!(
            "\t{:<10} {:<4}  {:<8}  {:<8}",
            "OpCode", "u8", "bits", "imm type"
        );
        for op in oarch::opcode::OpCode::iter() {
            println!(
                "\t{:<10} {:4}  {:08b} {:?}",
                format!("{:?}", op),
                format!("{:02x}", op as u8),
                op as u8,
                op.get_imm_type()
            );
        }
        return Ok(());
    }

    Ok(())
}
