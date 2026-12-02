#[cfg(test)]
use anyhow::{bail, Result};
use eval_common::{get_bench_target_dir, init_logger};
use log::info;
use obv::omachine::emulator::Emulator;
use std::{
    ops::Range,
    time::{Duration, Instant},
};
use wasm_to_obv::evaluator::eval::Evaluator;

mod eval_common;

#[derive(Debug)]
pub struct FastTestResult {
    pub obv_per_wasm: f64,
    pub obv_duration: Duration,
    pub wasm_duration: Duration,
}

fn crypto_wasm_path(group: &str, target: &str) -> String {
    get_bench_target_dir()
        .join("crypto")
        .join(group)
        .join(target)
        .join("main.lowered.wasm")
        .to_string_lossy()
        .into_owned()
}

/// Run wasm via wasmtime and the OBV emulator, then compare their final memory.
fn test_emu(
    wasm_path: &str,
    // Compare all memory by default (=None)
    mem_cmp_range: Option<Range<usize>>,
    measure_repeat: u32,
) -> Result<FastTestResult> {
    let e = Evaluator::from_wasm_path(wasm_path)?;
    let invoke = ("entry".into(), vec![1]);

    let wasm_res = e.eval_wasmtime(&invoke, measure_repeat, false)?;
    info!("wasm_res: {}", wasm_res);

    let wasm_mem = wasm_res.get_memory();
    let memory_size = wasm_mem.len();

    let mut total_emu = Duration::ZERO;
    let mut emu_memory: Vec<u8> = Vec::new();
    for _ in 0..measure_repeat {
        let mut emu = Emulator::new(e.obv_prog());
        let now = Instant::now();
        emu.call(invoke.0.as_str(), invoke.1.as_slice())?;
        total_emu += now.elapsed();
        emu_memory = emu.mem_read(0, memory_size).to_vec();
    }
    let emu_single = total_emu / measure_repeat;

    println!(
        "emu/wasm: {}",
        emu_single.as_secs_f64() / wasm_res.single_duration.as_secs_f64()
    );
    println!("emu_single: {:?}", emu_single);
    println!("wasm_res: {}", wasm_res);

    compare_memories(wasm_mem, &emu_memory, mem_cmp_range)?;

    Ok(FastTestResult {
        obv_per_wasm: emu_single.as_secs_f64() / wasm_res.single_duration.as_secs_f64(),
        obv_duration: emu_single,
        wasm_duration: wasm_res.single_duration,
    })
}

fn compare_memories(
    wasm_mem: &[u8],
    emu_mem: &[u8],
    mem_cmp_range: Option<Range<usize>>,
) -> Result<()> {
    let min_len = wasm_mem.len().min(emu_mem.len());
    let cmp_range = mem_cmp_range.unwrap_or(64..min_len);
    let mut diffs = String::new();
    let mut failed = false;
    for i in cmp_range {
        if wasm_mem[i] != emu_mem[i] {
            failed = true;
            diffs.push_str(&format!(
                " idx[{i}]: wasm {:02x} != emu {:02x}",
                wasm_mem[i], emu_mem[i]
            ));
            println!(
                " idx[{i}]: wasm {:02x} != emu {:02x}",
                wasm_mem[i], emu_mem[i]
            );
        }
    }
    if failed {
        bail!("Memory mismatch (wasm vs emu)\n{}", diffs);
    }
    Ok(())
}

// ------------------------------------------------------------
// Ghostrider
// ------------------------------------------------------------
pub mod t_ghostrider {
    use super::*;

    fn run_test(target: &str) -> Result<()> {
        init_logger();
        let wasm_path = crypto_wasm_path("ghostrider", target);
        let res = test_emu(&wasm_path, None, 1)?;
        println!("res: {:?}", res);
        Ok(())
    }

    #[test]
    fn t_histogram() -> Result<()> {
        run_test("histogram.out")
    }

    #[test]
    fn t_binsearch() -> Result<()> {
        run_test("binsearch.out")
    }

    #[test]
    fn t_dijkstra() -> Result<()> {
        run_test("dijkstra.out")
    }

    #[test]
    fn t_findmax() -> Result<()> {
        run_test("findmax.out")
    }

    #[test]
    fn t_rsort() -> Result<()> {
        run_test("rsort.out")
    }
}

// ------------------------------------------------------------
// Applied Crypto
// ------------------------------------------------------------
mod t_applied_crypto {
    use super::*;

