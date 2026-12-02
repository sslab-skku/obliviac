use crate::compiler::*;
use crate::oarch::OpCode;
use crate::oarch::OpFlags::{
    OP_BINARY_ARITH_ADDSUBMUL, OP_BINARY_ARITH_DIVREM, OP_BINARY_ARITH__MASK, OP_BINARY_BITWISE,
    OP_BINARY__MASK, OP_COMPARE, OP_UNARY, OP__MASK,
};
use crate::omachine::machine::machine_core::*;
use crate::omachine::machine::units::UnitsCompilerExt;
use anyhow::Result;
use log::warn;

pub fn ounit_generic_compare(c: &Compiler, m: &Machine, op_code: OpCode) -> Result<()> {
    let (oflag, _) = c.o_fetch_op(m, op_code)?;

    {
        let (t_sp, s1, s2) = c.o_pop2(m, &oflag)?;

        let t_res = c.ralloc()?;
        c_asm!(c, a, {
            a.xor(t_res.d, t_res.d)?;
            a.cmp(s2.d, s1.d)?;

            match op_code {
                OpCode::EQ => a.sete(t_res.b)?,
                OpCode::GT_U => a.seta(t_res.b)?,
                OpCode::LT_U => a.setb(t_res.b)?,
                OpCode::GT_S => a.setg(t_res.b)?,
                OpCode::LT_S => a.setl(t_res.b)?,

                OpCode::NE => a.setne(t_res.b)?,
                OpCode::LE_U => a.setbe(t_res.b)?,
                OpCode::GE_U => a.setae(t_res.b)?,
                OpCode::LE_S => a.setle(t_res.b)?,
                OpCode::GE_S => a.setge(t_res.b)?,

                _ => panic!("op_code {:?} is not a comparison op", op_code),
            }
        });
        c.m_write_stack(m, &oflag, &t_sp, &t_res)?;
    }

    // Update State Obliviously
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
        a.sub(m.r_sp.d, oflag.d)?;
    });

    Ok(())
}

pub fn ounit_generic_bitwise(c: &Compiler, m: &Machine, op_code: OpCode) -> Result<()> {
    let (oflag, _op) = c.o_fetch_op(m, op_code)?;

    {
        let (t_sp, s1, s2) = c.o_pop2(m, &oflag)?;

        c_asm!(c, a, {
            match op_code {
                OpCode::AND => a.and(s2.d, s1.d)?,
                OpCode::OR => a.or(s2.d, s1.d)?,
                OpCode::XOR => a.xor(s2.d, s1.d)?,
                OpCode::NOT => a.not(s1.d)?,
                OpCode::SHL => a.shlx(s2.d, s2.d, s1.d)?,
                OpCode::SHR_U => a.shrx(s2.d, s2.d, s1.d)?,
                OpCode::SHR_S => a.sarx(s2.d, s2.d, s1.d)?,
                _ => unreachable!(),
            }
        });

        // push result
        c.m_write_stack(m, &oflag, &t_sp, &s2)?;
    }

    // Update State Obliviously
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
        a.sub(m.r_sp.d, oflag.d)?;
    });

    Ok(())
}

