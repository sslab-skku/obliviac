#![cfg(test)]
#![allow(soft_unstable)]

use super::machine_compiler::*;
use super::test_runner::*;
use super::units::{OUnit, OUnitCycle};
use crate::oarch::codec::Program;
use crate::oarch::*;
use crate::omachine::emulator::Emulator;
use crate::omachine::machine::machine_core::*;
use crate::utils::init_logger_for_test_dbg;
use crate::{compiler::*, simple_programs::GenProg};
use anyhow::Result;
use log::info;

#[test]
fn test_const_const_add() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        nop
        ; nop
        ; nop
        ; nop
        const 0x100
        const 1
        add
        .exit:
        exit
    "#,
    )?;

    TestInputBuilder::default()
        .prg(prg.clone())
        .expected_sp(1)
        .expected_bp(0)
        .expected_fp(0)
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .expected_top_value(0x101)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_load_32a() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        load32 @g1
        .exit:
        exit
    !DATA:
    @g1:
    u32= 0xcafe
    "#,
    )?;

    TestInputBuilder::default()
        .prg(prg.clone())
        .expected_top_value(0xcafe)
        .expected_sp(1)
        .expected_bp(0)
        .expected_fp(0)
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_jmp() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        const 1
        jmp .exit
        const 0xdead
        .exit:
        exit
    !DATA:
    @g1:
    u32= 0xcafe
    "#,
    )?;

    TestInputBuilder::default()
        .prg(prg.clone())
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .expected_top_value(0x1)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_jz() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        const 0xbeaf
        const 0x1111

        const 0
        jz .skip
            const 0xdead

        .skip:
            const 1
            jz .no_skip
                const 0x3333
            .no_skip:
            add
        .exit:
        exit
    !DATA:
    @g1:
    u32= 0xcafe
    "#,
    )?;

    TestInputBuilder::default()
        .prg(prg.clone())
        .expected_locals(vec![0xbeaf])
        .expected_top_value(0x4444)
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_seek_sp() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        const 0xcafe
        const 1
        const 2
        const 3
        seek_sp -3

        .exit:
        ret
    "#,
    )?;

    TestInputBuilder::default()
        .prg(prg.clone())
        .expected_locals(vec![0xcafe, 1, 2, 3])
        .expected_top_value(0xcafe)
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_local_get() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        const 0xcafe
        const 1
        const 2
        const 3
        local_get $0
        .exit:
        exit
    "#,
    )?;

    TestInputBuilder::default()
        .prg(prg.clone())
        .expected_locals(vec![0xcafe, 1, 2, 3])
        .expected_top_value(0xcafe)
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_local_set_get() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        const 0
        const 1
        const 2
        const 3
        local_set $1 0xcafe
        local_get $1
        .exit:
        exit
    "#,
    )?;

    TestInputBuilder::default()
        .prg(prg.clone())
        .expected_locals(vec![0, 0xcafe])
        .expected_top_value(0xcafe)
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_data_local_set2_get2_add() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        const 0
        const 1
        const 2
        const 3
        local_set $1 0x1111
        local_set $2 0x2222
        const 0xdead
        const 0xbeaf
        local_get $1
        local_get $2
        add
        .exit:
        exit
    "#,
    )?;
    let test_data = TestInputBuilder::default()
        .prg(prg.clone())
        .expected_locals(vec![0x0000, 0x1111, 0x2222])
        .expected_top_value(0x3333)
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .build()?;

    test_data.run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_call() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        const 0x3333
        call @sub
        exit
    @sub:
        const 0x1111
        add
        .exit:
        exit
        ret
    "#,
    )?;

    TestInputBuilder::default()
        .prg(prg.clone())
        .expected_top_value(0x4444)
        .expected_ip(prg.sym("@sub.exit")? as u32)
        .expected_fp(1)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_call_ret() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        const 0x3333
        call @sub
        .exit:
        exit
    @sub:
        const 0x1111
        add
        ret
    "#,
    )?;

    TestInputBuilder::default()
        .prg(prg.clone())
        .expected_top_value(0x4444)
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_call_ret_with_local() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        const 0x3333
        const 0x1111
        call @select_1
        .exit:
        exit

    @select_1:
        seek_sp 1
        local_get $-1
        local_set $0

        local_get $0
        local_set $-2
        seek_sp -2
        ret
    "#,
    )?;

    TestInputBuilder::default()
        .prg(prg.clone())
        .expected_top_value(0x1111)
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_loop() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        const 0  ; $0: loop counter
        const 0  ; $1: sum
        .loop_start:
            gt_s $0 1000
            jif .loop_end

            add $1 $0
            local_set $1

            add $0 1
            local_set $0

            jmp .loop_start

        .loop_end:
        local_get $1
        exit
    "#,
    )?;

    let mc = MachineCompiler {
        ..MachineCompiler::default_test(10000)
    };
    TestInputBuilder::default()
        .prg(prg)
        .machine_compiler(mc)
        .expected_top_value(1000 * (1000 + 1) / 2)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn test_findmax() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
!CODE:
; (arr, len) -> max
@entry:
    const @g_arr_u32
    load32 @g_arr_len
    call @findmax
    exit

