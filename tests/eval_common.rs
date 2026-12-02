#[allow(unused_imports)]
pub use anyhow::Result;
pub use log::*;
pub use obv::oarch::{codec::Program, opcode::OpCode};
pub use obv::omachine::emulator::Emulator;
pub use std::collections::HashMap;
pub use std::path::*;
pub use std::time::Instant;
use std::{cell::RefCell, ops::Range, rc::Rc, time::Duration};
use wasm_to_obv::transpiler::WasmToObvTranspiler;
use wasmtime::*;

// Define global memory address ranges
pub const GLOBAL_START_ADDRESS: usize = 0;
pub const GLOBAL_DATA_SIZE: usize = 64;

#[derive(Debug)]
pub struct WasmExecutionResult {
    pub return_value: i32,
    pub exports: HashMap<String, i32>,
    pub memory_before: Vec<u8>,
    pub memory_after: Vec<u8>,
    pub duration: Duration,
}

pub struct ObvExecutionResult {
    pub return_value: i32,
    pub memory_before: Vec<u8>,
    pub memory_after: Vec<u8>,
    pub duration: Duration,
}

pub fn init_logger() {
    env_logger::Builder::from_default_env()
        .filter_level(log::LevelFilter::Info)
        .try_init()
        .ok();
}

pub fn get_bench_target_dir() -> PathBuf {
    std::env::var_os("BENCH_TARGET_DIR")
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("./bench_target"))
}

pub fn run_wasmtime_entry(wasm_path: &str, repeat: i32) -> Result<WasmExecutionResult> {
    let engine = Engine::default();
    let module = wasmtime::Module::from_file(&engine, wasm_path)?;
    let linker: Linker<()> = Linker::new(&engine);
    let mut store = wasmtime::Store::new(&engine, ());

    let instance = Instance::new(&mut store, &module, &[])?;

    // Get memory for reading values
    let memory = instance
        .get_memory(&mut store, "memory")
        .ok_or_else(|| anyhow::anyhow!("No memory export found"))?;

    // Get all exports before any execution
    let mut exports = HashMap::new();
    let export_names: Vec<String> = instance
        .exports(&mut store)
        .map(|export| export.name().to_string())
        .collect();

    for name in export_names {
        if let Some(export) = instance.get_export(&mut store, &name) {
            match export {
                Extern::Global(global) => {
                    let value = global.get(&mut store).i32().unwrap();
                    exports.insert(name, value);
                }
                _ => {}
            }
        }
    }

    // Get memory before execution
    let memory_size = memory.size(&store) as usize;
    let mut memory_before = vec![0u8; memory_size * 65536];
    memory.read(&mut store, 0, &mut memory_before)?;

    // Call entry function
    let entry: TypedFunc<i32, i32> = instance.get_typed_func::<(i32), i32>(&mut store, "entry")?;
    let now = Instant::now();
    let result = entry.call(&mut store, (repeat))?;
    let duration = now.elapsed();
    // Get memory after execution
    let mut memory_after = vec![0u8; memory_size * 65536];
    memory.read(&mut store, 0, &mut memory_after)?;

    Ok(WasmExecutionResult {
        return_value: result,
        exports,
        memory_before,
        memory_after,
        duration,
    })
}

pub fn run_wasmtime_no_param(wasm_path: &str, function_name: &str) -> Result<WasmExecutionResult> {
    let engine = Engine::default();
    let module = wasmtime::Module::from_file(&engine, wasm_path)?;
    let linker: Linker<()> = Linker::new(&engine);
    let mut store = wasmtime::Store::new(&engine, ());
    let instance = Instance::new(&mut store, &module, &[])?;

    // Get memory for reading values
    let memory = instance
        .get_memory(&mut store, "memory")
        .ok_or_else(|| anyhow::anyhow!("No memory export found"))?;

    // Get all exports before any execution
    let mut exports = HashMap::new();
    let export_names: Vec<String> = instance
        .exports(&mut store)
        .map(|export| export.name().to_string())
        .collect();

    for name in export_names {
        if let Some(export) = instance.get_export(&mut store, &name) {
            match export {
                Extern::Global(global) => {
                    let value = global.get(&mut store).i32().unwrap();
                    exports.insert(name, value);
                }
                _ => {}
            }
        }
    }

    // Get memory before execution
    let memory_size = memory.size(&store) as usize;
    let mut memory_before = vec![0u8; memory_size * 65536];
    memory.read(&mut store, 0, &mut memory_before)?;

    // Call entry function
    let entry: TypedFunc<(), i32> =
        instance.get_typed_func::<(), i32>(&mut store, function_name)?;
    let now = Instant::now();
    let result = entry.call(&mut store, ())?;
    let duration = now.elapsed();

    // Get memory after execution
    let mut memory_after = vec![0u8; memory_size * 65536];
    memory.read(&mut store, 0, &mut memory_after)?;

    Ok(WasmExecutionResult {
        return_value: result,
        exports,
        memory_before,
        memory_after,
        duration,
    })
}