pub fn ounit_mux_compare(c: &Compiler, m: &Machine) -> Result<()> {
    use OpCode::*;
    let (oflag, op) = c.o_fetch_op_grp(m, (OP_COMPARE, OP_COMPARE))?;

    {
        let (t_sp, s1, s2) = c.o_pop2(m, &oflag)?;
        let dst_xmm1 = xmm1;
        let dst_xmm2 = xmm2;

        c_asm!(c, a, {
            let t = c.ralloc_();
            a.xor(t.d, t.d)?;

            a.cmp(s2.d, s1.d)?;

            a.sete(t.b)?;
            a.pinsrd(dst_xmm1, t.d, EQ as u32)?;

            a.seta(t.b)?;
            a.pinsrd(dst_xmm1, t.d, GT_U as u32)?;

            a.setb(t.b)?;
            a.pinsrd(dst_xmm1, t.d, LT_U as u32)?;

            a.setg(t.b)?;
            a.pinsrd(dst_xmm1, t.d, GT_S as u32)?;

            a.setl(t.b)?;
            a.pinsrd(dst_xmm2, t.d, LT_S as u32)?;

            // Reduce
            a.mov(eax, op.d)?;
            a.and(eax, 0b111)?;
            a.vmovd(xmm0, eax)?;
            a.vpermi2d(xmm0, dst_xmm1, dst_xmm2)?;
            a.vmovd(s2.d, xmm0)?;

            // Flip
            a.xor(eax, eax)?;
            a.bt(op.d, 3)?; // Check flip bit
            a.setc(al)?;

            a.xor(s2.d, eax)?;
        });

        // push result
        c.m_write_stack(m, &oflag, &t_sp, &s2)?;
    }

    // Update State Obliviously
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
        a.sub(m.r_sp.d, oflag.d)?;
    });

    Ok(())
}

pub fn ounit_mux_unary(c: &Compiler, m: &Machine) -> Result<()> {
    use OpCode::*;
    let (oflag, op) = c.o_fetch_op_grp(m, (OP__MASK, OP_UNARY))?;

    {
        // let (t_sp, s1, s2) = c.o_pop2(m, &oflag)?;
        let (t_sp, s1) = c.o_pop1(m, &oflag)?;
        let dst_xmm1 = xmm1;
        let dst_xmm2 = xmm2;

        c_asm!(c, a, {
            let t = c.ralloc_();

            // a.and(t.d, s1.d)?;
            a.lzcnt(eax, s1.d)?;
            a.pinsrd(dst_xmm1, eax, CLZ as u32)?;

            a.tzcnt(eax, s1.d)?;
            a.pinsrd(dst_xmm1, eax, CTZ as u32)?;

            a.popcnt(eax, s1.d)?;
            a.pinsrd(dst_xmm1, eax, POPCNT as u32)?;

            // Reduce
            // TODO; optimize this
            a.mov(eax, op.d)?;
            a.and(eax, 0b11)?;
            a.vmovd(xmm0, eax)?;
            a.vpermi2d(xmm0, dst_xmm1, dst_xmm2)?;
            a.vmovd(s1.d, xmm0)?;
        });

        // push result
        c.m_write_stack(m, &oflag, &t_sp, &s1)?;
    }

    // Update State Obliviously
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
        // a.sub(m.r_sp.d, oflag.d)?;
    });

    Ok(())
}

pub fn ounit_mux_bitwise(c: &Compiler, m: &Machine) -> Result<()> {
    use OpCode::*;
    let (oflag, op) = c.o_fetch_op_grp(m, (OP_BINARY__MASK, OP_BINARY_BITWISE))?;

    {
        let (t_sp, s1, s2) = c.o_pop2(m, &oflag)?;
        let dst_xmm1 = xmm1;
        let dst_xmm2 = xmm2;

        c_asm!(c, a, {
            let t = c.ralloc_();

            // Logical operations
            a.mov(t.d, s2.d)?;
            a.and(t.d, s1.d)?;
            a.pinsrd(dst_xmm1, t.d, AND as u32)?;

            a.mov(t.d, s2.d)?;
            a.or(t.d, s1.d)?;
            a.pinsrd(dst_xmm1, t.d, OR as u32)?;

            a.mov(t.d, s2.d)?;
            a.xor(t.d, s1.d)?;
            a.pinsrd(dst_xmm1, t.d, XOR as u32)?;

            // Shift operations
            // uses rcx (cl) 6-bit for variadic shift
            a.mov(ecx, s1.d)?;

            a.mov(t.d, s2.d)?;
            a.shl(t.d, cl)?;
            a.pinsrd(dst_xmm1, t.d, SHL as u32)?;

            a.mov(t.d, s2.d)?;
            a.shr(t.d, cl)?;
            a.pinsrd(dst_xmm2, t.d, SHR_U as u32)?;

            a.mov(t.d, s2.d)?;
            a.sar(t.d, cl)?;
            a.pinsrd(dst_xmm2, t.d, SHR_S as u32)?;

            a.mov(t.d, s2.d)?;
            a.rol(t.d, cl)?;
            a.pinsrd(dst_xmm2, t.d, ROTL as u32)?;

            a.mov(t.d, s2.d)?;
            a.ror(t.d, cl)?;
            a.pinsrd(dst_xmm2, t.d, ROTR as u32)?;

            // Reduce
            a.mov(eax, op.d)?;
            a.and(eax, 0b111)?;
            a.vmovd(xmm0, eax)?;
            a.vpermi2d(xmm0, dst_xmm1, dst_xmm2)?;
            a.vmovd(s2.d, xmm0)?;
        });

        // push result
        c.m_write_stack(m, &oflag, &t_sp, &s2)?;
    }

    // Update State Obliviously
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
        a.sub(m.r_sp.d, oflag.d)?;
    });

    Ok(())
}

