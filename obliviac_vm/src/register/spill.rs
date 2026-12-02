use anyhow::{bail, Result};
use iced_x86::code_asm::*;

use super::regdefs::{Reg512, Reg64};

pub const GPR_SPILL_ZMM: u8 = 7;
pub const GPR_SPILL_SCRATCH_ZMM: u8 = 0;
pub const GPR_SPILL_SLOTS: u8 = 8;

pub fn spill_out(a: &mut CodeAssembler, slot: u8, src: &Reg64) -> Result<()> {
    if slot >= GPR_SPILL_SLOTS {
        bail!(
            "invalid GPR spill slot {}; expected 0..{}",
            slot,
            GPR_SPILL_SLOTS - 1
        );
    }

    let spill = Reg512::zmm(GPR_SPILL_ZMM);

    a.kxnorq(k1, k1, k1)?;
    a.kshiftlq(k1, k1, 63u32)?;
    a.kshiftrq(k1, k1, 63u32 - slot as u32)?;
    a.vpbroadcastq(spill.z.k1(), src.q)?;
    Ok(())
}

pub fn spill_in(a: &mut CodeAssembler, dst: &Reg64, slot: u8) -> Result<()> {
    if slot >= GPR_SPILL_SLOTS {
        bail!(
            "invalid GPR spill slot {}; expected 0..{}",
            slot,
            GPR_SPILL_SLOTS - 1
        );
    }

    let spill = Reg512::zmm(GPR_SPILL_ZMM);
    let scratch = Reg512::zmm(GPR_SPILL_SCRATCH_ZMM);
    if scratch.idx == spill.idx {
        bail!("GPR spill scratch zmm must be distinct from spill zmm");
    }

    a.kxnorq(k1, k1, k1)?;
    a.kshiftlq(k1, k1, 63u32)?;
    a.kshiftrq(k1, k1, 63u32 - slot as u32)?;
    a.vpcompressq(scratch.z.k1(), spill.z)?;
    a.vmovq(dst.q, scratch.x)?;
    Ok(())
}

pub trait GprSpillCodeAssemblerExt {
    fn spill_out(&mut self, slot: u8, src: &Reg64) -> Result<()>;
    fn spill_in(&mut self, dst: &Reg64, slot: u8) -> Result<()>;
}

impl GprSpillCodeAssemblerExt for CodeAssembler {
    fn spill_out(&mut self, slot: u8, src: &Reg64) -> Result<()> {
        spill_out(self, slot, src)
    }

    fn spill_in(&mut self, dst: &Reg64, slot: u8) -> Result<()> {
        spill_in(self, dst, slot)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::register::regdefs::Reg64;
    use iced_x86::Register;

    #[test]
    fn assemble_spill_out_and_in_for_each_slot() -> Result<()> {
        for slot in 0..GPR_SPILL_SLOTS {
            let mut a = CodeAssembler::new(64)?;
            let src = Reg64::new(Register::R8)?;
            let dst = Reg64::new(Register::R9)?;

            a.spill_out(slot, &src)?;
            a.spill_in(&dst, slot)?;

            let code = a.assemble(0)?;
            assert!(!code.is_empty());
        }
        Ok(())
    }

    #[test]
    fn rejects_invalid_slots() -> Result<()> {
        let mut a = CodeAssembler::new(64)?;
        let reg = Reg64::new(Register::R8)?;

        assert!(spill_out(&mut a, GPR_SPILL_SLOTS, &reg).is_err());
        assert!(spill_in(&mut a, &reg, GPR_SPILL_SLOTS).is_err());
        Ok(())
    }
}