    fn run_test(target: &str) -> Result<()> {
        init_logger();
        let wasm_path = crypto_wasm_path("appliedCryp", target);
        let res = test_emu(&wasm_path, None, 1)?;
        println!("res: {:?}", res);
        Ok(())
    }

    #[test]
    fn t_3way() -> Result<()> {
        run_test("3way.out")
    }

    #[test]
    fn t_des() -> Result<()> {
        run_test("des.out")
    }

    #[test]
    fn t_loki91() -> Result<()> {
        run_test("loki91.out")
    }
}

// ------------------------------------------------------------
// Felics
// ------------------------------------------------------------
mod t_felices {
    use super::*;

    fn test_felics(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = crypto_wasm_path("Felics", target);
        let res = test_emu(&wasm_path, mem_cmp_range, 10)?;
        println!("res: {:?}", res);
        Ok(())
    }

    #[test]
    fn t_felics_lblock() -> Result<()> {
        test_felics("LBlock.out", None)
    }

    #[test]
    fn t_felics_led() -> Result<()> {
        test_felics("LED.out", None)
    }

    #[test]
    fn t_felics_present() -> Result<()> {
        test_felics("PRESENT.out", None)
    }

    #[test]
    fn t_felics_twine_encrypt() -> Result<()> {
        test_felics("TWINE_encrypt.out", None)
    }
}

// ------------------------------------------------------------
// BOTAN
// ------------------------------------------------------------
mod t_botan {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = crypto_wasm_path("botan", target);
        let res = test_emu(&wasm_path, mem_cmp_range, 10)?;
        println!("res: {:?}", res);
        Ok(())
    }

    #[test]
    fn t_aes() -> Result<()> {
        run_test("aes.out", None)
    }

    #[test]
    fn t_cast128() -> Result<()> {
        run_test("cast128.out", None)
    }

    #[test]
    fn t_des() -> Result<()> {
        run_test("des.out", None)
    }

    #[test]
    fn t_seed() -> Result<()> {
        run_test("seed.out", None)
    }

    #[test]
    fn t_twofish() -> Result<()> {
        run_test("twofish.out", None)
    }
}

// ------------------------------------------------------------
// Chronos
// ------------------------------------------------------------
mod t_chronos {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = crypto_wasm_path("chronos", target);
        let res = test_emu(&wasm_path, mem_cmp_range, 10)?;
        println!("res: {:?}", res);
        Ok(())
    }

    #[test]
    fn t_aes() -> Result<()> {
        run_test("aes.out", None)
    }

    #[test]
    fn t_anubis() -> Result<()> {
        run_test("anubis.out", None)
    }

    #[test]
    fn t_cast5() -> Result<()> {
        run_test("cast5.out", None)
    }

    #[test]
    fn t_cast6() -> Result<()> {
        run_test("cast6.out", None)
    }

    #[test]
    fn t_des() -> Result<()> {
        run_test("des.out", None)
    }

    #[test]
    fn t_des3() -> Result<()> {
        run_test("des3.out", None)
    }

    #[test]
    fn t_fcrypt() -> Result<()> {
        run_test("fcrypt.out", None)
    }

    #[test]
    fn t_khazad() -> Result<()> {
        run_test("khazad.out", None)
    }

    #[test]
    fn t_twofish() -> Result<()> {
        run_test("twofish.out", None)
    }
}

// ------------------------------------------------------------
// Libg
// ------------------------------------------------------------
mod t_libg {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = crypto_wasm_path("libg", target);
        let res = test_emu(&wasm_path, mem_cmp_range, 10)?;
        println!("res: {:?}", res);
        Ok(())
    }

    #[test]
    fn t_camellia() -> Result<()> {
        run_test("camellia.out", None)
    }

    #[test]
    fn t_des() -> Result<()> {
        run_test("des.out", None)
    }

    #[test]
    fn t_seed() -> Result<()> {
        run_test("seed.out", None)
    }

    #[test]
    fn t_twofish() -> Result<()> {
        run_test("twofish.out", None)
    }
}

// ------------------------------------------------------------
// Supercop
// ------------------------------------------------------------
mod t_supercop {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = crypto_wasm_path("supercop", target);
        let res = test_emu(&wasm_path, mem_cmp_range, 10)?;
        println!("res: {:?}", res);
        Ok(())
    }

    #[test]
    fn t_aes_core() -> Result<()> {
        run_test("aes_core.out", None)
    }

    #[test]
    fn t_cast_ssl() -> Result<()> {
        run_test("cast-ssl.out", None)
    }
}
