use anyhow::Result;
use clap::{command, Parser};
use wasm_to_obv::evaluator::eval::Evaluator;

use obv::{
    oarch::Program,
    omachine::{
        machine::{
            instance::MachineInstance, strategy::Strategy, MachineCompiler, MachineConfig, OUnit,
        },
        optimizer::FoOptimizer,
    },
};
use serde::{de, Deserialize, Serialize};
use std::{fs, path::PathBuf, time::Duration};
use wasm_to_obv::bench_utils::wasm_bench_target_path;
use wasm_to_obv::bench_utils::{
    extract_targets_in_group, BenchDB, BenchResult, ObvOptDB, ObvOptResult, OptKind,
};

#[derive(Parser, Debug)]
#[command(author, version, about, long_about = None)]
struct Args {
    #[clap(long)]
    group: String,
    #[clap(long)]
    target: String,

    #[clap(long)]
    ocycle: PathBuf,

    #[clap(long)]
    output: PathBuf,

    #[clap(long, default_value_t = 0.0005)]
    sd: f64,

    #[clap(long, default_value_t = 10_000)]
    max_iter: u32,

    #[clap(long, default_value_t = 600)]
    timeout: u64,

    #[clap(long, default_value_t = 1)]
    cost_iter: u32,
}

#[derive(Serialize, Deserialize, Debug)]
pub struct OptResult {
    pub fo_periods: [u32; 4],
    pub memsz_dcsf: [usize; 4],
}

fn main() -> Result<()> {
    let a = Args::parse();

    let group = &a.group;
    let target = &a.target;

    let ocycle = serde_json::from_str::<Vec<OUnit>>(&fs::read_to_string(&a.ocycle)?)?;

    let invoke = ("entry".into(), vec![1]);

    let e = Evaluator::from_wasm_path(&wasm_bench_target_path(group, target))?;

    let i = MachineInstance::new(
        MachineCompiler {
            limit_cycle: 0,
            strategy: Strategy::Raw(ocycle),
            auto_ocycle_iter: true,
        },
        MachineConfig {
            // fo_use_linear_oram: false, // Use non-linear ORAM for fast optimization -> Bad
            fo_use_linear_oram: true, // Use ORAM for correct optimization
            ..Default::default()
        },
        e.obv_prog(),
    )?
    .into_refcell_rc();

    let mut opt = FoOptimizer::new(i.clone(), invoke.clone());

    // Find and set into optimal memory size
    let memsz_dcsf = {
        let m = opt.opt_memsize([0; 3])?;
        let code_size = e.obv_prog().code_bytes().len();
        [m[0], code_size, m[1], m[2]]
    };

    {
        let mut i = i.borrow_mut();
        i.adjust_data_size(memsz_dcsf[0] as u32);
        i.adjust_stack_size(memsz_dcsf[2] as u32);
        i.adjust_frame_size(memsz_dcsf[3] as u32);
    }

    // Find optimal FO periods
    // opt = opt.
    opt = opt
        .max_iter(a.max_iter)
        .timeout(Duration::from_secs(a.timeout))
        .cost_iter(a.cost_iter)
        .warmup_duration(Duration::from_secs(1))
        .sd_tolerance(a.sd);

    opt.opt_fo_period()?;

    let fo_periods = i.borrow_mut().get_fo_periods().as_slice().try_into()?;

    let res = OptResult {
        fo_periods,
        memsz_dcsf,
    };

    fs::write(&a.output, serde_json::to_string_pretty(&res)?)?;

    Ok(())
}
