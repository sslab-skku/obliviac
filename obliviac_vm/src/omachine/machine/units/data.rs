use crate::compiler::*;
use crate::oarch::OpCode;
use crate::oarch::OpFlags::{OP_LOAD_16, OP_LOAD_8, OP_LOAD__MASK};
use crate::omachine::machine::machine_core::*;
use crate::omachine::machine::units::UnitsCompilerExt;
use anyhow::Result;

pub fn ounit_load_mux_load_store_8_16(c: &Compiler, m: &Machine) -> Result<()> {
    todo!();
    // let (oflag, op) = c.o_fetch_op_grp(m, (OP_LOAD__MASK, OP_LOAD_8))?;

    // {

    // }
}

pub fn ounit_load_16a(c: &Compiler, m: &Machine) -> Result<()> {
    // Fetch instruction
    let (oflag, op) = c.o_fetch_op_grp(m, (OP_LOAD__MASK, OP_LOAD_16))?;

    {
        let (t_sp, addr) = c.o_pop1(m, &oflag)?;
        let data = c.m_load_data_32a(m, &oflag, &addr)?;

        c_asm!(c, a, {
            a.mov(ecx, data.d)?;
            a.mov(eax, data.d)?;
            a.shr(ecx, 16)?;

            a.bt(addr.d, 1)?;
            a.cmovc(ax, cx)?;

            a.xor(data.d, data.d)?;
            a.mov(data.w, ax)?;

            // Sign extend
            a.cwde()?; // extend ax -> eax
            a.bt(op.d, 0)?; // Should extend?
            a.cmovc(data.d, eax)?;
        });

        c.m_write_stack(m, &oflag, &t_sp, &data)?;
    }

    // oblivious update state
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
        // we don't need to update sp
    });
    Ok(())
}

pub fn ounit_store_16a(c: &Compiler, m: &Machine) -> Result<()> {
    let (oflag, _) = c.o_fetch_op(m, OpCode::STORE16)?;

    let (_, val, addr) = c.o_pop2(m, &oflag)?;

    c.m_store_data_16u(m, &oflag, &addr, &val)?;

    // Oblivious Update State
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;

        a.sub(m.r_sp.d, oflag.d)?;
        a.sub(m.r_sp.d, oflag.d)?;
    });
    Ok(())
}

pub fn ounit_load_32a(c: &Compiler, m: &Machine) -> Result<()> {
    // Fetch instruction
    let (oflag, _op) = c.o_fetch_op(m, OpCode::LOAD32)?;

    {
        let (t_sp, addr) = c.o_pop1(m, &oflag)?;
        let data = c.m_load_data_32a(m, &oflag, &addr)?;
        c.m_write_stack(m, &oflag, &t_sp, &data)?;
    }

    // oblivious update state
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
        // we don't need to update sp
    });
    Ok(())
}

pub fn ounit_store_32a(c: &Compiler, m: &Machine) -> Result<()> {
    // Fetch instruction
    let oflag = c.ralloc_u32(1)?;
    let op = c.ralloc()?;

    c.m_fetch_op(m, &oflag, &op, &m.r_ip)?;
    c.o_cmp_op(&oflag, &op, OpCode::STORE32)?;

    let (_t_sp, val, addr) = c.o_pop2(m, &oflag)?;

    c.m_store_data_32a(m, &oflag, &addr, &val)?;

    // Oblivious Update State
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;

        a.sub(m.r_sp.d, oflag.d)?;
        a.sub(m.r_sp.d, oflag.d)?;
    });
    Ok(())
}

pub fn ounit_load8a(c: &Compiler, m: &Machine) -> Result<()> {
    // fetch instruction
    // let (oflag, _op) = c.o_fetch_op(m, OpCode::LOAD8)?;
    let (oflag, op) = c.o_fetch_op_grp(m, (OP_LOAD__MASK, OP_LOAD_8))?;

    {
        let (t_sp, addr) = c.o_pop1(m, &oflag)?;
        let data = c.m_load_data_8u(m, &oflag, &addr)?;

        c_asm!(c, a, {
            // Sign extend
            a.movsx(eax, data.b)?;
            a.bt(op.d, 0)?; // Should extend?
            a.cmovc(data.d, eax)?;
        });

        c.m_write_stack(m, &oflag, &t_sp, &data)?;
    }

    // oblivious update state
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;
        // we don't need to update sp
    });
    Ok(())
}

