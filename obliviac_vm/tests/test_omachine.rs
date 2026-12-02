#![cfg(test)]
#![allow(soft_unstable)]

use anyhow::Result;
use log::info;
use obv::oarch::OpCode;
use obv::oarch::Program;
use obv::omachine::emulator::*;
use obv::omachine::machine::strategy::*;
use obv::omachine::machine::test_runner::*;
use obv::omachine::machine::*;
use obv::simple_programs::GenProg;
use obv::utils::init_logger_for_test_dbg;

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
@entry:
    const @g_arr_u32
    load32 @g_arr_len
    call @findmax
    seek_sp -1
    exit

; (arr, len) -> max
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
            ..MachineCompiler::default_test(10000)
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
        // ounit_cycle: OUnitCycle::default(),
        // ..MachineCompiler::default_test(100000000)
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
        .build()?
        // .run_eval(1)?;
        .run_test_without_oram()?;
    // .run_test()?;
    // .run_eval(100)?;

    Ok(())
}

fn bench_findmax(len: usize, repeat: u32) -> Result<()> {
    info!("{}, {}", len, repeat);
    use OUnit::*;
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

    Ok(())
}

#[test]
fn test_bench_findmax_var() -> Result<()> {
    init_logger_for_test_dbg();
    // bench_findmax(100, 100)?;
    // bench_findmax(1000, 100)?;
    // bench_findmax(2000, 100)?;
    // bench_findmax(4000, 100)?;
    // bench_findmax(8000, 100)?;
    bench_findmax(10000, 1)?;
    // bench_findmax(20000, 1)?;
    // bench_findmax(40000, 1)?;
    // bench_findmax(80000, 1)?;
    // bench_findmax(100_000, 1)?;
    Ok(())
}

#[test]
fn test_bubble_sort() -> Result<()> {
    init_logger_for_test_dbg();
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

#[test]
fn test_base64() -> Result<()> {
    let prg = Program::from_asm_str(include_str!("./data/0331_base64.asm"))?;

    let mut emu = Emulator::new(&prg);
    let ret = emu.call0("@func_1")?;
    let res_arr: Vec<u8> = emu.read("@data_0", 36)?;
    let emu_res_str = String::from_utf8(res_arr).unwrap();

    println!("ret: {}", ret);

    let mc = MachineCompiler {
        ..MachineCompiler::default_test(100000000)
    };

    let m = TestInputBuilder::default()
        .prg(prg.clone())
        .machine_config(MachineConfig {
            max_stack_size: 64,
            max_frame_size: 64,
            m_ip: prg.sym("@func_1")? as u32,
            fo_code: (4, 100),
            fo_data: (8, 1500),
            fo_stack: (2, 100),
            fo_frame: (2, 100),
            ..MachineConfig::default()
        })
        .invoke(("@func_1".to_string(), vec![]))
        .machine_compiler(mc)
        .build()?
        // .run_test_without_oram()?;
        .run_test(true)?;
    // .run_eval(100)?;

    dbg!(m.m_sp);
    dbg!(m.m_bp);
    dbg!(m.m_ip);

    dbg!(m.n_cycle);

    let arr_addr = prg.sym("@data_0")?;

    let m_data = &m.data.m_na.as_slice_u8()[arr_addr..arr_addr + 36];

    println!("expected: {}", emu_res_str);
    let real_res_str = String::from_utf8(m_data.to_vec()).unwrap();
    println!("result: {}", real_res_str);

    assert_eq!(real_res_str, emu_res_str);

    Ok(())
}
