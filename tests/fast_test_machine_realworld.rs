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
mod libsodium_expected;

#[derive(Debug)]
pub struct FastTestResult {
    pub obv_per_wasm: f64,
    pub obv_duration: Duration,
    pub wasm_duration: Duration,
}

fn realworld_wasm_path(group: &str, target: &str) -> String {
    get_bench_target_dir()
        .join("real_world")
        .join(group)
        .join(target)
        .join("main.lowered.wasm")
        .to_string_lossy()
        .into_owned()
}

/// Common function
fn test_naive_with_opt(
    wasm_path: &str,
    mem_cmp_range: Option<Range<usize>>,
    measure_repeat: u32,
) -> Result<FastTestResult> {
    let e = Evaluator::from_wasm_path(wasm_path)?;
    let invoke = ("entry".into(), vec![1]);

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

fn test_naive_without_oram(
    wasm_path: &str,
    mem_cmp_range: Option<Range<usize>>,
    measure_repeat: u32,
) -> Result<FastTestResult> {
    let e = Evaluator::from_wasm_path(wasm_path)?;
    let invoke = ("entry".into(), vec![1]);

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
// Mbedtls
// ------------------------------------------------------------
mod t_mbedtls {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = realworld_wasm_path("mbedtls", target);
        let res = test_naive_with_opt(&wasm_path, mem_cmp_range, 1)?;
        println!("res: {:?}", res);
        Ok(())
    }

    fn run_test_without_oram(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = realworld_wasm_path("mbedtls", target);
        let res = test_naive_with_opt(&wasm_path, mem_cmp_range, 1)?;
        println!("res: {:?}", res);
        Ok(())
    }

    #[test]
    fn t_aes() -> Result<()> {
        run_test("eval_aes.out", None)?;
        Ok(())
    }

    #[test]
    fn t_base64() -> Result<()> {
        run_test("eval_base64.out", None)?;
        Ok(())
    }

    #[test]
    fn t_chacha20() -> Result<()> {
        run_test("eval_chacha20.out", None)?;
        Ok(())
    }

    #[test]
    fn t_md5() -> Result<()> {
        // run_test("eval_md5.out", Some(128..(128 + 16)))?;
        run_test("eval_md5.out", None)?;
        Ok(())
    }
}

fn find_subsequence(haystack: &[u8], needle: &[u8]) -> Option<usize> {
    if needle.is_empty() || haystack.len() < needle.len() {
        return None;
    }
    haystack.windows(needle.len()).position(|w| w == needle)
}

fn test_naive_with_opt_expected(
    wasm_path: &str,
    mem_cmp_range: Option<Range<usize>>,
    measure_repeat: u32,
    expected: &[u32],
) -> Result<FastTestResult> {
    let e = Evaluator::from_wasm_path(wasm_path)?;
    let invoke = ("entry".into(), vec![1]);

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

    // opt.opt_memsize([0; 3])?;
    opt.opt_memsize([30000, 1000, 1000])?;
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

    let expected_bytes: Vec<u8> = expected.iter().map(|&v| v as u8).collect();
    let wasm_mem = wasm_res.get_memory();
    let obv_mem = obv_res.get_memory();
    let wasm_off = find_subsequence(wasm_mem, &expected_bytes);
    let obv_off = find_subsequence(obv_mem, &expected_bytes);
    println!(
        "expected ({} bytes) wasm offset: {:?}, obv offset: {:?}",
        expected_bytes.len(),
        wasm_off,
        obv_off
    );

    match (wasm_off, obv_off) {
        (Some(w), Some(v)) => {
            info!("expected found in wasm @ 0x{:x}, obv @ 0x{:x}", w, v);
            if w != v {
                bail!(
                    "expected found at different offsets: wasm=0x{:x}, obv=0x{:x}",
                    w,
                    v
                );
            }
        }
        (w, v) => bail!(
            "expected not found in both memories: wasm={:?}, obv={:?}",
            w,
            v
        ),
    }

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
// Libsodium
// ------------------------------------------------------------
mod t_libsodium {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = realworld_wasm_path("libsodium", target);
        let res = test_naive_with_opt(&wasm_path, mem_cmp_range, 1)?;
        println!("res: {:?}", res);
        Ok(())
    }

    fn run_test_expected(
        target: &str,
        mem_cmp_range: Option<Range<usize>>,
        expected: &[u32],
    ) -> Result<()> {
        init_logger();
        let wasm_path = realworld_wasm_path("libsodium", target);
        let res = test_naive_with_opt_expected(&wasm_path, mem_cmp_range, 1, expected)?;
        println!("res: {:?}", res);
        Ok(())
    }

    #[test]
    fn t_aead_chacha20poly1305() -> Result<()> {
        run_test_expected(
            "aead_chacha20poly1305.out",
            None,
            libsodium_expected::AEAD_CHACHA20POLY1305_CIPHERTEXT,
        )?;
        Ok(())
    }

    #[test]
    fn t_base64() -> Result<()> {
        run_test_expected("base64.out", None, libsodium_expected::BASE64_OUTPUT)?;
        Ok(())
    }

    #[test]
    fn t_chacha20() -> Result<()> {
        run_test_expected("chacha20.out", None, libsodium_expected::CHACHA20_OUTPUT)?;
        Ok(())
    }

    #[test]
    fn t_hmacsha256() -> Result<()> {
        run_test_expected("hmacsha256.out", None, libsodium_expected::HMACSHA256)?;
        Ok(())
    }

    #[test]
    fn t_hsalsa20() -> Result<()> {
        run_test_expected("hsalsa20.out", None, libsodium_expected::HSALSA20_SECONDKEY)?;
        Ok(())
    }

    #[test]
    fn t_sha512() -> Result<()> {
        run_test_expected("sha512.out", None, libsodium_expected::SHA512)?;
        Ok(())
    }

    #[test]
    fn t_siphashx24() -> Result<()> {
        run_test("siphashx24.out", None)?;
        Ok(())
    }

    #[test]
    fn t_xchacha20() -> Result<()> {
        run_test("xchacha20.out", None)?;
        Ok(())
    }

    #[test]
    fn t_blake2d() -> Result<()> {
        run_test("generichash.out", None)?;
        Ok(())
    }

    #[test]
    fn t_bin2hex() -> Result<()> {
        run_test_expected("bin2hex.out", None, libsodium_expected::BIN2HEX_OUTPUT)?;
        Ok(())
    }

    #[test]
    fn t_kdf() -> Result<()> {
        run_test("kdf.out", None)?;
        Ok(())
    }

    #[test]
    fn t_onetimeauth() -> Result<()> {
        run_test_expected("onetimeauth.out", None, libsodium_expected::ONETIMEAUTH_TAG)?;
        Ok(())
    }

    // SLOW TESTS (uncomment when needed)

    // #[test]
    fn t_kx() -> Result<()> {
        run_test_expected("kx.out", None, libsodium_expected::KX_CLIENT_PK)?;
        Ok(())
    }

    // #[test]
    fn t_scalarmult() -> Result<()> {
        run_test_expected("scalarmult.out", None, libsodium_expected::SCALARMULT_BOBPK)?;
        Ok(())
    }

    // #[test]
    fn t_box() -> Result<()> {
        run_test_expected("box.out", None, libsodium_expected::BOX_MESSAGE)?;
        Ok(())
    }
}
