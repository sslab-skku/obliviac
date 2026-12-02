pub mod arithmetic;
pub mod control;
pub mod data;
pub mod ounit;
pub mod stack;
pub mod strategy;

mod tests;

use super::machine_core::*;
use crate::compiler::*;
use crate::oarch::OpCode;
use crate::storage::mmu::*;
use anyhow::Result;

use arithmetic::*;
use control::*;
use data::*;
pub use ounit::*;
use stack::*;
pub use strategy::*;

impl UnitsCompilerExt for Compiler {}
pub trait UnitsCompilerExt:
    CompilerTraits + MMUCompilerExt + MachineCompilerExt + BasicPrimitives
{
    fn o_cmp_op(&self, oflag: &Reg64, op: &Reg64, op_code: OpCode) -> Result<()> {
        c_asm!(self, a, {
            a.mov(al, op.b)?;
            a.cmp(al, op_code as u32)?;
            a.sete(al)?;
            a.and(oflag.b, al)?;
        });
        Ok(())
    }

    fn o_cmp_op_grp(&self, oflag: &Reg64, op: &Reg64, (mask, grp): (u8, u8)) -> Result<()> {
        c_asm!(self, a, {
            a.mov(al, op.b)?;
            a.and(al, mask as u32)?;
            a.cmp(al, grp as u32)?;
            a.sete(al)?;
            a.and(oflag.b, al)?;
        });
        Ok(())
    }
    fn o_fetch_op(&self, m: &Machine, op_code: OpCode) -> Result<(VirtReg, VirtReg)> {
        let oflag = self.ralloc_u32(1)?;
        let op = self.ralloc()?;

        self.m_fetch_op(m, &oflag, &op, &m.r_ip)?;

        self.o_cmp_op(&oflag, &op, op_code)?;
        Ok((oflag, op))
    }

    fn o_fetch_op_grp(&self, m: &Machine, (mask, grp): (u8, u8)) -> Result<(VirtReg, VirtReg)> {
        let oflag = self.ralloc_u32(1)?;
        let op = self.ralloc()?;
        self.m_fetch_op(m, &oflag, &op, &m.r_ip)?;
        self.o_cmp_op_grp(&oflag, &op, (mask, grp))?;
        Ok((oflag, op))
    }

    fn o_fetch_op_imm8(&self, m: &Machine, op_code: OpCode) -> Result<(VirtReg, VirtReg)> {
        let oflag = self.ralloc_u32(1)?;
        let op_imm8 = self.ralloc()?;
        self.m_fetch_op_imm8(m, &oflag, &op_imm8, &m.r_ip)?;
        self.o_cmp_op(&oflag, &op_imm8, op_code)?;
        Ok((oflag, op_imm8))
    }

    fn o_pop2(&self, m: &Machine, oflag: &Reg64) -> Result<(VirtReg, VirtReg, VirtReg)> {
        let t_sp = self.ralloc_dup(&m.r_sp)?;
        self.dec_d(t_sp.d)?;
        let s1 = self.m_read_stack(m, oflag, &t_sp)?;
        self.dec_d(t_sp.d)?;
        let s2 = self.m_read_stack(m, oflag, &t_sp)?;
        Ok((t_sp, s1, s2))
    }
    fn o_pop1(&self, m: &Machine, oflag: &Reg64) -> Result<(VirtReg, VirtReg)> {
        let t_sp = self.ralloc_dup(&m.r_sp)?;
        self.dec_d(t_sp.d)?;
        let s1 = self.m_read_stack(m, oflag, &t_sp)?;
        Ok((t_sp, s1))
    }
}
