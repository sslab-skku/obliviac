use anyhow::Result;
use clap::Parser;
use obv::oarch;
use std::fs;
use std::path::PathBuf;

use oarch::assembler::*;

#[derive(Parser)]
#[command(version, about, long_about = None)]
struct Args {
    /// Input assembly file
    #[arg(short, long)]
    input: PathBuf,

    /// Output machine code file
    #[arg(short, long)]
    output: PathBuf,

    /// Enable verbose output
    #[arg(short, long, default_value_t = false)]
    verbose: bool,
}

/// Obv Assembler
/// Translate Human-readable Obv Assembly to Machine Code
fn main() -> Result<()> {
    let args = Args::parse();

    if args.verbose {
        println!("Reading assembly from: {}", args.input.display());
    }

    // Read the input file
    let asm_code = fs::read_to_string(&args.input)?;

    let machine_code = assemble(&asm_code)?;

    // Write the output
    machine_code.save(args.output.to_str().unwrap())?;

    if args.verbose {
        println!("Machine code written to: {}", args.output.display());
    }

    Ok(())
}