pub fn run_obv_emu_entry(
    wat_path: &str,
    repeat: i32,
    memory_size: usize,
    trace: bool,
) -> Result<ObvExecutionResult> {
    init_logger();

    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wat(&std::fs::read_to_string(wat_path)?)?;
    transpiler.save_results_into_file(wat_path)?;
    let prg = transpiler.into_obv_program()?;
    let mut emu = Emulator::new(&prg);
    emu.config().set_trace_op(trace).set_delay_ms(0);
    let before_memory = emu.mem_read(0, memory_size).to_vec();
    let now = Instant::now();
    emu.call("@entry", &[repeat.try_into().unwrap()])?;
    let duration = now.elapsed();
    let after_memory = emu.mem_read(0, memory_size).to_vec();
    let ret = emu.stack_all()[0];

    // info!("{}", prg.info());

    Ok(ObvExecutionResult {
        return_value: ret as i32,
        memory_before: before_memory,
        memory_after: after_memory,
        duration,
    })
}

pub fn run_obv_emu_no_param(
    wat_path: &str,
    function_name: &str,
    memory_size: usize,
    trace: bool,
) -> Result<ObvExecutionResult> {
    init_logger();

    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wat(&std::fs::read_to_string(wat_path)?)?;
    transpiler.save_results_into_file(wat_path)?;
    let prg = transpiler.into_obv_program()?;
    let mut emu = Emulator::new(&prg);
    emu.config().set_trace_op(trace).set_delay_ms(1);
    let before_memory = emu.mem_read(0, memory_size).to_vec();
    let now = Instant::now();
    emu.call(function_name, &[])?;
    let duration = now.elapsed();
    let after_memory = emu.mem_read(0, memory_size).to_vec();

    let ret = emu.stack_all()[0];

    // info!("{}", prg.info());

    Ok(ObvExecutionResult {
        return_value: ret as i32,
        memory_before: before_memory,
        memory_after: after_memory,
        duration,
    })
}

pub fn compare_memory_states_with_global_overlay(
    wasm_memory: &[u8],
    obv_memory: &[u8],
    start: usize,
    end: usize,
    global_start: usize,
    global_end: usize,
    print_diff: bool,
) -> bool {
    if wasm_memory.len() != obv_memory.len() {
        return false;
    }
    if end > wasm_memory.len() {
        panic!("end is greater than wasm_memory.len()");
    }

    let mut end_pos = end;
    if end_pos == 0 {
        end_pos = wasm_memory.len();
    }

    let mut is_equivalent = true;
    if print_diff {
        println!("\n Memory comparison:");
        println!("Wasmtime vs OBV execution:");
    }
    for i in start..end_pos {
        let wasm = wasm_memory[i];
        let obv = obv_memory[i];
        let is_global_range = (global_end - start) as i64 > 0
            && i >= (global_start - start)
            && i < (global_end - start);
        if print_diff {
            if is_global_range {
                if wasm != obv {
                    print!("\x1b[32m{:02x}\x1b[0m", wasm);
                } else {
                    print!("\x1b[34m{:02x}\x1b[0m", wasm);
                }
            } else {
                if wasm != obv {
                    print!("\x1b[31m{:02x}\x1b[0m", wasm);
                } else {
                    print!("{:02x}", wasm);
                }
            }
        }
        if !is_global_range && wasm != obv {
            is_equivalent = false;
        }
    }
    if print_diff {
        println!(" (Wasmtime)");
    }
    for i in start..end_pos {
        let wasm = wasm_memory[i];
        let obv = obv_memory[i];
        let is_global_range =
            (global_end - start) > 0 && i >= (global_start - start) && i < (global_end - start);
        if print_diff {
            if is_global_range {
                if wasm != obv {
                    print!("\x1b[32m{:02x}\x1b[0m", obv);
                } else {
                    print!("\x1b[34m{:02x}\x1b[0m", obv);
                }
            } else {
                if wasm != obv {
                    print!("\x1b[31m{:02x}\x1b[0m", obv);
                } else {
                    print!("{:02x}", obv);
                }
            }
        }
    }
    if print_diff {
        println!(" (OBV)");
    }
    if is_equivalent {
        println!(
            "\t\t\t[✓] Memory states are equal for range {} - {}",
            start, end_pos
        );
        println!(
            "\t\t\t[✓] Excluding relative global area: {} - {}",
            global_start - start,
            global_end - start
        );
    } else {
        println!(
            "\t\t\t[X] Memory states are not equal for range {} - {}, excluding global area",
            start, end_pos
        );
        println!(
            "\t\t\t[X] Excluding relative global area: {} - {}",
            global_start - start,
            global_end - start
        );
    }

    is_equivalent
}

