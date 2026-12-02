use anyhow::Result;
use clap::{command, Parser};
use wasm_to_obv::{bench_utils::warm_up, evaluator::eval::Evaluator};

use core::panic;
use obv::omachine::machine::{
    instance::MachineInstance, strategy::Strategy, MachineCompiler, MachineConfig, OUnit,
    OUnitCycle,
};
use std::{path::PathBuf, time::Duration};
use wasm_to_obv::bench_utils::wasm_bench_target_path;

#[derive(Parser, Debug)]
#[command(author, version, about, long_about = None)]
struct Args {
    #[clap(long)]
    group: String,
    #[clap(long)]
    target: String,

    #[clap(long, value_delimiter = ',')]
    memsz_dcsf: Vec<usize>,

    #[clap(long, value_delimiter = ',')]
    fo_periods: Vec<u32>,

    #[clap(long)]
    ocycle: String,
}

fn main() -> Result<()> {
    let a = Args::parse();

    let mut ocycle = if a.ocycle == "universal" {
        panic!("universal ocycle is not supported in single_step_obv");
    } else {
        serde_json::from_str(&std::fs::read_to_string(&a.ocycle)?)?
    };

    // let ocycle: Vec<OUnit> = serde_json::from_str(&std::fs::read_to_string(&a.ocycle)?)?;

    // ocycle.retain(|&x| x != OUnit::Exit);
    // ocycle.push(OUnit::Exit);

    let group = &a.group;
    let target = &a.target;

    let measure_repeat = 2;
    let invoke_repeat = 1;

    let invoke = ("entry".into(), vec![invoke_repeat]);

    let e = Evaluator::from_wasm_path(&wasm_bench_target_path(group, target))?;
    let i = MachineInstance::new(
        MachineCompiler::default_eval().strategy(Strategy::Raw(ocycle)),
        MachineConfig {
            max_stack_size: a.memsz_dcsf[2],
            max_frame_size: a.memsz_dcsf[3],
            max_data_size: Some(a.memsz_dcsf[0]),
            max_code_size: Some(a.memsz_dcsf[1]),
            ..MachineConfig::default_eval()
        },
        e.obv_prog(),
    )?
    .into_refcell_rc();

    {
        let oram_address = i.borrow_mut().get_oram_addrs();
        println!("Machine address info");
        println!("  instance: {:p}", i);
        println!("  data_oram: {}", oram_address[0].0);
        println!("  code_oram: {}", oram_address[0].1);
        println!("  stack_oram: {}", oram_address[0].2);
        println!("  frame_oram: {}", oram_address[0].3);
    }

    {
        let mut i = i.borrow_mut();
        i.set_fo_period(&a.fo_periods);
        i.adjust_data_size(a.memsz_dcsf[0] as u32);
        i.adjust_code_size(a.memsz_dcsf[1] as u32);
        i.adjust_stack_size(a.memsz_dcsf[2] as u32);
        i.adjust_frame_size(a.memsz_dcsf[3] as u32);
    }

    let res = e.eval_omachine(&mut i.borrow_mut(), &invoke, measure_repeat)?;

    println!(
        "elapsed_ns={}",
        (res.total_duration / (measure_repeat * invoke_repeat)).as_nanos()
    );

    Ok(())
}
