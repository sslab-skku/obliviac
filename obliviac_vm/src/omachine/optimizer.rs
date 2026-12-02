use std::{
    cell::{RefCell, RefMut},
    rc::Rc,
    time::{Duration, Instant},
};

use argmin::{
    core::{
        observers::ObserverMode, CostFunction, Error, Executor, OptimizationResult, Solver, State,
    },
    solver::neldermead::NelderMead,
};
use argmin_observer_paramwriter::{ParamWriter, ParamWriterFormat};
use argmin_observer_slog::SlogLogger;
use derive_setters::Setters;
use log::info;

use super::{emulator::Emulator, machine::instance::MachineInstance};

use anyhow::{Context, Result};

#[derive(Setters)]
pub struct FoOptimizer<'m> {
    // pub m_instance: &'m RefCell<Instance<'m>>,
    pub m_instance: Rc<RefCell<MachineInstance<'m>>>,
    pub invoke: (String, Vec<u32>),
    pub cost_iter: u32,
    pub max_iter: u32,
    pub timeout: Duration,

    pub warmup_duration: Duration,

    pub init_param_variance: [u32; 4],
    pub init_param: [u32; 4],
    pub sd_tolerance: f64,
    pub data: RefCell<Vec<([u32; 4], Duration)>>,
    pub best: Option<(Vec<u32>, f64)>,

    pub stagnation_counter: RefCell<u32>,
}

// pub struct FoOptimizerRef<'m>(Rc<&'m FoOptimizer<'m>>);

impl<'m> FoOptimizer<'m> {
    pub fn new(m_instance: Rc<RefCell<MachineInstance<'m>>>, invoke: (String, Vec<u32>)) -> Self {
        // pub fn new(m_instance: &'m RefCell<Instance<'m>>, invoke: (String, Vec<u32>)) -> Self {
        Self {
            m_instance,
            invoke,
            warmup_duration: Duration::from_secs(3),
            cost_iter: 10,
            max_iter: 100,
            timeout: Duration::from_secs(60 * 10),
            init_param_variance: [1800, 1800, 1800, 1800],
            init_param: [2000, 2000, 2000, 2000],
            sd_tolerance: 0.0001,
            data: RefCell::new(vec![]),
            best: None,
            stagnation_counter: RefCell::new(0),
        }
    }

    fn get_cost(&self, duration: Duration) -> f64 {
        let d = self.data.borrow();

        assert!(!d.is_empty());

        // if d.len() < 4 {
        //     d.push(duration);
        // }
        // let take_n = 4.min(d.len());
        // let avg = d.iter().take(take_n).map(|d| d.1.as_nanos()).sum::<u128>() / take_n as u128;

        // duration.as_secs_f64()
        // duration.as_nanos() as f64 / avg as f64
        duration.as_nanos() as f64 / d[0].1.as_nanos() as f64
    }

    fn push_data(&self, data: ([u32; 4], Duration)) {
        self.data.borrow_mut().push(data);
    }

    fn gen_init_vec(&self) -> Vec<Vec<f64>> {
        let zip_para_var = self
            .init_param
            .iter()
            .map(|x| *x as f64)
            .zip(self.init_param_variance.iter().map(|x| *x as f64));
        let min_params = zip_para_var
            .clone()
            .map(|(x, y)| (x - y).max(1.1))
            .collect::<Vec<_>>();

        let max_params = zip_para_var
            .clone()
            .map(|(x, y)| (x + y).min(10000.0))
            .collect::<Vec<_>>();

        let init_vec = (0..5)
            .map(|i| {
                let mut arr = min_params.clone();
                if i < 4 {
                    arr[i] = max_params[i];
                }
                arr
            })
            .collect::<Vec<_>>();

        assert!(init_vec.len() > 4);
        init_vec
    }

    /// Optimize instance, and return the max (data, stack, frame) size
    /// Set [data_sz, stack_sz, frame_sz] to 0 to use the max size
    /// otherwise, use the given size
    pub fn opt_memsize(&mut self, [data_sz, stack_sz, frame_sz]: [usize; 3]) -> Result<[usize; 3]> {
        let mut emu = Emulator::new(&self.m_instance.borrow().prg);
        emu.call(&self.invoke.0, &self.invoke.1)?;

        let max_stack_size = if stack_sz == 0 {
            emu.report_max_stack_size()
        } else {
            stack_sz
        };
        let max_frame_size = if frame_sz == 0 {
            emu.report_max_frame_size()
        } else {
            frame_sz
        };
        let max_data_size = if data_sz == 0 {
            emu.report_max_data_size()
        } else {
            data_sz
        };

        let mut instance = self.m_instance.borrow_mut();

        instance.adjust_data_size(max_data_size as u32);
        instance.adjust_stack_size(max_stack_size as u32);
        instance.adjust_frame_size(max_frame_size as u32);

        info!(
            "[opt_memsize] max_stack_size: {}, max_frame_size: {}, max_data_size: {}",
            max_stack_size, max_frame_size, max_data_size
        );

        Ok([max_data_size, max_stack_size, max_frame_size])
    }

