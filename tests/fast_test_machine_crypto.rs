#[cfg(test)]
use anyhow::{bail, Result};
use eval_common::{get_bench_target_dir, init_logger};
use log::info;
use obv::omachine::machine::instance::MachineInstance;
use obv::omachine::machine::*;
use obv::omachine::optimizer::FoOptimizer;
use std::{ops::Range, time::Duration};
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

/// Common function
fn test_naive_with_opt(
    wasm_path: &str,
    // Compare all memory by default (=None)
    mem_cmp_range: Option<Range<usize>>,
    measure_repeat: u32,
) -> Result<FastTestResult> {
    let e = Evaluator::from_wasm_path(wasm_path)?;
    let invoke = ("entry".into(), vec![1]);

    // let wasm_res = e.eval_wasmtime(&invoke, measure_repeat, false)?;
    let wasm_res = e.eval_wasmtime(&invoke, measure_repeat, false)?;
    info!("wasm_res: {}", wasm_res);

    let strategy = Strategy::Pipe(vec![
        // Strategy::OnlyUsedInsts,
        Strategy::MuxBitwise,
        Strategy::MuxCompare,
        Strategy::Proportional(40),
        Strategy::InsertPeriodicSwap(5),
    ]);

    let i = MachineInstance::new(
        MachineCompiler::default_eval().strategy(strategy),
        MachineConfig::default_eval(),
        e.obv_prog(),
    )?
    .into_refcell_rc();

    // Optimize
    let mut opt = FoOptimizer::new(i.clone(), invoke.clone())
        .cost_iter(1)
        // .max_iter(1000)
        .init_param([312, 1071, 1071, 1071])
        // .init_param_variance([100, 200, 400, 10])
        // .init_param_variance([100; 4])
        // Only For Fest optimization
        .sd_tolerance(0.001);

    opt.opt_memsize([0; 3])?;
    // opt.opt_memsize([1000000, 10000, 0])?;
    opt.opt_fo_period()?;

    let obv_res = e.eval_omachine(&mut i.borrow_mut(), &invoke, measure_repeat)?;
    info!("obv_res: {}", obv_res);

    println!(
        "obv/wasm: {}",
        obv_res.single_duration.as_secs_f64() / wasm_res.single_duration.as_secs_f64()
    );

    println!("obv_res: {}", obv_res);
    println!("wasm_res: {}", wasm_res);

    let obv_arr = obv_res
        .get_memory()
        .chunks_exact(4)
        .map(|c| u32::from_le_bytes(c.try_into().unwrap()))
        .collect::<Vec<_>>();

    match obv_res.compare_memory(&wasm_res, mem_cmp_range) {
        Ok(_) => {}
        Err(e) => {
            println!("obv_arr: {:?}", &obv_arr[1024 / 4..1024 / 4 + 20]);
            // println!("wasm_arr: {:?}", wasm_arr[0..20]);
            bail!("{}", e);
        }
    }

    Ok(FastTestResult {
        obv_per_wasm: obv_res.single_duration.as_secs_f64()
            / wasm_res.single_duration.as_secs_f64(),
        obv_duration: obv_res.single_duration,
        wasm_duration: wasm_res.single_duration,
    })
}

// ------------------------------------------------------------
// Ghostrider
// ------------------------------------------------------------
pub mod t_ghostrider {
    use super::*;

    fn run_test(target: &str) -> Result<()> {
        init_logger();
        let wasm_path = crypto_wasm_path("ghostrider", target);
        let res = test_naive_with_opt(&wasm_path, None, 1)?;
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
        let res = test_naive_with_opt(&wasm_path, None, 1)?;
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
        let res = test_naive_with_opt(&wasm_path, mem_cmp_range, 1)?;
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
// Chronos
// ------------------------------------------------------------
mod t_chronos {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = crypto_wasm_path("chronos", target);
        let res = test_naive_with_opt(&wasm_path, mem_cmp_range, 1)?;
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
        let res = test_naive_with_opt(&wasm_path, mem_cmp_range, 1)?;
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
// BOTAN
// ------------------------------------------------------------
mod t_botan {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = crypto_wasm_path("botan", target);
        let res = test_naive_with_opt(&wasm_path, mem_cmp_range, 1)?;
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
// Supercop
// ------------------------------------------------------------
mod t_supercop {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = crypto_wasm_path("supercop", target);
        let res = test_naive_with_opt(&wasm_path, mem_cmp_range, 1)?;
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