pub fn compare_memory_states(
    wasm_memory: &[u8],
    obv_memory: &[u8],
    start: usize,
    end: usize,
    print_diff: bool,
) -> bool {
    if wasm_memory.len() != obv_memory.len() {
        return false;
    }
    if end > wasm_memory.len() {
        panic!("end is greater than wasm_memory.len()");
    }

    let mut is_equivalent = true;
    if print_diff {
        info!("\nMemory comparison:");
        info!("Wasmtime vs OBV execution:");
    }
    for i in start..end {
        let wasm = wasm_memory[i];
        let obv = obv_memory[i];
        if wasm != obv {
            if print_diff {
                print!("\x1b[31m{:02x}\x1b[0m", wasm);
            }
            is_equivalent = false;
        } else {
            if print_diff {
                print!("{:02x}", wasm);
            }
        }
    }
    if print_diff {
        info!(" (Wasmtime)");
    }
    for i in start..end {
        let wasm = wasm_memory[i];
        let obv = obv_memory[i];
        if wasm != obv {
            if print_diff {
                print!("\x1b[31m{:02x}\x1b[0m", obv);
            }
        } else {
            if print_diff {
                print!("{:02x}", obv);
            }
        }
    }
    if print_diff {
        info!(" (OBV)");
    }
    if is_equivalent {
        info!("\t[+]Memory states are equal for range {} - {}", start, end);
    } else {
        info!(
            "\t[-]Memory states are not equal for range {} - {}",
            start, end
        );
    }

    is_equivalent
}