    pub fn opt_fo_period(&mut self) -> Result<Vec<u32>> {
        // Warm up
        let warmup_start = Instant::now();
        let mut last_elapsed = Duration::from_secs(0);
        info!("Warm up for {:?}...", self.warmup_duration);
        while warmup_start.elapsed() + last_elapsed < self.warmup_duration {
            let (_, total_elapsed, _) =
                self.m_instance
                    .borrow_mut()
                    .eval_call(1, &self.invoke.0, &self.invoke.1)?;
            last_elapsed = total_elapsed;
        }
        info!("Warm up done! duration: {:?}", warmup_start.elapsed());

        // let mut instance = &self.m_instance.clone();
        let init_vec = self.gen_init_vec();
        let solver = NelderMead::new(init_vec).with_sd_tolerance(self.sd_tolerance)?;

        let max_iter = self.max_iter as u64;
        let timeout = self.timeout;

        let res = Executor::new(&mut *self, solver)
            .timeout(timeout)
            .configure(|state| state.max_iters(max_iter))
            .add_observer(SlogLogger::term(), ObserverMode::Always)
            .run()?;

        let best = res
            .state
            .get_best_param()
            .unwrap()
            .iter()
            .map(|x| *x as u32)
            .collect::<Vec<_>>();

        let best_cost = res.state.get_best_cost();

        self.best = Some((best.clone(), best_cost));

        // Set the machine to best params
        let mut instance = self.m_instance.borrow_mut();
        instance.set_fo_period(&best);

        Ok(best)
    }

    pub fn get_best(&self) -> Result<(Vec<u32>, f64)> {
        let best = self
            .best
            .as_ref()
            .context("No best result, did you run optimize()?")?;
        Ok(best.clone())
    }

    pub fn eval_best(&self, repeat: u32) -> Result<(Duration, Duration, Vec<Duration>)> {
        let (best, _) = self.best.as_ref().unwrap();
        let mut instance = self.m_instance.borrow_mut();

        instance.set_fo_period(best);

        let (avg_elapsed, total_elapsed, elapsed_arr) =
            instance.eval_call(repeat, &self.invoke.0, &self.invoke.1)?;

        Ok((avg_elapsed, total_elapsed, elapsed_arr))
    }
}

// impl<'m> CostFunction for FoOptimizerRef<'m> {
impl CostFunction for &'_ mut FoOptimizer<'_> {
    type Param = Vec<f64>;
    type Output = f64;

    fn cost(&self, p: &Self::Param) -> Result<Self::Output, Error> {
        let opt = &self;
        if p[0] < 0.0 || p[1] < 0.0 || p[2] < 0.0 || p[3] < 0.0 {
            return Ok(f64::INFINITY);
        }

        // self.m_instance.call()
        let (data, code, stack, frame) = (p[0] as u32, p[1] as u32, p[2] as u32, p[3] as u32);

        opt.m_instance
            .borrow_mut()
            .set_fo_period(&[data, code, stack, frame]);

        let (avg_elapsed, _total_elapsed, _) =
            opt.m_instance
                .borrow_mut()
                .eval_call(opt.cost_iter, &opt.invoke.0, &opt.invoke.1)?;

        opt.push_data(([data, code, stack, frame], avg_elapsed));

        // {
        //     let mut sc = opt.stagnation_counter.borrow_mut();
        //     // if let Some((best_cost)) = opt.get_best() {

        //     // }

        //     if *sc >= 10 {
        //         return Ok(f64::INFINITY);
        //     }
        // }

        Ok(opt.get_cost(avg_elapsed))
    }
}

#[cfg(test)]
mod test {
    use crate::{
        omachine::machine::{MachineCompiler, MachineConfig, Strategy},
        simple_programs::GenProg,
        utils::init_logger_for_test_dbg,
    };

    use super::*;

    #[test]
    fn test_optimizer() -> Result<()> {
        use Strategy as S;
        init_logger_for_test_dbg();

        {
            let (prg, _) = GenProg::findmax(4000)?;

            let strategy = Strategy::Pipe(vec![
                S::OnlyUsedInsts,
                // S::OneToOne,
                // S::Proportional(40),
                S::MuxBitwise,
                S::MuxCompare,
                S::InsertPeriodicSwap(4),
            ]);

            let instance = MachineInstance::new(
                MachineCompiler {
                    limit_cycle: 0,
                    strategy,
                    auto_ocycle_iter: true,
                },
                MachineConfig::default(),
                &prg,
            )?
            .into_refcell_rc();

            let mut opt = FoOptimizer::new(instance.clone(), ("@entry".to_string(), vec![]))
                .cost_iter(1)
                .init_param([2000, 2000, 2000, 2000])
                .sd_tolerance(0.001)
                // .init_param([34, 2684, 1020, 887])
                // .init_param_variance([3; 4]);
                // .init_param([5, 2110, 926, 1045])
                .init_param_variance([200; 4]);

            opt.opt_memsize([0; 3])?;
            opt.opt_fo_period()?;

            info!("best: {:#?}", opt.get_best()?);

            // let mut instance = instance.borrow_mut();

            let (avg_elapsed, total_elapsed, _elapsed_arr) = opt.eval_best(100)?;
            println!(
                "avg_elapsed: {:?}, total_elapsed: {:?}",
                avg_elapsed, total_elapsed
            );
            // println!("elapsed_arr: {:?}", elapsed_arr);
        }

        // let res = optimize(&mut instance, ("@entry".to_string(), vec![]), 10)?;

        Ok(())
    }
}