/// Emit unsigned 32-bit constant-time division.
///
/// Fixed 32-step restoring division. Ref bearssl
/// Emits only register ops, no loop/conditional branches, and sanitizes a zero
fn ct_div(c: &Compiler, a: &mut CodeAssembler, dividend: &Reg64, divisor: &Reg64) -> AsmResult<()> {
    let scratch = c.ralloc_();
    debug_assert!(!matches!(
        scratch.reg.reg,
        Register::RAX | Register::RCX | Register::RDX
    ));

    a.mov(eax, dividend.d)?;
    a.mov(ecx, divisor.d)?;

    a.mov(scratch.d, 1_u32)?;
    a.test(ecx, ecx)?;
    a.cmovz(ecx, scratch.d)?;

    a.xor(edx, edx)?;
    for _ in 0..32 {
        a.shl(eax, 1)?;
        a.rcl(rdx, 1)?;

        a.mov(scratch.q, rdx)?;
        a.sub(scratch.q, rcx)?;
        a.cmovnc(rdx, scratch.q)?;

        a.cmc()?;
        a.adc(eax, 0_u32)?;
    }

    Ok(())
}

/// Emit signed 32-bit constant-time division.
///
/// This reduces signed division to the unsigned `ct_div` core.
fn ct_idiv(
    c: &Compiler,
    a: &mut CodeAssembler,
    dividend: &Reg64,
    divisor: &Reg64,
) -> AsmResult<()> {
    let r_ax = Reg64::ax();
    let r_cx = Reg64::cx();

    // eax = abs(dividend), dividend = dividend sign mask
    a.mov(eax, dividend.d)?;
    a.mov(edx, eax)?;
    a.sar(edx, 31)?;
    a.mov(dividend.d, edx)?;
    a.xor(eax, edx)?;
    a.sub(eax, edx)?;

    // ecx = abs(divisor), divisor = quotient sign mask
    a.mov(ecx, divisor.d)?;
    a.mov(edx, ecx)?;
    a.sar(edx, 31)?;
    a.mov(divisor.d, edx)?;
    a.xor(ecx, edx)?;
    a.sub(ecx, edx)?;
    a.xor(divisor.d, dividend.d)?;

    ct_div(c, a, &r_ax, &r_cx)?;

    // quotient sign = dividend_sign ^ divisor_sign
    a.xor(eax, divisor.d)?;
    a.sub(eax, divisor.d)?;

    // remainder sign = dividend_sign
    a.xor(edx, dividend.d)?;
    a.sub(edx, dividend.d)?;

    Ok(())
}

