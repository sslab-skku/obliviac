use anyhow::Result;
use log::info;
use obv::omachine::emulator::Emulator;
use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::{cell::RefCell, ops::Range, rc::Rc, time::Duration};
use wasm_to_obv::transpiler::WasmToObvTranspiler;

use obv::oarch::{codec::Program, opcode::OpCode};

mod eval_common;
use eval_common::*;

const execution_variant: &str = "main.emmalloc.O3";

// appliedCryp ////////////////////////

#[test]
fn t_mbedtls_base64() -> Result<()> {
    for j in 0..10 {
        for i in 0..4 {
            basic_test(
                &format!(
                    "./apps/mbedtls/eval-fixed/build/eval_base64.out/main.emmalloc.O{}",
                    i
                ),
                0,
                4096,
                true,
            )?;
        }
    }
    Ok(())
}

#[test]
fn t_mbedtls_aes() -> Result<()> {
    for i in 0..4 {
        basic_test(
            &format!(
                "./apps/mbedtls/eval-fixed/build/eval_aes.out/main.emmalloc.O{}",
                i
            ),
            0,
            0,
            false,
        )?;
    }
    Ok(())
}

#[test]
fn t_mbedtls_md5() -> Result<()> {
    for i in 0..4 {
        basic_test(
            &format!(
                "./apps/mbedtls/eval-fixed/build/eval_md5.out/main.emmalloc.O{}",
                i
            ),
            0,
            0,
            false,
        )?;
    }
    Ok(())
}

#[test]
fn t_mbedtls_chacha20() -> Result<()> {
    for i in 0..4 {
        basic_test(
            &format!(
                "./apps/mbedtls/eval-fixed/build/eval_chacha20.out/main.emmalloc.O{}",
                i
            ),
            0,
            0,
            false,
        )?;
    }
    Ok(())
}

#[test]
fn t_mbedtls_ecdh() -> Result<()> {
    for i in 0..4 {
        basic_test(
            &format!(
                "./apps/mbedtls/eval-fixed/build/eval_ecdh.out/main.emmalloc.O{}",
                i
            ),
            0,
            0,
            false,
        )?;
    }
    Ok(())
}

#[test]
fn t_mbedtls_rsa() -> Result<()> {
    for i in 0..4 {
        basic_test(
            &format!(
                "./apps/mbedtls/eval-fixed/build/eval_rsa.out/main.emmalloc.O{}",
                i
            ),
            0,
            0,
            false,
        )?;
    }
    Ok(())
}
// Not working
#[test]
fn t_mbedtls_rsa_pub_priv() -> Result<()> {
    basic_test(
        &format!(
            "./apps/mbedtls/eval-fixed/build/eval_rsa_pub_priv.out/{}",
            execution_variant
        ),
        0,
        0,
        false,
    )?;
    Ok(())
}
