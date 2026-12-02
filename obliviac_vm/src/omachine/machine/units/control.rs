use crate::compiler::*;
use crate::oarch::OpCode;
use crate::omachine::machine::machine_core::*;
use crate::omachine::machine::units::UnitsCompilerExt;
use anyhow::Result;

pub fn ounit_nop(c: &Compiler, m: &Machine) -> Result<()> {
    let (oflag, _op) = c.o_fetch_op(m, OpCode::NOP)?;

    // Do nothing

    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
    });

    Ok(())
}

pub fn ounit_exit(c: &Compiler, m: &Machine, l_exit: &CodeLabel) -> Result<()> {
    // o_fetch_op clears oflag if either the code page missed or op != EXIT,
    // so we only branch to l_exit when both: page hit AND op == EXIT.
    // Without the oflag gate, a code-page miss leaves a stale byte in `op`
    // that can spuriously match EXIT and terminate the program early.
    let (oflag, _op) = c.o_fetch_op(m, OpCode::EXIT)?;
    c_asm!(c, a, {
        a.test(oflag.b, oflag.b)?;
        unsafe { a.jnz(*l_exit)? };
    });
    Ok(())
}

pub fn ounit_jif(c: &Compiler, m: &Machine) -> Result<()> {
    // Fetch instruction
    let (oflag, _op) = c.o_fetch_op(m, OpCode::JIF)?;

    let (t_sp, jmp_addr, cond) = c.o_pop2(m, &oflag)?;

    // jnz
    let t_ip = c.ralloc_dup(&m.r_ip)?;
    c_asm!(c, a, {
        a.inc(t_ip.d)?;
        a.test(cond.d, cond.d)?;
        a.cmovnz(t_ip.d, jmp_addr.d)?;
    });

    // Oblivious Update State
    c_asm!(c, a, {
        // Move IP
        a.test(oflag.b, oflag.b)?;
        a.cmovnz(m.r_ip.d, t_ip.d)?;
        a.cmovnz(m.r_sp.d, t_sp.d)?;
    });

    Ok(())
}

pub fn ounit_jz(c: &Compiler, m: &Machine) -> Result<()> {
    // Fetch instruction
    let (oflag, _op) = c.o_fetch_op(m, OpCode::JZ)?;

    let (t_sp, next_ip, cond) = c.o_pop2(m, &oflag)?;

    // jz
    let t_ip = c.ralloc_dup(&m.r_ip)?;
    c_asm!(c, a, {
        a.inc(t_ip.d)?;
        a.test(cond.d, cond.d)?;
        a.cmovz(t_ip.d, next_ip.d)?;
    });

    // Oblivious Update State
    c_asm!(c, a, {
        // Move IP
        a.test(oflag.b, oflag.b)?;
        a.cmovnz(m.r_ip.d, t_ip.d)?;
        a.cmovnz(m.r_sp.d, t_sp.d)?;
    });

    Ok(())
}

pub fn ounit_jmp(c: &Compiler, m: &Machine) -> Result<()> {
    // Fetch instruction
    let (oflag, _op) = c.o_fetch_op(m, OpCode::JMP)?;

    let (_t_sp, next_ip) = c.o_pop1(m, &oflag)?;

    // Oblivious Update State
    c_asm!(c, a, {
        a.sub(m.r_sp.d, oflag.d)?;
        a.test(oflag.b, oflag.b)?;
        a.cmovnz(m.r_ip.d, next_ip.d)?;
    });

    Ok(())
}

pub fn ounit_call(c: &Compiler, m: &Machine) -> Result<()> {
    // Fetch instruction
    let (oflag, _op) = c.o_fetch_op(m, OpCode::CALL)?;

    let (_t_sp, next_ip) = c.o_pop1(m, &oflag)?;
    {
        let t_ip_bp = c.ralloc()?;
        c_asm!(c, a, {
            a.mov(t_ip_bp.q, m.r_ip.q)?;
            a.shl(t_ip_bp.q, 32)?;
            a.or(t_ip_bp.q, m.r_bp.q)?;
        });

        c.m_write_frame_ipbp64(m, &oflag, &m.r_fp, &t_ip_bp)?;
    }

    // Oblivious State Update
    c_asm!(c, a, {
        // First, reduce the sp and update the bp with the new sp
        a.sub(m.r_sp.d, oflag.d)?;

        a.add(m.r_fp.d, oflag.d)?;

        a.test(oflag.b, oflag.b)?;
        a.cmovnz(m.r_ip.d, next_ip.d)?;
        a.cmovnz(m.r_bp.d, m.r_sp.d)?;
    });

    Ok(())
}

pub fn ounit_ret(c: &Compiler, m: &Machine, _l_exit: &CodeLabel) -> Result<()> {
    // Fetch instruction
    let (oflag, _op) = c.o_fetch_op(m, OpCode::RET)?;

    // The auto-exit-on-last-return check used to live here. It now lives at
    // the end of the o-cycle (see MachineCompilerExt::m_ocycle_auto_exit),
    // so a single uniform exit decision is made per cycle regardless of
    // which o-unit produced the final state.

    let t_fp = c.ralloc_dup(&m.r_fp)?;

    c.dec_d(t_fp.d)?;

    let t_ip_bp = c.m_read_frame_ipbp64(m, &oflag, &t_fp)?;

    // Oblivious State Update
    c_asm!(c, a, {
        let t_ip = {
            let t = c.ralloc_();
            a.mov(t.q, t_ip_bp.q)?;
            a.shr(t.q, 32)?;
            a.inc(t.d)?;
            t
        };
        let t_bp = t_ip_bp;

        a.sub(m.r_fp.d, oflag.d)?;

        a.test(oflag.b, oflag.b)?;
        a.cmovnz(m.r_sp.d, m.r_bp.d)?;
        a.cmovnz(m.r_bp.d, t_bp.d)?;
        a.cmovnz(m.r_ip.d, t_ip.d)?;

        // a.mov(al, op.b)?;
        // a.cmp(al, OpCode::EXIT as u32)?;
        // a.je(*l_exit)?;
    });

    Ok(())
}