pub fn ounit_generic_arith(c: &Compiler, m: &Machine, op_code: OpCode) -> Result<()> {
    let (oflag, _op) = c.o_fetch_op(m, op_code)?;

    {
        let (t_sp, s1, s2) = c.o_pop2(m, &oflag)?;

        // add
        c_asm!(c, a, {
            match op_code {
                OpCode::ADD => a.add(s2.d, s1.d)?,
                OpCode::SUB => a.sub(s2.d, s1.d)?,
                OpCode::MUL => {
                    a.mov(eax, s1.d)?;
                    a.mul(s2.d)?;
                    a.mov(s2.d, eax)?;
                }
                OpCode::DIV => {
                    // Previous hardware lowering:
                    // a.mov(ecx, 1)?;
                    // a.test(s1.d, s1.d)?;
                    // a.cmovnz(ecx, s1.d)?;
                    // a.mov(eax, s2.d)?;
                    // a.xor(edx, edx)?;
                    // a.div(ecx)?;
                    // a.mov(s2.d, eax)?;
                    ct_div(c, a, &s2, &s1)?;
                    a.mov(s2.d, eax)?;
                }
                OpCode::REM => {
                    // Previous hardware lowering:
                    // a.mov(ecx, 1)?;
                    // a.test(s1.d, s1.d)?;
                    // a.cmovnz(ecx, s1.d)?;
                    // a.mov(eax, s2.d)?;
                    // a.xor(edx, edx)?;
                    // a.div(ecx)?;
                    // a.mov(s2.d, edx)?;
                    ct_div(c, a, &s2, &s1)?;
                    a.mov(s2.d, edx)?;
                }
                OpCode::DIV_S => {
                    // Previous hardware lowering:
                    // a.mov(ecx, 1)?;
                    // a.test(s1.d, s1.d)?;
                    // a.cmovnz(ecx, s1.d)?;
                    // a.mov(eax, s2.d)?;
                    // a.cdq()?;
                    // a.idiv(ecx)?;
                    // a.mov(s2.d, eax)?;
                    ct_idiv(c, a, &s2, &s1)?;
                    a.mov(s2.d, eax)?;
                }
                OpCode::REM_S => {
                    // Previous hardware lowering:
                    // a.mov(ecx, 1)?;
                    // a.test(s1.d, s1.d)?;
                    // a.cmovnz(ecx, s1.d)?;
                    // a.mov(eax, s2.d)?;
                    // a.cdq()?;
                    // a.idiv(ecx)?;
                    // a.mov(s2.d, edx)?;
                    ct_idiv(c, a, &s2, &s1)?;
                    a.mov(s2.d, edx)?;
                }
                _ => unreachable!(),
            }
        });

        // push result
        c.m_write_stack(m, &oflag, &t_sp, &s2)?;
    }

    // Update State Obliviously
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
        a.sub(m.r_sp.d, oflag.d)?;
    });

    Ok(())
}