pub fn basic_test(base_path: &str, start: usize, end: usize, print_verbose: bool) -> Result<()> {
    init_logger();
    info!(
        "========================================================================================="
    );
    info!("Running 3-way basic test for {}", base_path);

    let repeat = 1;
    let wasm_path = format!("{}.wasm", base_path);
    let wasm_result = run_wasmtime_entry(&wasm_path, repeat)?;

    let wasm_lowered_path = format!("{}.lowered.wasm", base_path);
    let wasm_lowered_result = run_wasmtime_entry(&wasm_lowered_path, repeat)?;

    let wat_path = format!("{}.lowered.wat", base_path);
    let obv_result = run_obv_emu_entry(&wat_path, repeat, wasm_result.memory_before.len(), false)?;

    let mut wasm_changed_bytes = 0;
    for i in 0..wasm_result.memory_before.len() {
        if wasm_result.memory_before[i] != wasm_result.memory_after[i] {
            wasm_changed_bytes += 1;
        }
    }

    let mut wasm_lowered_changed_bytes = 0;
    for i in 0..wasm_lowered_result.memory_before.len() {
        if wasm_lowered_result.memory_before[i] != wasm_lowered_result.memory_after[i] {
            wasm_lowered_changed_bytes += 1;
        }
    }

    let mut obv_changed_bytes = 0;
    for i in 0..obv_result.memory_before.len() {
        if obv_result.memory_before[i] != obv_result.memory_after[i] {
            obv_changed_bytes += 1;
        }
    }

    info!("\t[+] Executables");
    info!("\t\t[-] Wasm path: {}", wasm_path);
    info!("\t\t[-] Wasm lowered path: {}", wasm_lowered_path);
    info!("\t\t[-] OBV path: {}", wat_path);

    info!(
        "\t[{}] Results",
        if wasm_result.return_value == wasm_lowered_result.return_value
            && wasm_result.return_value == obv_result.return_value
        {
            "✓"
        } else {
            "-"
        }
    );
    info!("\t\t[-] Wasmtime result: {}", wasm_result.return_value);
    info!(
        "\t\t[-] Wasm lowered result: {}",
        wasm_lowered_result.return_value
    );
    info!("\t\t[-] OBV result: {}", obv_result.return_value);

    info!("\t[+] Memory changes");
    info!("\t\t[-] Wasm: {} bytes", wasm_changed_bytes);
    info!("\t\t[-] Wasm lowered: {} bytes", wasm_lowered_changed_bytes);
    info!("\t\t[-] OBV: {} bytes", obv_changed_bytes);

    if print_verbose {
        // Print exported globals
        for (name, value) in &wasm_result.exports {
            info!("\t[-] Global {}: value = {}", name, value);
        }
    }

    let mut global_start = GLOBAL_START_ADDRESS;
    if let Some(global_allocation) = wasm_result.exports.get("global_allocation") {
        global_start = *global_allocation as usize;
        // compare_memory_states_with_global_overlay(&obv_result.memory_before, &obv_result.memory_after, start, end, global_start, global_start + 32, print_verbose);
    }

    println!("\t[+] Memory comparison");
    println!("\t\t[-] Wasm vs Wasm lowered");
    let wasm_vs_lowered = compare_memory_states_with_global_overlay(
        &wasm_result.memory_after,
        &wasm_lowered_result.memory_after,
        start,
        end,
        global_start,
        global_start + GLOBAL_DATA_SIZE,
        print_verbose,
    );
    println!("\t\t[-] Wasm lowered vs OBV");
    let lowered_vs_obv = compare_memory_states_with_global_overlay(
        &wasm_lowered_result.memory_after,
        &obv_result.memory_after,
        start,
        end,
        global_start,
        global_start + GLOBAL_DATA_SIZE,
        print_verbose,
    );

    info!(
        "\t[{}] Wasm vs Wasm lowered: {}",
        if wasm_vs_lowered {
            "\x1b[32mPASSED\x1b[0m"
        } else {
            "\x1b[31mFAILED\x1b[0m"
        },
        wasm_vs_lowered
    );
    info!(
        "\t[{}] Wasm lowered vs OBV: {}",
        if lowered_vs_obv {
            "\x1b[32mPASSED\x1b[0m"
        } else {
            "\x1b[31mFAILED\x1b[0m"
        },
        lowered_vs_obv
    );

    assert_eq!(
        wasm_lowered_result.return_value, obv_result.return_value,
        "Wasm lowered and OBV return values differ"
    );
    assert!(
        lowered_vs_obv,
        "Wasm lowered and OBV memory states are not equal"
    );

    // Check if wasm memory changed in 0-1024
    for i in global_start..global_start + GLOBAL_DATA_SIZE {
        if wasm_result.memory_before[i] != wasm_result.memory_after[i] {
            for i in global_start..global_start + GLOBAL_DATA_SIZE {
                if wasm_result.memory_before[i] != wasm_result.memory_after[i] {
                    print!("\x1b[31m{:02x}\x1b[0m", wasm_result.memory_after[i]);
                } else {
                    print!("{:02x}", wasm_result.memory_after[i]);
                }
            }
            panic!(
                "Wasm memory changed in {}-{} at byte {}",
                global_start,
                global_start + GLOBAL_DATA_SIZE,
                i
            );
            return Err(anyhow::anyhow!(
                "Wasm memory changed in {}-{} at byte {}",
                global_start,
                global_start + GLOBAL_DATA_SIZE,
                i
            ));
        }
    }
    info!("\t[+] Execution time");
    info!("\t\t[-] Wasmtime: {} ns", wasm_result.duration.as_nanos());
    info!(
        "\t\t[-] Wasm lowered: {} ns ({}x)",
        wasm_lowered_result.duration.as_nanos(),
        wasm_lowered_result.duration.as_nanos() / wasm_result.duration.as_nanos()
    );
    info!(
        "\t\t[-] OBV: {} ns ({}x, {}x)",
        obv_result.duration.as_nanos(),
        obv_result.duration.as_nanos() / wasm_result.duration.as_nanos(),
        obv_result.duration.as_nanos() / wasm_lowered_result.duration.as_nanos()
    );

    info!("=========================================================================================\n");
    Ok(())
}

