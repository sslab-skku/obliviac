#![cfg(test)]
#![allow(soft_unstable)]

use anyhow::Result;
use log::info;
use obv::oarch::OpCode;
use obv::oarch::Program;
use obv::omachine::emulator::*;
use obv::omachine::machine::instance::MachineInstance;
use obv::omachine::machine::strategy::*;
use obv::omachine::machine::test_runner::*;
use obv::omachine::machine::*;
use obv::simple_programs::GenProg;
use obv::utils::init_logger_for_test_dbg;

#[test]
fn test_opt_memsize() -> Result<()> {
    init_logger_for_test_dbg();
    let prg = Program::from_asm_str(include_str!("./data/0331_base64.asm"))?;

    let mut emu = Emulator::new(&prg);
    let ret = emu.call0("@func_1")?;
    let res_arr: Vec<u8> = emu.read("@data_0", 36)?;
    let emu_res_str = String::from_utf8(res_arr).unwrap();

    println!("ret: {}", ret);

    let mc = MachineCompiler {
        ..MachineCompiler::default_test(100000000)
    };

    let mut instance = MachineInstance::new(mc.clone(), MachineConfig::default(), &prg)?;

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

    // assert_eq!(real_res_str, emu_res_str);

    Ok(())
}
