#![allow(soft_unstable)]
use std::hint::black_box;
use std::time::{Duration, Instant};

use super::machine_compiler::*;
use crate::oarch::codec::Program;
use crate::oarch::*;
use crate::omachine::emulator::Emulator;
use crate::omachine::machine::instance::MachineInstance;
use crate::omachine::machine::machine_core::*;
use crate::{compiler::*, simple_programs::GenProg};
use anyhow::{Context, Result};
use derive_builder::Builder;
use log::info;
use num_traits::FromPrimitive;

#[derive(Default, Builder, Debug)]
#[builder(setter(into), default)]
pub struct TestInput {
    prg: Option<Program>,
    #[builder(default = ("@entry".to_string(), vec![]))]
    invoke: (String, Vec<u32>),
    machine_config: MachineConfig,
    #[builder(default = MachineCompiler::default_test(1000000))]
    machine_compiler: MachineCompiler,
    expected_stack: Option<Vec<u32>>,
    expected_ip: Option<u32>,
    expected_bp: Option<u32>,
    expected_sp: Option<u32>,
    expected_fp: Option<u32>,
    expected_top_value: Option<u32>,
    expected_locals: Option<Vec<u32>>,
    #[builder(default = Some(Duration::from_secs(3)))]
    expected_run_time: Option<Duration>,
}

impl TestInput {
    pub fn run_test_without_oram(&self) -> Result<Box<Machine>> {
        // Run test without linear ORAM
        self.run_test(false)
    }

    pub fn run_test(&self, use_oram: bool) -> Result<Box<Machine>> {
        let prg = self.prg.as_ref().context("prg is required")?;

        // Run Emulator first
        info!("Run Emulator ... {:?}", self.invoke);
        let mut emu = Emulator::new(prg);
        let _ret = emu.call(&self.invoke.0, &self.invoke.1)?;

        let emu_stack = emu.stack_all();
        let emu_data = emu.data;

        let mc = MachineCompiler {
            ..self.machine_compiler.clone()
        };

        let mut mi = MachineInstance::new(mc.clone(), self.machine_config, prg)?;

        let _m_ret_1 = mi.test_call(&self.invoke.0, &self.invoke.1)?;

        // let m_ret_2 = mi.test_call("@entry", &[1, 2, 3])?;

        let m = mi.into_machine();

        if mc.limit_cycle > 0 && (m.n_cycle > mc.limit_cycle) {
            let cur_ip = m.m_ip;
            let pad = 10;
            eprintln!("cycle limit reached at ip={}", cur_ip);
            for (i, opcode) in prg
                .code_bytes()
                .iter()
                .enumerate()
                .skip(cur_ip.saturating_sub(pad) as usize)
                .take(2 * pad as usize)
            {
                let off = i as i32 - cur_ip as i32;
                let marker = if i == cur_ip as usize { "->" } else { "  " };
                match OpCode::from_u8(*opcode) {
                    Some(op) => eprintln!("{marker} code[ip{off:+}] = {} ({:?})", opcode, op),
                    None => eprintln!("{marker} code[ip{off:+}] = {} ({:?})", opcode, opcode),
                }
            }

            eprintln!("n_cycle: {}", m.n_cycle);
            eprintln!("limit_cycle: {}", mc.limit_cycle);
            eprintln!("code_syms :{:#?}", prg.code_syms);
            eprintln!("ip: {}", m.m_ip);
            eprintln!("sp: {}", m.m_sp);
            eprintln!("bp: {}", m.m_bp);
            eprintln!("fp: {}", m.m_fp);

            bail!("cycle limit reached");
        }

        if let Some(expected_bp) = self.expected_bp {
            assert_eq!(
                m.m_bp, expected_bp,
                "bp is not equal result={:?} expected={:?}",
                m.m_bp, expected_bp
            );
        }
        if let Some(expected_fp) = self.expected_fp {
            assert_eq!(
                m.m_fp, expected_fp,
                "fp is not equal result={:?} expected={:?}",
                m.m_fp, expected_fp
            );
        }
        if let Some(expected_sp) = self.expected_sp {
            assert_eq!(
                m.m_sp, expected_sp,
                "sp is not equal result={:?} expected={:?}",
                m.m_sp, expected_sp
            );
        }
        if let Some(expected_ip) = self.expected_ip {
            assert_eq!(
                m.m_ip, expected_ip,
                "ip is not equal result={:?} expected={:?}",
                m.m_ip, expected_ip
            );
        }

        let stack = m.stack.m_na.as_slice_u32();
        if let Some(expected_top_value) = self.expected_top_value {
            // println!("sp: {}", m.m_sp);
            if m.m_sp > 0 {
                assert_eq!(
                    stack[m.m_sp as usize - 1],
                    expected_top_value,
                    "top value is not equal"
                );
            } else {
                panic!("sp is 0, but expected_top_value is not None");
            }
        }

        if let Some(expected_locals) = &self.expected_locals {
            println!("bp: {}", m.m_bp);
            let beg = m.m_bp as usize;
            let end = m.m_bp as usize + expected_locals.len();
            assert_eq!(stack[beg..end], *expected_locals, "locals are not equal");
        }

        Ok(m)
    }
}
