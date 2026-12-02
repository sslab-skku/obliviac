use crate::compiler::*;
use crate::register::regdefs::*;
use anyhow::Result;
use iced_x86::code_asm::AsmRegister8;

macro_rules! impl_o_binary_d {
    ($name:ident, $op:ident) => {
        fn $name(&self, o: AsmRegister8, dst: &Reg64, src: &Reg64) -> Result<()> {
            let t = self.ralloc()?;
            self.asm(|a| {
                a.mov(t.d, dst.d)?;
                a.$op(t.d, src.d)?;
                a.test(o, o)?;
                a.cmovnz(dst.d, t.d)
            })?;
            Ok(())
        }
    };
}

impl ObliviousPrimitives for Compiler {}
pub trait ObliviousPrimitives: CompilerTraits {
    /// #2 insts
    fn o_mov_d(&self, o: AsmRegister8, dst: &VirtReg, src: &VirtReg) -> Result<()> {
        self.asm(|a| {
            a.test(o, o)?;
            a.cmovnz(dst.d, src.d)
        })?;
        Ok(())
    }

    impl_o_binary_d!(o_add_d, add);
    impl_o_binary_d!(o_sub_d, sub);
    impl_o_binary_d!(o_and_d, and);
    impl_o_binary_d!(o_or_d, or);
    impl_o_binary_d!(o_xor_d, xor);

    fn o_select_d(
        &self,
        o: AsmRegister8,
        dst: &VirtReg,
        src1: &VirtReg,
        src2: &VirtReg,
    ) -> Result<()> {
        self.asm(|a| {
            a.test(o, o)?;
            a.cmovnz(dst.d, src1.d)?;
            a.cmovz(dst.d, src2.d)
        })?;
        Ok(())
    }

    fn o_vshl_d(&self, o: AsmRegister8, dst: &VirtReg, n_bit: &VirtReg) -> Result<()> {
        self.asm(|a| {
            a.xor(ecx, ecx)?;
            a.test(o, o)?;
            a.cmovnz(ecx, n_bit.d)?;
            a.shl(dst.d, cl)
        })?;
        Ok(())
    }

    fn o_vshr_d(&self, o: AsmRegister8, dst: &VirtReg, n_bit: &VirtReg) -> Result<()> {
        self.asm(|a| {
            a.xor(ecx, ecx)?;
            a.test(o, o)?;
            a.cmovnz(ecx, n_bit.d)?;
            a.shr(dst.d, cl)
        })?;
        Ok(())
    }

    fn o_vsar_d(&self, o: AsmRegister8, dst: &VirtReg, n_bit: &VirtReg) -> Result<()> {
        self.asm(|a| {
            a.xor(ecx, ecx)?;
            a.test(o, o)?;
            a.cmovnz(ecx, n_bit.d)?;
            a.sar(dst.d, cl)
        })?;
        Ok(())
    }
}

// #[test]
fn test_nested_o() -> Result<()> {
    let c = Compiler::new_dbg();

    let r = c.ralloc()?;
    c.asm(|a| {
        a.mov(r.d, 0x32_u32)?;
        a.mov(eax, r.d)?;
        a.ret()
    })?;

    let em = c.create_exec_mem()?;
    let ret = em.obv_call0(0);
    println!("ret = {:x}", ret);

    assert_eq!(ret, 0x32);

    Ok(())
}
