use anyhow::{Context, Result};
use clap::Parser;
use obv::oarch::codec::Program;
use obv::omachine::emulator::Emulator;
use std::fs::File;
use std::io::{self, Write};
use std::path::PathBuf;

#[derive(Parser)]
#[command(version, about, long_about = None)]
struct Args {
    /// Input assembly file
    #[arg(long)]
    input: PathBuf,

    /// Call a function
    #[arg(long)]
    call: String,

    /// Enable trace operation
    #[arg(long, default_value_t = false)]
    trace: bool,

    /// Delay between operations (in ms)
    #[arg(long, default_value_t = 0)]
    trace_delay: u64,

    /// Dump memory after execution
    #[arg(long)]
    dump: Option<PathBuf>,

    /// Dump memory to stdout
    #[arg(long)]
    dump_stdout: bool,
}

/// Obv Emulator
/// Execute Human-readable Obv Assembly to Machine Code
fn main() -> Result<()> {
    env_logger::Builder::from_default_env()
        .filter_level(log::LevelFilter::Debug)
        .init();

    let args = Args::parse();

    let machine_code = Program::from_asm_file(args.input)?;

    let mut emu = Emulator::new(&machine_code);
    emu.config()
        .set_trace_op(args.trace)
        .set_delay_ms(args.trace_delay);

    let ret = emu.call0(&args.call)?;

    if args.dump_stdout {
        dump_memory(&emu, &mut io::stdout())?;
    }

    if let Some(path) = args.dump {
        let mut file = File::create(path)?;
        dump_memory(&emu, &mut file)?;
    }

    fn dump_memory(emu: &Emulator, out: &mut impl Write) -> Result<()> {
        unimplemented!();
        // let data = emu.data.clone();
        // let mut syms = emu.data_syms.clone();

        // syms.sort_by_key(|(k, _)| *k);
        // syms.push((emu.code.len(), "---data end---".to_string()));

        // let mut sym_it = syms.iter();

        // let mut cur_sym = sym_it.next().unwrap();

        // let mut n_rep = 0;
        // let mut prev = 0;

        // // writeln!(out, "0x{:04x} {}:", data_start, "DATA")?;
        // // Read data byte by byte
        // for (i, b) in data.iter().enumerate() {
        //     if cur_sym.1 == i {
        //         writeln!(out, "\n{}: 0x{:04x} ", cur_sym.0, cur_sym.1)?;
        //         cur_sym = sym_it.next().unwrap();
        //     }

        //     if *b == prev {
        //         n_rep += 1;
        //     } else {
        //         if n_rep > 5 {
        //             writeln!(out, "... x{}", n_rep)?;
        //         }
        //         n_rep = 0;
        //     }

        //     if n_rep > 5 {
        //         continue;
        //     }

        //     if i > 0 && i % 64 == 0 {
        //         writeln!(out)?;
        //     }

        //     write!(out, "{:02x} ", b)?;
        // }
        // if n_rep > 5 {
        //     writeln!(out, "... x{}", n_rep)?;
        // }
        // writeln!(out)?;

        Ok(())
    }

    Ok(())
}