pub fn ounit_mux_div_rem(c: &Compiler, m: &Machine) -> Result<()> {
    let (oflag, op) = c.o_fetch_op_grp(m, (OP_BINARY_ARITH__MASK, OP_BINARY_ARITH_DIVREM))?;

    {
        let (t_sp, s1, s2) = c.o_pop2(m, &oflag)?;
        // let dst_xmm1 = xmm1;
        // let dst_xmm2 = xmm2;

        c_asm!(c, a, {
            // Previous hardware lowering:
            // let t = c.ralloc_();
            //
            // a.mov(s1.d, s1.d)?; // zerorize upper 32-bit
            // a.mov(s2.d, s2.d)?; // zerorize upper 32-bit
            //
            // a.movsxd(rcx, s1.d)?; // rcx <- sign-extend s1
            //
            // a.mov(eax, s2.d)?; // eax <- s2
            // a.cdqe()?; // rax <- sign-extend eax
            // a.cqo()?; // rdx:rax <- sign-extend rax
            //
            // a.xor(t.d, t.d)?;
            // a.bt(op.d, 0)?; // signed?
            // a.cmovnc(rax, s2.q)?; // if not, use non-extended s2
            // a.cmovnc(rdx, t.q)?; // also, zerorize rdx
            // a.cmovnc(rcx, s1.q)?; // also use non-extended ecx
            //
            // // Sanitize rcx
            // a.mov(t.q, 1_u64)?;
            // a.test(rcx, rcx)?;
            // a.cmovz(rcx, t.q)?;
            //
            // a.idiv(rcx)?; // rdx:rax <- rax / rcx
            //
            // a.bt(op.d, 1)?; // is rem?
            // a.cmovc(eax, edx)?; // if is, copy rem to eax
            //
            // a.mov(s2.d, eax)?; // store result

            let unsigned_q = c.ralloc_();
            let unsigned_r = c.ralloc_();

            ct_div(c, a, &s2, &s1)?;
            a.mov(unsigned_q.d, eax)?;
            a.mov(unsigned_r.d, edx)?;

            ct_idiv(c, a, &s2, &s1)?;

            a.bt(op.d, 0)?; // signed?
            a.cmovnc(eax, unsigned_q.d)?;
            a.cmovnc(edx, unsigned_r.d)?;

            a.bt(op.d, 1)?; // is rem?
            a.cmovc(eax, edx)?;
            a.mov(s2.d, eax)?; // store result
        });

        // push result
        c.m_write_stack(m, &oflag, &t_sp, &s2)?;
    }

    // Update State Obliviously
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
        a.sub(m.r_sp.d, oflag.d)?;
    });

    Ok(())
}

pub fn ounit_mux_add_sub_mul(c: &Compiler, m: &Machine) -> Result<()> {
    use OpCode::*;
    let (oflag, op) = c.o_fetch_op_grp(m, (OP_BINARY_ARITH__MASK, OP_BINARY_ARITH_ADDSUBMUL))?;

    {
        let (t_sp, s1, s2) = c.o_pop2(m, &oflag)?;
        let dst_xmm1 = xmm1;
        let dst_xmm2 = xmm2;

        c_asm!(c, a, {
            a.mov(eax, s2.d)?;
            a.add(eax, s1.d)?;
            a.pinsrd(dst_xmm1, eax, ADD as u32)?;

            a.mov(eax, s2.d)?;
            a.sub(eax, s1.d)?;
            a.pinsrd(dst_xmm1, eax, SUB as u32)?;

            a.mov(eax, s1.d)?;
            a.mul(s2.d)?;
            a.pinsrd(dst_xmm1, eax, MUL as u32)?;

            // Reduce
            a.mov(eax, op.d)?;
            a.and(eax, 0b11)?;
            a.vmovd(xmm0, eax)?;
            a.vpermi2d(xmm0, dst_xmm1, dst_xmm2)?;
            a.vmovd(s2.d, xmm0)?;
        });

        // push result
        c.m_write_stack(m, &oflag, &t_sp, &s2)?;
    }

    // Update State Obliviously
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
        a.sub(m.r_sp.d, oflag.d)?;
    });

    Ok(())
}
#[cfg(test)]
mod tests {
    use crate::{
        oarch::Program,
        omachine::machine::{test_runner::TestInputBuilder, MachineCompiler, Strategy},
    };

    use super::*;

    fn exec_ct_div(dividend: u32, divisor: u32) -> Result<(u32, u32)> {
        let c = Compiler::new_dbg();
        let dividend_reg = Reg64::new(Register::R8)?;
        let divisor_reg = Reg64::new(Register::R9)?;
        let _reserve_r13 = c.ralloc()?;
        let _reserve_r12 = c.ralloc()?;

        c.asm(|a| {
            a.mov(r8d, dividend)?;
            a.mov(r9d, divisor)?;
            ct_div(&c, a, &dividend_reg, &divisor_reg)?;
            a.shl(rdx, 32)?;
            a.or(rax, rdx)?;
            a.ret()
        })?;

        let exec = c.create_exec_mem()?;
        let packed = exec.call_no_args::<u64>(0);
        Ok((packed as u32, (packed >> 32) as u32))
    }

