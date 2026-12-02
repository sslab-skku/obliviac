#![cfg(test)]
#![allow(soft_unstable)]

use anyhow::Result;
use log::info;
use obv::oarch::Program;
use obv::omachine::emulator::*;
use obv::omachine::machine::strategy::*;
use obv::omachine::machine::test_runner::*;
use obv::omachine::machine::*;
use obv::simple_programs::GenProg;
use obv::utils::init_logger_for_test_dbg;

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
fn eval_base64() -> Result<()> {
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
            fo_code: (8, 100),
            fo_data: (8, 1500),
            fo_stack: (2, 100),
            fo_frame: (2, 100),
            ..MachineConfig::default()
        })
        .invoke(("@func_1".to_string(), vec![]))
        .machine_compiler(mc)
        .build()?
        .run_test_without_oram()?;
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
