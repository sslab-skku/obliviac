use anyhow::Result;
use chrono::Duration;
use log::*;
use obv::omachine::{
    machine::{
        instance::MachineInstance,
        MachineCompiler, MachineConfig,
        Strategy::{
            self, InsertPeriodicSwap, MuxAddSubMul, MuxBitwise, MuxCompare, MuxDivRem,
            OnlyUsedInsts,
        },
    },
    optimizer::FoOptimizer,
};
use std::ops::Range;
use wasm_to_obv::evaluator::eval::Evaluator;
mod eval_common;
use eval_common::init_logger;

pub fn run_eval(
    base_path: &str,
    target: &str,
    suffix: &str,
    measure_repeat: u32,
    opt_cost_iter: u32,
    initial_param: Option<Vec<u32>>,
    initial_param_variance: Option<Vec<u32>>,
    max_iter: Option<u32>,
    sd_tolerance: Option<f64>,
    is_final_result: bool,
    strategy: Strategy,
    debug_string: Option<String>,
) -> Result<()> {
    init_logger();
    let e = Evaluator::from_wasm_path(&format!("{}/{}/{}", base_path, target, suffix))?;
    let invoke = ("entry".into(), vec![measure_repeat]);

    info!("Running test case path: {}", target);

    let i = MachineInstance::new(
        MachineCompiler::default_eval().strategy(strategy.clone()),
        MachineConfig::default_eval(),
        e.obv_prog(),
    )?
    .into_refcell_rc();

    // Optimize
    let mut opt = FoOptimizer::new(i.clone(), invoke.clone());

    opt.opt_memsize([0; 3])?;

    i.borrow_mut().set_fo_period(&initial_param.unwrap());

    let res = i.borrow_mut().eval_call(1, &invoke.0, &invoke.1)?;
    // println!("res: {:?}", res);
    println!(
        "{} - total_time/{measure_repeat} micros: {}",
        target,
        res.0.as_micros() / measure_repeat as u128
    );
    info!(
        "{} - total_time/{measure_repeat} micros: {}",
        target,
        res.0.as_micros() / measure_repeat as u128
    );

    Ok(())
}

pub mod t_obelix {
    use super::*;

    fn extract_targets(prefix: &str) -> Result<Vec<String>> {
        let mut path_list: Vec<String> = std::fs::read_dir("./apps/crypto/obelix/data")
            .unwrap()
            .filter_map(|entry| {
                let entry = entry.unwrap();
                let path = entry.path();
                if path.is_dir() {
                    let name = path.file_name().unwrap().to_string_lossy();
                    if name.starts_with(prefix) && name.ends_with(".out") {
                        Some(name.into_owned())
                    } else {
                        None
                    }
                } else {
                    None
                }
            })
            .collect();

        path_list.sort_by(|a, b| {
            let num_a = a
                .split('_')
                .nth(1)
                .unwrap()
                .split('.')
                .next()
                .unwrap()
                .parse::<u32>()
                .unwrap();
            let num_b = b
                .split('_')
                .nth(1)
                .unwrap()
                .split('.')
                .next()
                .unwrap()
                .parse::<u32>()
                .unwrap();
            num_a.cmp(&num_b)
        });

        Ok(path_list)
    }

    #[test]
    fn eval_histogram() -> Result<()> {
        let data_path = "./apps/crypto/obelix/data/";
        let targets = extract_targets("histogram_")?;
        // println!("Targets: {:?}", targets);

        let targets = vec![
            "histogram_4000.out",
            "histogram_8000.out",
            "histogram_10000.out",
            "histogram_20000.out",
            "histogram_40000.out",
            "histogram_80000.out",
            "histogram_100000.out",
            "histogram_200000.out",
            // "histogram_200000.out"
        ];

        for target in targets {
            println!("Running test case path: {}", target);
            run_eval(
                &format!("./apps/crypto/obelix/data/"),
                &format!("{}", target),
                "main.lowered.wasm",
                1,
                100,
                Some(vec![100, 100, 10, 10]), // from paper
                None,
                None,
                Some(0.00001),
                true,
                Strategy::Pipe(vec![
                    // Strategy::OneToOne,
                    OnlyUsedInsts,
                    // MuxBitwise,
                    // MuxCompare,
                    // MuxDivRem,
                    // MuxAddSubMul,
                    InsertPeriodicSwap(2),
                ]),
                None,
            )?;
        }
        Ok(())
    }

    #[test]
    fn eval_matmul() -> Result<()> {
        let data_path = "./apps/crypto/obelix/data/";
        let targets = extract_targets("matmul_")?;
        let ragets = String::from("matmul-10");
        // println!("Targets: {:?}", targets);

        let targets = vec![
            "matmul_40.out",
            "matmul_50.out",
            "matmul_60.out",
            "matmul_70.out",
            "matmul_80.out",
            // "matmul_90.out",
            // "matmul_100.out",
            // "matmul_110.out",
            // "matmul_120.out",
            // "matmul_130.out",
            // "matmul_140.out",
        ];

        for target in targets {
            println!("Running test case path: {}", target);
            run_eval(
                &format!("./apps/crypto/obelix/data/"),
                &format!("{}", target),
                "main.lowered.wasm",
                1,
                100,
                Some(vec![12, 100, 400, 400]), // from paper
                None,
                None,
                Some(0.00001),
                true,
                Strategy::Pipe(vec![
                    // Strategy::OneToOne,
                    OnlyUsedInsts,
                    // MuxBitwise,
                    // MuxCompare,
                    // MuxDivRem,
                    // MuxAddSubMul,
                    InsertPeriodicSwap(2),
                ]),
                None,
            )?;
        }
        Ok(())
    }

    // 32 1552 324 52
    #[test]
    fn eval_findmax() -> Result<()> {
        let targets = extract_targets("findmax_")?;
        println!("Targets: {:?}", targets);
        for target in targets {
            println!("Running test case path: {}", target);
            run_eval(
                &format!("./apps/crypto/obelix/data/"),
                &format!("{}", target),
                "main.lowered.wasm",
                100,
                100,
                Some(vec![32, 1552, 324, 52]), // from paper
                None,
                None,
                Some(0.00001),
                true,
                Strategy::Pipe(vec![
                    MuxBitwise,
                    MuxCompare,
                    MuxDivRem,
                    MuxAddSubMul,
                    Strategy::OneToOne,
                ]),
                None,
            )?;
        }
        Ok(())
    }
}
