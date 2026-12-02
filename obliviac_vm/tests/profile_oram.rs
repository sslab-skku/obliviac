#![cfg(test)]
#![allow(soft_unstable)]
use anyhow::Result;
use log::info;
use obv::oarch::Program;
use obv::omachine::emulator::*;
use obv::omachine::machine::instance::MachineInstance;
use obv::omachine::machine::strategy::*;
use obv::omachine::machine::test_runner::*;
use obv::omachine::machine::*;
use obv::omachine::optimizer::FoOptimizer;
use obv::simple_programs::GenProg;
use obv::utils::init_logger_for_test_dbg;

fn profile_findmax(len: usize, repeat: u32) -> Result<()> {
    info!("{}, {}", len, repeat);
    use OUnit::*;
    let (prg, (max, arr)) = GenProg::findmax(len)?;

    let strategy = Strategy::Pipe(vec![
        // Strategy::OnlyUsedInsts,
        Strategy::MuxBitwise,
        Strategy::MuxCompare,
        Strategy::Proportional(40),
        Strategy::InsertPeriodicSwap(5),
    ]);

    let i = MachineInstance::new(
        MachineCompiler::default_eval().strategy(strategy),
        MachineConfig::default_test(),
        &prg,
    )?
    .into_refcell_rc();

    let invoke = ("entry".into(), vec![1]);

    // Optimize
    let mut opt = FoOptimizer::new(i.clone(), invoke.clone())
        .cost_iter(1)
        // .max_iter(1000)
        // .init_param([312, 1071, 1071, 1071])
        // .init_param_variance([100, 200, 400, 10])
        // .init_param_variance([100; 4])
        // Only For Fest optimization
        // .sd_tolerance(0.001)
        ;

    opt.opt_memsize([0; 3])?;
    // opt.opt_memsize([1000000, 10000, 0])?;
    opt.opt_fo_period()?;

    // run
    i.borrow_mut().test_call(&invoke.0, &invoke.1)?;

    let count = i.borrow_mut().get_data_oram_count();
    info!("count: {}", count);
    println!("count: {}", count);

    Ok(())
}

#[test]
fn test_bench_findmax_var() -> Result<()> {
    init_logger_for_test_dbg();
    // profile_findmax(1000, 1)?;
    profile_findmax(1000, 1)?;
    profile_findmax(2000, 1)?;
    profile_findmax(4000, 1)?;
    profile_findmax(8000, 1)?;
    profile_findmax(10000, 1)?;
    profile_findmax(20000, 1)?;
    profile_findmax(40000, 1)?;
    profile_findmax(80000, 1)?;
    profile_findmax(100_000, 1)?;
    Ok(())
}

fn profile_histogram(len: usize, repeat: u32) -> Result<()> {
    info!("{}, {}", len, repeat);
    use OUnit::*;
    let (prg, (max, arr)) = GenProg::findmax(len)?;

    let strategy = Strategy::Pipe(vec![
        // Strategy::OnlyUsedInsts,
        Strategy::MuxBitwise,
        Strategy::MuxCompare,
        Strategy::Proportional(40),
        Strategy::InsertPeriodicSwap(5),
    ]);

    let i = MachineInstance::new(
        MachineCompiler::default_eval().strategy(strategy),
        MachineConfig::default_test(),
        &prg,
    )?
    .into_refcell_rc();

    let invoke = ("entry".into(), vec![1]);

    // Optimize
    let mut opt = FoOptimizer::new(i.clone(), invoke.clone())
        .cost_iter(1)
        // .max_iter(1000)
        // .init_param([312, 1071, 1071, 1071])
        // .init_param_variance([100, 200, 400, 10])
        // .init_param_variance([100; 4])
        // Only For Fest optimization
        // .sd_tolerance(0.001)
        ;

    opt.opt_memsize([0; 3])?;
    // opt.opt_memsize([1000000, 10000, 0])?;
    opt.opt_fo_period()?;

    // run
    i.borrow_mut().test_call(&invoke.0, &invoke.1)?;

    let count = i.borrow_mut().get_data_oram_count();
    info!("count: {}", count);
    println!("count: {}", count);

    Ok(())
}
