use anyhow::{anyhow, Result};
use clap::Parser;
use std::path::{Path, PathBuf};
use wasm_to_obv::transpiler::WasmToObvTranspiler;

#[derive(Parser, Debug)]
#[command(author, version, about, long_about = None)]
struct Args {
    input_path: PathBuf,

    #[clap(short, long)]
    output: Option<PathBuf>,
}

fn default_output_path(input_path: &Path) -> PathBuf {
    PathBuf::from(format!(
        "./output/{}",
        input_path.file_stem().unwrap_or_default().to_string_lossy()
    ))
}

fn main() -> Result<()> {
    let args = Args::parse();
    let output_path = args
        .output
        .unwrap_or_else(|| default_output_path(&args.input_path));
    let output_path = output_path
        .to_str()
        .ok_or_else(|| anyhow!("Output path is not valid UTF-8"))?;

    let wasm_bytes = std::fs::read(&args.input_path)
        .map_err(|e| anyhow!("Failed to read '{}': {:?}", args.input_path.display(), e))?;
    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wasm(&wasm_bytes)?;
    transpiler.save_obv(output_path)?;

    Ok(())
}
