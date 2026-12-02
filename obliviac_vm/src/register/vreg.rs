use crate::{
    compiler::{CompilerTraits, VirtReg},
    register::regdefs::*,
};
use anyhow::Result;

const POOL_GPR_REGS: &[Register] = &[
    Register::RDI,
    Register::RSI,
    Register::R8,
    Register::R9,
    Register::R10,
    Register::R11,
    Register::R12,
    Register::R13,
    Register::R14,
    Register::R15,
];

pub struct VRegPool {
    regs: &'static [Register],
}

impl VRegPool {
    pub fn new() -> Self {
        Self {
            regs: POOL_GPR_REGS,
        }
    }
}
