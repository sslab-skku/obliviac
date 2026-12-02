use anyhow::{ensure, Context, Result};
use clap::Parser;
use wasm_to_obv::{bench_utils::warm_up, evaluator::eval::Evaluator};

use obv::omachine::{
    machine::{
        instance::MachineInstance, strategy::Strategy, MachineCompiler, MachineConfig, OUnitCycle,
    },
    optimizer::FoOptimizer,
};
use std::time::Duration;
use wasm_to_obv::bench_utils::wasm_bench_target_path;

#[derive(Parser, Debug)]
#[command(author, version, about, long_about = None)]
struct Args {
    #[clap(long)]
    group: String,
    #[clap(long)]
    target: String,

    #[clap(long, value_delimiter = ',')]
    memsz_dcsf: Option<Vec<usize>>,

    #[clap(long, value_delimiter = ',')]
    fo_periods: Vec<u32>,

    #[clap(long)]
    ocycle: String,

    #[clap(long, default_value_t = 1)]
    measure_repeat: u32,

    #[clap(long, default_value_t = 1)]
    invoke_repeat: u32,

    #[clap(long)]
    count_oram: bool,
}

fn main() -> Result<()> {
    let a = Args::parse();

    // let ocycle: Vec<OUnit> = serde_json::from_str(&std::fs::read_to_string(&a.ocycle)?)?;

    // ocycle.retain(|&x| x != OUnit::Exit);
    // ocycle.push(OUnit::Exit);

    warm_up(Duration::from_secs(3));

    let group = &a.group;
    let target = &a.target;

    let measure_repeat = a.measure_repeat;
    let invoke_repeat = a.invoke_repeat;

    let invoke = ("entry".into(), vec![invoke_repeat]);

    let e = Evaluator::from_wasm_path(&wasm_bench_target_path(group, target))?;
    let memsz_dcsf = a.memsz_dcsf.as_deref().map(parse_dcsf_sizes).transpose()?;
    ensure!(
        a.fo_periods.len() == 4,
        "--fo-periods must contain four comma-separated values: data,code,stack,frame"
    );

    let ocycle = if a.ocycle == "universal" {
        let univ_ocycle = OUnitCycle::all_units().units().to_vec();
        univ_ocycle
    } else if a.ocycle == "minimal" {
        Strategy::Pipe(vec![
            Strategy::OnlyUsedInsts,
            Strategy::InsertPeriodicSwap(2),
        ])
        .emit_ocycle(e.obv_prog())?
        .units()
        .to_vec()
    } else {
        serde_json::from_str(&std::fs::read_to_string(&a.ocycle)?)?
    };

    let i = MachineInstance::new(
        MachineCompiler::default_eval().strategy(Strategy::Raw(ocycle)),
        MachineConfig {
            max_data_size: memsz_dcsf.map(|sizes| sizes[0]),
            max_code_size: memsz_dcsf.map(|sizes| sizes[1]),
            fo_use_linear_oram: !a.count_oram,
            ..MachineConfig::default_eval()
        },
        e.obv_prog(),
    )?
    .into_refcell_rc();

    let memsz_dcsf = if let Some(memsz_dcsf) = memsz_dcsf {
        memsz_dcsf
    } else {
        let mut opt = FoOptimizer::new(i.clone(), invoke.clone());
        let [data_size, stack_size, frame_size] = opt.opt_memsize([0; 3])?;
        [
            data_size,
            e.obv_prog().code_bytes().len(),
            stack_size,
            frame_size,
        ]
    };

    {
        let mut i = i.borrow_mut();
        i.set_fo_period(&a.fo_periods);
        i.adjust_data_size(memsz_dcsf[0] as u32);
        i.adjust_code_size(memsz_dcsf[1] as u32);
        i.adjust_stack_size(memsz_dcsf[2] as u32);
        i.adjust_frame_size(memsz_dcsf[3] as u32);
    }

    if a.count_oram {
        e.test_omachine(&mut i.borrow_mut(), &invoke)?;
        let (data, code, stack, frame) = i.borrow_mut().get_dcsf_oram_count();
        println!("oram_cnt_dcfs=[{data},{code},{stack},{frame}]");
    } else {
        let res = e.eval_omachine(&mut i.borrow_mut(), &invoke, measure_repeat)?;
        println!(
            "elapsed_ns={}",
            (res.total_duration / (measure_repeat * invoke_repeat)).as_nanos()
        );
    }

    Ok(())
}

fn parse_dcsf_sizes(sizes: &[usize]) -> Result<[usize; 4]> {
    sizes
        .try_into()
        .context("--memsz-dcsf must contain four comma-separated sizes: data,code,stack,frame")
}