    fn exec_ct_idiv(dividend: i32, divisor: i32) -> Result<(i32, i32)> {
        let c = Compiler::new_dbg();
        let dividend_reg = Reg64::new(Register::R8)?;
        let divisor_reg = Reg64::new(Register::R9)?;
        let _reserve_r13 = c.ralloc()?;
        let _reserve_r12 = c.ralloc()?;

        c.asm(|a| {
            a.mov(r8d, dividend as u32)?;
            a.mov(r9d, divisor as u32)?;
            ct_idiv(&c, a, &dividend_reg, &divisor_reg)?;
            a.shl(rdx, 32)?;
            a.or(rax, rdx)?;
            a.ret()
        })?;

        let exec = c.create_exec_mem()?;
        let packed = exec.call_no_args::<u64>(0);
        Ok((packed as u32 as i32, (packed >> 32) as u32 as i32))
    }

    #[test]
    fn test_ct_div() -> Result<()> {
        for (dividend, divisor) in [
            (47, 7),
            (47, 1),
            (0, 13),
            (u32::MAX, 1),
            (u32::MAX, u32::MAX),
            (0x8000_0000, 2),
            (0x1234_5678, 0x1000),
            (0x1234_5678, 0),
        ] {
            let safe_divisor = if divisor == 0 { 1 } else { divisor };
            let (quotient, remainder) = exec_ct_div(dividend, divisor)?;

            assert_eq!(quotient, dividend / safe_divisor);
            assert_eq!(remainder, dividend % safe_divisor);
        }

        Ok(())
    }

    #[test]
    fn test_ct_idiv() -> Result<()> {
        for (dividend, divisor) in [
            (47, 7),
            (-47, 7),
            (47, -7),
            (-47, -7),
            (0, -13),
            (i32::MAX, -1),
            (i32::MIN, 1),
            (i32::MIN, -1),
            (0x1234_5678, 0x1000),
            (-0x1234_5678, 0),
        ] {
            let safe_divisor = if divisor == 0 { 1 } else { divisor };
            let (quotient, remainder) = exec_ct_idiv(dividend, divisor)?;

            assert_eq!(quotient, dividend.wrapping_div(safe_divisor));
            assert_eq!(remainder, dividend.wrapping_rem(safe_divisor));
        }

        Ok(())
    }

    #[test]
    fn test_mul_div() -> Result<()> {
        let prg = Program::from_asm_str(
            r#"
                !CODE:
                @entry:
                    const 10
                    const 2
                    mul

                    const 4
                    div

                    exit
            "#,
        )?;

        let mc = MachineCompiler::default_test(100000000);

        let m = TestInputBuilder::default()
            .prg(prg)
            .machine_compiler(mc)
            .expected_top_value(5)
            .build()?
            .run_test_without_oram()?;

        // let res_arr = m.data.m_na.as_slice_u8().to_vec();
        // dbg!(&res_arr);

        Ok(())
    }

    #[test]
    fn test_div_s_rem_s() -> Result<()> {
        let prg = Program::from_asm_str(
            r#"
                !CODE:
                @entry:
                    const 10
                    const 2
                    ; rem_s
                    div_s

                    exit
            "#,
        )?;

        let mc = MachineCompiler::default_test(100000000);

        let m = TestInputBuilder::default()
            .prg(prg)
            .machine_compiler(mc)
            // .expected_top_value(1)
            // .expected_top_value(3)
            .expected_top_value(5)
            .build()?
            .run_test_without_oram()?;

        // let res_arr = m.data.m_na.as_slice_u8().to_vec();
        // dbg!(&res_arr);

        Ok(())
    }
    #[test]
    fn test_unary_ops() -> Result<()> {
        let prg = Program::from_asm_str(
            r#"
                !CODE:
                @entry:
                    const 0xf00
                    clz

                    const 0xf000
                    ctz

                    const 0x7070701 ; 111..111..111..1
                    popcnt

                    exit

                !DATA:
                @g_arr:
                u32[3]= 0xff82ff81 0xff04ff03 0xff06ff05
            "#,
        )?;

        let mc = MachineCompiler::default_test(100000000);

        let m = TestInputBuilder::default()
            .prg(prg)
            .machine_compiler(mc)
            // .expected_top_value(0xffff_ff03)
            .build()?
            .run_test_without_oram()?;

        let stack = m.stack.m_na.as_slice_u32()[0..12].to_vec();
        println!("{:#x?}", stack);

        let exp_stack: &[u32] = &[
            20, //
            12, //
            10, //
        ];

        for (i, v) in exp_stack.iter().enumerate() {
            assert_eq!(stack[i], *v, "stack[{}] = {:x} != {:x}", i, stack[i], *v);
        }

        println!("{}", m.info_stack(5));

        Ok(())
    }

