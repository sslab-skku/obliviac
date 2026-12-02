use anyhow::Result;
use iced_x86::code_asm::{ptr, AsmRegister8, AsmRegisterXmm};

use crate::{
    compiler::*,
    register::regdefs::{zmm_reg, Reg512},
};

impl R512Primitives for Compiler {}

pub trait R512Primitives: CompilerTraits {
    fn r512_vextract_u64(&self, r512: Reg512, idx: VirtReg) -> Result<VirtReg> {
        todo!()
        // let val = self.ralloc()?;
        // self.asm(|a| {
        //     if idx < 4 {
        //         a.pextrq(val.q, r512.x, idx as u32)?;
        //     } else {
        //         unimplemented!();
        //         // a.mov(val.reg.q, xmm1.q)?;
        //     }
        //     Ok(())
        // })?;
        // Ok(val)
    }
    fn r512_extract_u64(&self, r512: Reg512, idx: u32) -> Result<VirtReg> {
        let val = self.ralloc()?;

        let extrq_from_xmm =
            |a: &mut CodeAssembler, val: &VirtReg, src: AsmRegisterXmm, idx: u32| {
                if idx == 0 {
                    a.vmovq(val.q, src)
                } else {
                    a.pextrq(val.q, src, idx)
                }
            };

        self.asm(|a| {
            if idx < 2 {
                extrq_from_xmm(a, &val, r512.x, idx)?;
            } else {
                let idx_u64x2 = idx / 2;
                let idx_u64 = idx % 2;
                a.vextracti64x2(xmm0, r512.z, idx_u64x2)?;

                extrq_from_xmm(a, &val, xmm0, idx_u64)?;
            }
            Ok(())
        })?;
        Ok(val)
    }

    fn r512_extract_u32(&self, r512: Reg512, idx: u32) -> Result<VirtReg> {
        let val = self.ralloc()?;
        let extrd_from_xmm =
            |a: &mut CodeAssembler, val: &VirtReg, src: AsmRegisterXmm, idx: u32| {
                if idx == 0 {
                    a.vmovd(val.d, src)
                } else {
                    a.pextrd(val.d, src, idx)
                }
            };
        self.asm(|a| {
            if idx < 4 {
                extrd_from_xmm(a, &val, r512.x, idx)?;
            } else {
                let idx_u32x4 = idx / 4;
                let idx_u32 = idx % 4;
                a.vextracti32x4(xmm0, r512.z, idx_u32x4)?;
                extrd_from_xmm(a, &val, xmm0, idx_u32)?;
            }
            Ok(())
        })?;
        Ok(val)
    }

    fn r512_insert_u64(&self, r512: Reg512, idx: u32, src: VirtReg) -> Result<VirtReg> {
        todo!();
        let val = self.ralloc()?;

        let extrq_from_xmm =
            |a: &mut CodeAssembler, val: &VirtReg, src: AsmRegisterXmm, idx: u32| {
                if idx == 0 {
                    a.vmovq(val.q, src)
                } else {
                    a.pextrq(val.q, src, idx)
                }
            };

        self.asm(|a| {
            if idx < 2 {
                extrq_from_xmm(a, &val, r512.x, idx)?;
            } else {
                let idx_u64x2 = idx / 2;
                let idx_u64 = idx % 2;
                // a.vinserti64x2(xmm0, r512.z, idx_u64x2, src.q)?;

                extrq_from_xmm(a, &val, xmm0, idx_u64)?;
            }
            Ok(())
        })?;
        Ok(val)
    }

    fn r512_insert_u32(&self, r512: Reg512, idx: u8, val: &VirtReg) -> Result<()> {
        let idx = idx as u32;
        let pinsrd_into_xmm =
            |a: &mut CodeAssembler, val: &VirtReg, dst: AsmRegisterXmm, idx: u32| {
                if idx == 0 {
                    a.vmovd(val.d, dst)
                } else {
                    a.pinsrd(dst, val.d, idx)
                }
            };

        let r_msk = self.ralloc()?;
        self.asm(|a| {
            if idx < 4 {
                pinsrd_into_xmm(a, &val, r512.x, idx)?;
            } else {
                a.xor(r_msk.d, r_msk.d)?;
                a.bts(r_msk.q, idx)?;
                a.kmovq(k1, r_msk.q)?;
                a.vpbroadcastd(r512.z.k1(), val.d)?;
            }
            Ok(())
        })?;
        Ok(())
    }

    fn r512_broadcast_d(&self, r512: Reg512, val: &VirtReg) -> Result<()> {
        self.asm(|a| {
            a.vpbroadcastd(r512.z, val.d)?;
            Ok(())
        })?;
        Ok(())
    }

    fn dump_zmm<T>(&self, na_ptr: *const T, zmm_idx: u32) -> Result<()> {
        self.asm(|a| unsafe {
            a.mov(rax, na_ptr as u64)?;
            a.vmovdqu64(ptr(rax), zmm_reg(zmm_idx as u8))?;
            Ok(())
        })?;

        Ok(())
    }
}
