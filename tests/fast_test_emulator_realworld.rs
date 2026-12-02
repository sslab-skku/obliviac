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

fn find_subsequence(haystack: &[u8], needle: &[u8]) -> Option<usize> {
    if needle.is_empty() || haystack.len() < needle.len() {
        return None;
    }
    haystack.windows(needle.len()).position(|w| w == needle)
}

/// Run wasm via wasmtime and the OBV emulator, then compare their final memory.
fn test_emu(
    wasm_path: &str,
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

/// Same as `test_emu` but additionally locates `expected` (interpreted as a byte
/// sequence) inside both the wasm and emulator memory snapshots.
fn test_emu_with_expected(
    wasm_path: &str,
    mem_cmp_range: Option<Range<usize>>,
    measure_repeat: u32,
    expected: &[u32],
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

    let expected_bytes: Vec<u8> = expected.iter().map(|&v| v as u8).collect();
    let wasm_off = find_subsequence(wasm_mem, &expected_bytes);
    let emu_off = find_subsequence(&emu_memory, &expected_bytes);
    println!(
        "expected ({} bytes) wasm offset: {:?}, emu offset: {:?}",
        expected_bytes.len(),
        wasm_off,
        emu_off
    );

    match (wasm_off, emu_off) {
        (Some(w), Some(v)) => {
            info!("expected found in wasm @ 0x{:x}, emu @ 0x{:x}", w, v);
            if w != v {
                bail!(
                    "expected found at different offsets: wasm=0x{:x}, emu=0x{:x}",
                    w,
                    v
                );
            }
        }
        (w, v) => bail!(
            "expected not found in both memories: wasm={:?}, emu={:?}",
            w,
            v
        ),
    }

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
// Mbedtls
// ------------------------------------------------------------
mod t_mbedtls {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = realworld_wasm_path("mbedtls", target);
        let res = test_emu(&wasm_path, mem_cmp_range, 1)?;
        println!("res: {:?}", res);
        Ok(())
    }

    fn run_test_expected(
        target: &str,
        mem_cmp_range: Option<Range<usize>>,
        expected: &[u32],
    ) -> Result<()> {
        init_logger();
        let wasm_path = realworld_wasm_path("mbedtls", target);
        let res = test_emu_with_expected(&wasm_path, mem_cmp_range, 1, expected)?;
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
        run_test("eval_md5.out", None)?;
        Ok(())
    }

    // #[test]
    fn t_ecdh() -> Result<()> {
        run_test("eval_ecdh.out", None)?;
        Ok(())
    }

    // #[test]
    fn t_rsa() -> Result<()> {
        run_test("eval_rsa.out", None)?;
        Ok(())
    }

    // #[test]
    fn t_rsa_pub_priv() -> Result<()> {
        run_test("eval_rsa_pub_priv.out", None)?;
        Ok(())
    }

    // Example expected-test scaffold; fill `expected` in when a known-answer is
    // available for an mbedtls target.
    #[allow(dead_code)]
    fn _example_expected() -> Result<()> {
        let expected: Vec<u32> = vec![];
        run_test_expected("eval_aes.out", None, &expected)?;
        Ok(())
    }
}

// ------------------------------------------------------------
// Libsodium
// ------------------------------------------------------------
mod t_libsodium {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let wasm_path = realworld_wasm_path("libsodium", target);
        let res = test_emu(&wasm_path, mem_cmp_range, 1)?;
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
        let res = test_emu_with_expected(&wasm_path, mem_cmp_range, 1, expected)?;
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
    fn t_box() -> Result<()> {
        run_test_expected("box.out", None, libsodium_expected::BOX_MESSAGE)?;
        Ok(())
    }

    // #[test]
    fn t_scalarmult() -> Result<()> {
        run_test_expected("scalarmult.out", None, libsodium_expected::SCALARMULT_BOBPK)?;
        Ok(())
    }
}
