use anyhow::Result;
use clap::{command, Parser};
use wasm_to_obv::evaluator::eval::Evaluator;

use wasm_to_obv::bench_utils::wasm_bench_target_path;

#[derive(Parser, Debug)]
#[command(author, version, about, long_about = None)]
struct Args {
    #[clap(long)]
    group: String,
    #[clap(long)]
    target: String,
}

fn main() -> Result<()> {
    let a = Args::parse();

    let invoke = ("entry".into(), vec![1]);

    let group = &a.group;
    let target = &a.target;

    let wasm_path = wasm_bench_target_path(group, target);

    // Wasmtime
    let e = Evaluator::from_wasm_path(&wasm_path)?;
    let res = e.run_wasmtime(&invoke)?;

    println!("elapsed_ns={}", res.single_duration.as_nanos());

    Ok(())
}