@findmax:
    ; local[3]= l0 $l_max $l_tmp
    seek_sp 3
    local_set $0 0   ; i
    local_set $1 0   ; max
    local_set $2 0   ; tmp

    .loop:
        ; if i < len
        lt_u $0 $-1
            jz .loop_end

            ; tmp = *(arr + i*4)
            shl $0 2
            add $-2
            load32
            local_set $2

            ; tmp >= max ?
            ge_u $2 $1
            jz .else

            local_set $1 $2

            .else:

            ; i++
            add $0 1
            local_set $0

            jmp .loop

    .loop_end:

    local_set $-2 $1

    seek_sp -4 ; +3 locals +2 params, -1 return
    ret



!DATA:
@g_arr_len:
u32= 10

@g_arr_u32:
u32[10]= 5 6 7 8 9 10 11 12 13 14
    "#,
    )?;

    let mut emu = Emulator::new(&prg);
    let ret = emu.call0("@entry")?;
    println!("ret: {}", ret);

    TestInputBuilder::default()
        .machine_compiler(MachineCompiler {
            ..MachineCompiler::default_test(1000)
        })
        .prg(prg)
        .expected_top_value(14)
        .build()?
        .run_test_without_oram()?;
    // assert_eq!(ret, max);
    Ok(())
}

#[test]
fn test_gen_findmax() -> Result<()> {
    use OUnit::*;
    let (prg, (max, arr)) = GenProg::findmax(100)?;

    let ounit_cycle = OUnitCycle {
        units: vec![
            SwapPeriodicAll,
            Nop,
            Const32,
            LocalSet,
            LocalGet,
            Compare(OpCode::GE_U),
            Compare(OpCode::LT_U),
            Bitwise(OpCode::SHL),
            Arith(OpCode::ADD),
            LocalSet,
            Jz,
            Jmp,
            SeekSp,
            Load32a,
            Call,
            Ret,
            Exit,
        ],
    };

    let mc = MachineCompiler {
        ..MachineCompiler::default_test(100000000)
    };

    TestInputBuilder::default()
        .prg(prg.clone())
        .machine_config(MachineConfig {
            max_stack_size: 64 * 4,
            max_frame_size: 64,
            m_ip: prg.sym("@entry")? as u32,
            fo_code: (2, 1000),
            fo_data: (8, 4),
            fo_stack: (2, 1000),
            fo_frame: (2, 1000),
            ..MachineConfig::default()
        })
        .machine_compiler(mc)
        .expected_top_value(max)
        .build()?;
    // .run_eval(1)?;
    // .run_test()?;
    // .run_test()?;
    // .run_eval(100)?;

    Ok(())
}

fn bench_findmax(len: usize, repeat: u32) -> Result<()> {
    info!("{}, {}", len, repeat);
    let (prg, (max, arr)) = GenProg::findmax(len)?;

    let mut emu = Emulator::new(&prg);
    let ret = emu.call0("@entry")?;
    assert_eq!(ret, max);

    let mc = MachineCompiler {
        ..MachineCompiler::default_test(100000000)
    };
    TestInputBuilder::default()
        .prg(prg.clone())
        .machine_config(MachineConfig {
            max_stack_size: 64 * 4,
            max_frame_size: 64,
            m_ip: prg.sym("@entry")? as u32,
            fo_code: (2, 1000),
            fo_data: (8, 20),
            fo_stack: (2, 1000),
            fo_frame: (2, 1000),
            ..MachineConfig::default()
        })
        .machine_compiler(mc)
        .expected_top_value(max)
        .build()?
        .run_test_without_oram()?;

    // .run_eval(repeat)?;

    Ok(())
}

#[test]
fn test_bench_findmax_var() -> Result<()> {
    init_logger_for_test_dbg();
    bench_findmax(100, 100)?;
    // bench_findmax(1000, 100)?;
    // bench_findmax(2000, 100)?;
    // bench_findmax(4000, 100)?;
    // bench_findmax(8000, 100)?;
    // bench_findmax(10000, 1)?;
    // bench_findmax(20000, 1)?;
    // bench_findmax(40000, 1)?;
    // bench_findmax(80000, 1)?;
    // bench_findmax(100_000, 1)?;
    Ok(())
}

#[test]
fn test_bubble_sort() -> Result<()> {
    let (prg, sorted_arr) = GenProg::bubble_sort(400)?;

    let mc = MachineCompiler {
        ..MachineCompiler::default_test(100000000)
    };

    let m = TestInputBuilder::default()
        .prg(prg.clone())
        .machine_config(MachineConfig {
            max_stack_size: 64 * 4,
            max_frame_size: 64,
            m_ip: prg.sym("@entry")? as u32,
            fo_code: (2, 1000),
            fo_data: (8, 20),
            fo_stack: (2, 1000),
            fo_frame: (2, 1000),
            ..MachineConfig::default()
        })
        .machine_compiler(mc)
        .build()?
        .run_test_without_oram()?;

    dbg!(m.m_sp);
    dbg!(m.m_bp);
    dbg!(m.m_ip);

    dbg!(m.n_cycle);

    let arr_addr = prg.sym("@g_arr_u32")?;

    let m_data = &m.data.m_na.as_slice_u8();

    let arr = m_data
        .chunks(4)
        .skip(arr_addr / 4)
        .take(sorted_arr.len())
        .map(|x| u32::from_le_bytes(x.try_into().unwrap()))
        .collect::<Vec<_>>();

    // println!("arr: {:#?}", arr);

    assert_eq!(arr, sorted_arr);

    Ok(())
}
