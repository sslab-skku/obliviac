use crate::compiler::*;
use crate::oarch::OpCode;
use crate::omachine::machine::machine_core::*;
use crate::omachine::machine::units::UnitsCompilerExt;
use anyhow::Result;
pub fn ounit_const32(c: &Compiler, m: &Machine) -> Result<()> {
    // Fetch instruction
    let oflag = c.ralloc_u32(1)?;
    let op_imm32 = c.ralloc()?;

    c.m_fetch_op_imm32(m, &oflag, &op_imm32, &m.r_ip)?;

    c.o_cmp_op(&oflag, &op_imm32, OpCode::CONST)?;

    let imm32 = {
        c.asm(|a| a.shr(op_imm32.q, 8))?; // 8bit
        op_imm32
    };

    {
        // push result
        // - We don't need to increase sp
        let t_sp = c.ralloc_dup(&m.r_sp)?;
        c.m_write_stack(m, &oflag, &t_sp, &imm32)?;
    }

    // Update State Obliviously
    c_asm!(c, a, {
        a.add(m.r_sp.d, oflag.d)?;

        // Ip += 5
        a.add(m.r_ip.d, oflag.d)?;
        a.shl(oflag.d, 2)?;
        a.add(m.r_ip.d, oflag.d)?;
    });

    Ok(())
}

pub fn ounit_dup(c: &Compiler, m: &Machine) -> Result<()> {
    let (oflag, _op) = c.o_fetch_op(m, OpCode::DUP)?;

    let (_t_sp, val) = c.o_pop1(m, &oflag)?;

    c.m_write_stack(m, &oflag, &m.r_sp, &val)?;

    // Update State Obliviously
    c_asm!(c, a, {
        a.add(m.r_sp.d, oflag.d)?;
        a.add(m.r_ip.d, oflag.d)?;
    });

    Ok(())
}

pub fn ounit_local_get(c: &Compiler, m: &Machine) -> Result<()> {
    let (oflag, op_imm8) = c.o_fetch_op_imm8(m, OpCode::LOCAL_GET)?;

    let t_loc_p = c.ralloc()?;
    c_asm!(c, a, {
        let imm8 = op_imm8;
        a.shr(imm8.q, 8)?;

        // eax = sign-extend of imm8.b
        a.xor(eax, eax)?;
        a.mov(al, imm8.b)?;
        a.cbw()?;
        a.cwde()?;

        // eax += m.r_bp
        a.add(eax, m.r_bp.d)?;
        a.mov(t_loc_p.d, eax)?;
    });

    let val = c.m_read_stack(m, &oflag, &t_loc_p)?;
    c.m_write_stack(m, &oflag, &m.r_sp, &val)?;

    // Oblivious Update State
    c_asm!(c, a, {
        a.add(m.r_sp.d, oflag.d)?;

        a.add(m.r_ip.d, oflag.d)?;
        a.add(m.r_ip.d, oflag.d)?;
    });
    Ok(())
}

pub fn ounit_local_set(c: &Compiler, m: &Machine) -> Result<()> {
    let (oflag, op_imm8) = c.o_fetch_op_imm8(m, OpCode::LOCAL_SET)?;

    let t_loc_p = c.ralloc()?;
    c_asm!(c, a, {
        let imm8 = op_imm8;
        a.shr(imm8.q, 8)?;

        // eax = sign-extend of imm8.b
        a.xor(eax, eax)?;
        a.mov(al, imm8.b)?;
        a.cbw()?;
        a.cwde()?;

        // eax += m.r_bp
        a.add(eax, m.r_bp.d)?;
        a.mov(t_loc_p.d, eax)?;
    });

    let (_t_sp, val) = c.o_pop1(m, &oflag)?;

    c.m_write_stack(m, &oflag, &t_loc_p, &val)?;

    // Oblivious Update State
    c_asm!(c, a, {
        a.sub(m.r_sp.d, oflag.d)?;

        a.add(m.r_ip.d, oflag.d)?;
        a.add(m.r_ip.d, oflag.d)?;
    });
    Ok(())
}

/// Same as LOCAL_SET but not decrease sp
pub fn ounit_local_tee(c: &Compiler, m: &Machine) -> Result<()> {
    let (oflag, op_imm8) = c.o_fetch_op_imm8(m, OpCode::LOCAL_TEE)?;

    let t_loc_p = c.ralloc()?;
    c_asm!(c, a, {
        let imm8 = op_imm8;
        a.shr(imm8.q, 8)?;

        // eax = sign-extend of imm8.b
        a.xor(eax, eax)?;
        a.mov(al, imm8.b)?;
        a.cbw()?;
        a.cwde()?;

        // eax += m.r_bp
        a.add(eax, m.r_bp.d)?;
        a.mov(t_loc_p.d, eax)?;
    });

    let (_t_sp, val) = c.o_pop1(m, &oflag)?;

    c.m_write_stack(m, &oflag, &t_loc_p, &val)?;

    // Oblivious Update State
    c_asm!(c, a, {
        // a.sub(m.r_sp.d, oflag.d)?;

        a.add(m.r_ip.d, oflag.d)?;
        a.add(m.r_ip.d, oflag.d)?;
    });
    Ok(())
}

pub fn ounit_seek_sp(c: &Compiler, m: &Machine) -> Result<()> {
    let (oflag, op_imm8) = c.o_fetch_op_imm8(m, OpCode::SEEK_SP)?;

    c_asm!(c, a, {
        a.xor(eax, eax)?;
        a.shr(op_imm8.d, 8)?;
        let imm8 = op_imm8;

        // eax = sign-extend of imm8.b
        a.mov(al, imm8.b)?;
        a.cbw()?;
        a.cwde()?;

        // eax += m.r_sp
        a.add(eax, m.r_sp.d)?;

        // Obliv update
        {
            a.test(oflag.b, oflag.b)?;
            a.cmovnz(m.r_sp.d, eax)?;

            // ip+=2
            a.shl(oflag.d, 1)?;
            a.add(m.r_ip.d, oflag.d)?;
        }
    });

    Ok(())
}