pub fn ounit_store_8a(c: &Compiler, m: &Machine) -> Result<()> {
    let (oflag, _) = c.o_fetch_op(m, OpCode::STORE8)?;

    let (_, val, addr) = c.o_pop2(m, &oflag)?;

    // TODO: Optimize the internal store_data_u8
    c.m_store_data_8u(m, &oflag, &addr, &val)?;

    // Oblivious Update State
    c_asm!(c, a, {
        a.add(m.r_ip.d, oflag.d)?;

        a.sub(m.r_sp.d, oflag.d)?;
        a.sub(m.r_sp.d, oflag.d)?;
    });
    Ok(())
}

#[cfg(test)]
mod unit_tests {
    use crate::{
        oarch::Program,
        omachine::machine::{test_runner::TestInputBuilder, MachineCompiler, Strategy},
    };

    use super::*;

    #[test]
    fn test_ounit_8a() -> Result<()> {
        let prg = Program::from_asm_str(
            r#"
                !CODE:
                @entry:
                    seek_sp 1
                    add @g_arr 3
                    load8
                    add 1
                    local_set $0

                    const @g_arr
                    store8 $0

                    load8 @g_arr
                    exit

                !DATA:
                @g_arr:
                u8[8]= 0x12 0x34 0x56 0x78 0x9a 0xbc 0xde 0xf0
            "#,
        )?;

        let mc = MachineCompiler::default_test(100000000);

        let m = TestInputBuilder::default()
            .prg(prg)
            .machine_compiler(mc)
            .expected_top_value(0x78 + 1)
            .build()?
            .run_test_without_oram()?;

        // let res_arr = m.data.m_na.as_slice_u8().to_vec();
        // dbg!(&res_arr);

        Ok(())
    }

    #[test]
    fn test_ounit_16a() -> Result<()> {
        let prg = Program::from_asm_str(
            r#"
                !CODE:
                @entry:
                    seek_sp 1
                    add @g_arr 2
                    load16

                    add @g_arr 0
                    load16

                    add

                    exit

                !DATA:
                @g_arr:
                u8[8]= 0x34 0x12 0x00 0x22 0x9a 0xbc 0xde 0xf0
            "#,
        )?;

        let mc = MachineCompiler::default_test(100000000);

        let m = TestInputBuilder::default()
            .prg(prg)
            .machine_compiler(mc)
            .expected_top_value(0x3434)
            .build()?
            .run_test_without_oram()?;

        println!("{}", m.info_stack(3));

        // let res_arr = m.data.m_na.as_slice_u8().to_vec();
        // dbg!(&res_arr);

        Ok(())
    }

    #[test]
    fn test_ounit_load_16s() -> Result<()> {
        let prg = Program::from_asm_str(
            r#"
                !CODE:
                @entry:
                    add @g_arr 0
                    load8
                    add @g_arr 0
                    load8_s
                    
                    add @g_arr 2
                    load8
                    add @g_arr 2
                    load8_s

                    add @g_arr 2
                    load16
                    add @g_arr 2
                    load16_s

                    add @g_arr 4
                    load16
                    add @g_arr 4
                    load16_s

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
            .expected_top_value(0xffff_ff03)
            .build()?
            .run_test_without_oram()?;

        let stack = m.stack.m_na.as_slice_u32()[0..12].to_vec();
        println!("{:#x?}", stack);

        let exp_stack = [
            0x00000081, 0xffffff81, //
            0x00000082, 0xffffff82, //
            0x0000ff82, 0xffffff82, //
            0x0000ff03, 0xffffff03, //
        ];

        for (i, v) in exp_stack.iter().enumerate() {
            assert_eq!(stack[i], *v, "stack[{}] = {:x} != {:x}", i, stack[i], *v);
        }

        println!("{}", m.info_stack(5));

        Ok(())
    }
}