pub fn basic_test_only_lowered(
    base_path: &str,
    start: usize,
    end: usize,
    print_verbose: bool,
) -> Result<()> {
    init_logger();
    info!(
        "========================================================================================="
    );
    info!("Running 2-way basic test for {}", base_path);

    let repeat = 1;

    let wasm_lowered_path = format!("{}.lowered.wasm", base_path);
    let wasm_lowered_result = run_wasmtime_entry(&wasm_lowered_path, repeat)?;

    let wat_path = format!("{}.lowered.wat", base_path);
    let obv_result = run_obv_emu_entry(
        &wat_path,
        repeat,
        wasm_lowered_result.memory_before.len(),
        false,
    )?;

    let mut wasm_lowered_changed_bytes = 0;
    for i in 0..wasm_lowered_result.memory_before.len() {
        if wasm_lowered_result.memory_before[i] != wasm_lowered_result.memory_after[i] {
            wasm_lowered_changed_bytes += 1;
        }
    }

    let mut obv_changed_bytes = 0;
    for i in 0..obv_result.memory_before.len() {
        if obv_result.memory_before[i] != obv_result.memory_after[i] {
            obv_changed_bytes += 1;
        }
    }

    if print_verbose {
        // Print exported globals
        for (name, value) in &wasm_lowered_result.exports {
            println!("\t[-] Global {}: value = {}", name, value);
        }
    }

    let mut global_start = GLOBAL_START_ADDRESS;
    if let Some(global_allocation) = wasm_lowered_result.exports.get("global_allocation") {
        global_start = *global_allocation as usize;
        // compare_memory_states_with_global_overlay(&obv_result.memory_before, &obv_result.memory_after, start, end, global_start, global_start + 32, print_verbose);
    }

    println!("\t[+] Memory comparison");
    println!("\t\t[-] Wasm lowered vs OBV");
    let lowered_vs_obv = compare_memory_states_with_global_overlay(
        &wasm_lowered_result.memory_after,
        &obv_result.memory_after,
        start,
        end,
        global_start,
        global_start + GLOBAL_DATA_SIZE,
        print_verbose,
    );

    println!(
        "\t[{}] Wasm lowered vs OBV: {}",
        if lowered_vs_obv {
            "\x1b[32mPASSED\x1b[0m"
        } else {
            "\x1b[31mFAILED\x1b[0m"
        },
        lowered_vs_obv
    );

    println!("\t[+] Executables");
    println!("\t\t[-] Wasm lowered path: {}", wasm_lowered_path);
    println!("\t\t[-] OBV path: {}", wat_path);

    println!(
        "\t[{}] Results",
        if wasm_lowered_result.return_value == obv_result.return_value {
            "✓"
        } else {
            "-"
        }
    );
    println!(
        "\t\t[-] Wasm lowered result: {}",
        wasm_lowered_result.return_value
    );
    println!("\t\t[-] OBV result: {}", obv_result.return_value);

    println!("\t[+] Memory changes");
    println!("\t\t[-] Wasm lowered: {} bytes", wasm_lowered_changed_bytes);
    println!("\t\t[-] OBV: {} bytes", obv_changed_bytes);

    assert_eq!(
        wasm_lowered_result.return_value, obv_result.return_value,
        "Wasm lowered and OBV return values differ"
    );
    assert!(
        lowered_vs_obv,
        "Wasm lowered and OBV memory states are not equal"
    );

    assert!(
        wasm_lowered_result.return_value >= 0,
        "returned a negative value"
    );

    // Check if wasm memory changed in 0-1024
    for i in global_start..global_start + GLOBAL_DATA_SIZE {
        if wasm_lowered_result.memory_before[i] != wasm_lowered_result.memory_after[i] {
            for i in 0..1024 {
                if wasm_lowered_result.memory_before[i] != wasm_lowered_result.memory_after[i] {
                    print!("\x1b[31m{:02x}\x1b[0m", wasm_lowered_result.memory_after[i]);
                } else {
                    print!("{:02x}", wasm_lowered_result.memory_after[i]);
                }
            }
            panic!(
                "Wasm memory changed in {}-{} at byte {}",
                global_start,
                global_start + GLOBAL_DATA_SIZE,
                i
            );
            return Err(anyhow::anyhow!(
                "Wasm memory changed in {}-{} at byte {}",
                global_start,
                global_start + GLOBAL_DATA_SIZE,
                i
            ));
        }
    }
    info!("\t[+] Execution time");
    info!(
        "\t\t[-] Wasm lowered: {} ns",
        wasm_lowered_result.duration.as_nanos()
    );
    info!(
        "\t\t[-] OBV: {} ns ({}x)",
        obv_result.duration.as_nanos(),
        obv_result.duration.as_nanos() / wasm_lowered_result.duration.as_nanos()
    );

    info!("=========================================================================================\n");
    Ok(())
}
