use anyhow::{Context, Result};
use clap::Parser;
use obv::omachine::machine::{
    instance::MachineInstance, strategy::Strategy as ObvStrategy, MachineCompiler, MachineConfig,
    OUnitCycle,
};
use std::{cmp::min, path::PathBuf};
use wasm_to_obv::evaluator::eval::Evaluator;
use wasmtime::{Engine, Linker, Module, Store, Val, ValType};

#[derive(Parser, Debug)]
#[command(author, version, about, long_about = None)]
struct Args {
    #[clap(long, default_value = "demo.wasm")]
    wasm: PathBuf,

    #[clap(long, default_value = "output")]
    symbol: String,

    #[clap(long, default_value_t = 10)]
    len: usize,

    #[clap(long)]
    show_wasm: bool,
}

struct MemoryView {
    offset: usize,
    bytes: Vec<u8>,
    invoke_params: Vec<u32>,
}

fn main() -> Result<()> {
    let args = Args::parse();
    let wasm_bytes = std::fs::read(&args.wasm)
        .with_context(|| format!("failed to read {}", args.wasm.display()))?;

    let wasm = run_wasm(&wasm_bytes, &args.symbol, args.len)?;
    let obv = run_obv(&wasm_bytes, wasm.offset, args.len, &wasm.invoke_params)?;

    println!(
        "symbol {} @ 0x{:x}, len {}",
        args.symbol, wasm.offset, args.len
    );
    if args.show_wasm {
        print_view("wasm", &wasm);
    }
    print_view("obv", &obv);
    println!(
        "match {}",
        if wasm.bytes == obv.bytes { "yes" } else { "no" }
    );

    Ok(())
}

fn run_wasm(wasm_bytes: &[u8], symbol: &str, len: usize) -> Result<MemoryView> {
    let engine = Engine::default();
    let module = Module::new(&engine, wasm_bytes)?;
    let linker = Linker::new(&engine);
    let mut store = Store::new(&engine, ());
    let instance = linker.instantiate(&mut store, &module)?;

    let memory = instance
        .get_memory(&mut store, "memory")
        .context("missing memory export")?;
    let global = instance
        .get_global(&mut store, symbol)
        .with_context(|| format!("missing exported symbol {symbol}"))?;
    let offset = global_i32(&mut store, &global, symbol)?;

    let main = instance
        .get_func(&mut store, "main")
        .context("missing main export")?;
    let param_types = main.ty(&store).params().collect::<Vec<_>>();
    let result_types = main.ty(&store).results().collect::<Vec<_>>();
    let params = zero_params(&param_types)?;
    let mut results = zero_results(&result_types)?;
    main.call(&mut store, &params, &mut results)?;

    let mut bytes = vec![0; len];
    memory.read(&store, offset, &mut bytes)?;
    Ok(MemoryView {
        offset,
        bytes,
        invoke_params: params
            .iter()
            .map(|v| match v {
                Val::I32(x) => Ok(*x as u32),
                other => anyhow::bail!("OBV demo only supports i32 params, got {other:?}"),
            })
            .collect::<Result<Vec<_>>>()?,
    })
}

fn run_obv(
    wasm_bytes: &[u8],
    offset: usize,
    len: usize,
    invoke_params: &[u32],
) -> Result<MemoryView> {
    let evaluator = Evaluator::from_wasm_bytes(wasm_bytes)?;

    let mut ocycle = OUnitCycle::all_units()
        .insert_periodic_swap_ops(1)
        .insert_periodic_swap_ops(1)
        .units()
        .to_vec();
    ocycle.append(&mut ocycle.clone());

    let instance = MachineInstance::new(
        MachineCompiler::default_eval().strategy(ObvStrategy::Raw(ocycle)),
        MachineConfig {
            max_data_size: Some(100_000),
            max_code_size: Some(100_000),
            ..MachineConfig::default_eval()
        },
        evaluator.obv_prog(),
    )?
    .into_refcell_rc();

    {
        let mut instance = instance.borrow_mut();
        instance.set_fo_period(&[4000_u32, 4000, 4000, 4000]);
        instance.adjust_data_size(100_000);
        instance.adjust_code_size(100_000);
        instance.adjust_stack_size(20_000);
        instance.adjust_frame_size(1_000);
    }

    let (_, memory) = instance.borrow_mut().test_call("main", invoke_params)?;
    let end = min(offset + len, memory.len());
    let bytes = memory
        .get(offset..end)
        .with_context(|| format!("OBV memory is too small for offset 0x{offset:x}"))?
        .to_vec();
    Ok(MemoryView {
        offset,
        bytes,
        invoke_params: invoke_params.to_vec(),
    })
}

fn global_i32(store: &mut Store<()>, global: &wasmtime::Global, symbol: &str) -> Result<usize> {
    match global.get(store) {
        Val::I32(v) => Ok(v as usize),
        Val::I64(v) => Ok(v as usize),
        other => anyhow::bail!("symbol {symbol} is not an integer address: {other:?}"),
    }
}

fn zero_params(types: &[ValType]) -> Result<Vec<Val>> {
    types
        .iter()
        .map(|ty| match ty {
            ValType::I32 => Ok(Val::I32(0)),
            ValType::I64 => Ok(Val::I64(0)),
            ValType::F32 => Ok(Val::F32(0)),
            ValType::F64 => Ok(Val::F64(0)),
            other => anyhow::bail!("unsupported main parameter type: {other:?}"),
        })
        .collect()
}

fn zero_results(types: &[ValType]) -> Result<Vec<Val>> {
    types
        .iter()
        .map(|ty| match ty {
            ValType::I32 => Ok(Val::I32(0)),
            ValType::I64 => Ok(Val::I64(0)),
            ValType::F32 => Ok(Val::F32(0)),
            ValType::F64 => Ok(Val::F64(0)),
            other => anyhow::bail!("unsupported main result type: {other:?}"),
        })
        .collect()
}

fn print_view(label: &str, view: &MemoryView) {
    println!("{label}:");
    for (row, chunk) in view.bytes.chunks(16).enumerate() {
        let offset = view.offset + row * 16;
        print!("{offset:08x}  ");

        for i in 0..16 {
            if let Some(byte) = chunk.get(i) {
                print!("{byte:02x} ");
            } else {
                print!("   ");
            }

            if i == 7 {
                print!(" ");
            }
        }

        print!(" |");
        for byte in chunk {
            let ch = if byte.is_ascii_graphic() || *byte == b' ' {
                *byte as char
            } else {
                '.'
            };
            print!("{ch}");
        }
        println!("|");
    }
}