    #[test]
    fn test_mux_div_rem() -> Result<()> {
        let prg = Program::from_asm_str(
            r#"
                !CODE:
                @entry:
                    div 47 7
                    div 47 -7
                    div -47 7
                    div -47 -7

                    div_s 47 7
                    div_s 47 -7
                    div_s -47 7
                    div_s -47 -7

                    rem 47 7
                    rem 47 -7
                    rem -47 7
                    rem -47 -7

                    rem_s 47 7
                    rem_s 47 -7
                    rem_s -47 7
                    rem_s -47 -7


                    exit

                !DATA:
            "#,
        )?;

        let mc = MachineCompiler::default_test(100000000)
            .strategy(Strategy::Pipe(vec![Strategy::MuxDivRem]));

        let m = TestInputBuilder::default()
            .prg(prg)
            .machine_compiler(mc)
            // .expected_top_value(0xffff_ff03)
            .build()?
            .run_test_without_oram()?;

        let stack = m.stack.m_na.as_slice_u32()[0..16]
            .iter()
            .map(|x| *x as i32)
            .collect::<Vec<_>>();

        // println!("{:#?}", stack);

        let exp_stack: &[i32] = &[
            6, 0, 613566749, 0, // div
            6, -6, -6, 6, // div_s
            5, 47, 6, -47, // rem
            5, 5, -5, -5, // rem_s
        ];

        for (i, v) in exp_stack.iter().enumerate() {
            assert_eq!(stack[i], *v, "stack[{}] = {:x} != {:x}", i, stack[i], *v);
        }

        // println!("{}", m.info_stack(10));

        Ok(())
    }

    #[test]
    fn test_add_sub_mul() -> Result<()> {
        let prg = Program::from_asm_str(
            r#"
                !CODE:
                @entry:
                    add 47 7
                    add 47 -7
                    add -47 7
                    add -47 -7

                    sub 47 7
                    sub 47 -7
                    sub -47 7
                    sub -47 -7

                    mul 47 7
                    mul 47 -7
                    mul -47 7
                    mul -47 -7

                    exit

                !DATA:
            "#,
        )?;

        let mc = MachineCompiler::default_test(100000000).strategy(Strategy::Pipe(vec![
            Strategy::MuxDivRem,
            Strategy::MuxAddSubMul,
        ]));

        let m = TestInputBuilder::default()
            .prg(prg)
            .machine_compiler(mc)
            // .expected_top_value(0xffff_ff03)
            .build()?
            .run_test_without_oram()?;

        let stack = m.stack.m_na.as_slice_u32()[0..16]
            .iter()
            .map(|x| *x as i32)
            .collect::<Vec<_>>();

        // println!("{:#?}", stack);

        let exp_stack: &[i32] = &[
            54, 40, -40, -54, // add
            40, 54, -54, -40, // sub
            329, -329, -329, 329, // mul
        ];

        for (i, v) in exp_stack.iter().enumerate() {
            assert_eq!(stack[i], *v, "stack[{}] = {:x} != {:x}", i, stack[i], *v);
        }

        // println!("{}", m.info_stack(10));

        Ok(())
    }
}
