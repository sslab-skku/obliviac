#[cfg(test)]
use anyhow::{bail, Result};
use eval_common::init_logger;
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
const MBEDTLS_BASE: &str = "./bench_target/real_world/mbedtls";
const MBEDTLS_BUILD_DIR: &str = "";
const MBEDTLS_SUFFIX: &str = "main.lowered.wasm";
mod t_mbedtls {
    use super::*;

    fn run_test(target: &str, mem_cmp_range: Option<Range<usize>>) -> Result<()> {
        init_logger();
        let base_path = MBEDTLS_BASE;
        let suffix = "main.lowered.wasm";
        let res = test_emu(
            &format!("{}/{}/{}", base_path, target, suffix),
            mem_cmp_range,
            1,
        )?;
        println!("res: {:?}", res);
        Ok(())
    }

    fn run_test_expected(
        target: &str,
        mem_cmp_range: Option<Range<usize>>,
        expected: &[u32],
    ) -> Result<()> {
        init_logger();
        let base_path = MBEDTLS_BASE;
        let suffix = "main.lowered.wasm";
        let res = test_emu_with_expected(
            &format!("{}/{}/{}", base_path, target, suffix),
            mem_cmp_range,
            1,
            expected,
        )?;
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
        run_test("eval_md5.out", Some(128..(128 + 16)))?;
        Ok(())
    }

    #[test]
    fn t_ecdh() -> Result<()> {
        run_test("eval_ecdh.out", None)?;
        Ok(())
    }

    #[test]
    fn t_rsa() -> Result<()> {
        run_test("eval_rsa.out", None)?;
        Ok(())
    }

    #[test]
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
        let base_path = "./bench_target/real_world/libsodium";
        let suffix = "main.lowered.wasm";
        let res = test_emu(
            &format!("{}/{}/{}", base_path, target, suffix),
            mem_cmp_range,
            1,
        )?;
        println!("res: {:?}", res);
        Ok(())
    }

    fn run_test_expected(
        target: &str,
        mem_cmp_range: Option<Range<usize>>,
        expected: &[u32],
    ) -> Result<()> {
        init_logger();
        let base_path = "./bench_target/real_world/libsodium";
        let suffix = "main.lowered.wasm";
        let res = test_emu_with_expected(
            &format!("{}/{}/{}", base_path, target, suffix),
            mem_cmp_range,
            1,
            expected,
        )?;
        println!("res: {:?}", res);
        Ok(())
    }

    #[test]
    fn t_aead_chacha20poly1305() -> Result<()> {
        run_test("aead_chacha20poly1305.out", None)?;
        Ok(())
    }

    #[test]
    fn t_base64() -> Result<()> {
        run_test("base64.out", None)?;
        Ok(())
    }

    #[test]
    fn t_chacha20() -> Result<()> {
        let expected: Vec<u32> = vec![
            0x76, 0xb8, 0xe0, 0xad, 0xa0, 0xf1, 0x3d, 0x90, 0x40, 0x5d, 0x6a, 0xe5, 0x53, 0x86,
            0xbd, 0x28, 0xbd, 0xd2, 0x19, 0xb8, 0xa0, 0x8d, 0xed, 0x1a, 0xa8, 0x36, 0xef, 0xcc,
            0x8b, 0x77, 0x0d, 0xc7, 0xda, 0x41, 0x59, 0x7c, 0x51, 0x57, 0x48, 0x8d, 0x77, 0x24,
            0xe0, 0x3f, 0xb8, 0xd8, 0x4a, 0x37, 0x6a, 0x43, 0xb8, 0xf4, 0x15, 0x18, 0xa1, 0x1c,
            0xc3, 0x87, 0xb6, 0x69, 0xb2, 0xee, 0x65, 0x86, 0x9f, 0x07, 0xe7, 0xbe, 0x55, 0x51,
            0x38, 0x7a, 0x98, 0xba, 0x97, 0x7c, 0x73, 0x2d, 0x08, 0x0d, 0xcb, 0x0f, 0x29, 0xa0,
            0x48, 0xe3, 0x65, 0x69, 0x12, 0xc6, 0x53, 0x3e, 0x32, 0xee, 0x7a, 0xed, 0x29, 0xb7,
            0x21, 0x76, 0x9c, 0xe6, 0x4e, 0x43, 0xd5, 0x71, 0x33, 0xb0, 0x74, 0xd8, 0x39, 0xd5,
            0x31, 0xed, 0x1f, 0x28, 0x51, 0x0a, 0xfb, 0x45, 0xac, 0xe1, 0x0a, 0x1f, 0x4b, 0x79,
            0x4d, 0x6f, 0x2d, 0x09, 0xa0, 0xe6, 0x63, 0x26, 0x6c, 0xe1, 0xae, 0x7e, 0xd1, 0x08,
            0x19, 0x68, 0xa0, 0x75, 0x8e, 0x71, 0x8e, 0x99, 0x7b, 0xd3, 0x62, 0xc6, 0xb0, 0xc3,
            0x46, 0x34, 0xa9, 0xa0, 0xb3, 0x5d,
        ];
        run_test_expected("chacha20.out", None, &expected)?;
        Ok(())
    }

    #[test]
    fn t_hmacsha256() -> Result<()> {
        run_test("hmacsha256.out", None)?;
        Ok(())
    }

    #[test]
    fn t_hsalsa20() -> Result<()> {
        run_test("hsalsa20.out", None)?;
        Ok(())
    }

    #[test]
    fn t_sha512() -> Result<()> {
        run_test("sha512.out", None)?;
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
}
