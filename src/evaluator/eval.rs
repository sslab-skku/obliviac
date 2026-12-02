use anyhow::Context;
use core::fmt;
use log::info;
use obv::{
    oarch::Program,
    omachine::{
        emulator::Emulator,
        machine::{self, instance::MachineInstance},
        optimizer::FoOptimizer,
    },
    utils::init_logger_for_test_dbg,
};
use std::{
    fmt::Display,
    hint::black_box,
    ops::Range,
    time::{Duration, Instant},
};
use wasmtime::*;

use crate::transpiler::WasmToObvTranspiler;

// #[derive(Debug, Clone)]
pub type Invoke = (String, Vec<u32>);

#[derive(Debug)]
pub struct Evaluator {
    wasm_bytes: Vec<u8>,
    obv_prog: Program,
    obv_text: String,
}

impl Evaluator {
    pub fn obv_prog(&self) -> &Program {
        &self.obv_prog
    }

    pub fn obv_text(&self) -> &str {
        &self.obv_text
    }

    pub fn from_wasm_path(wasm_path: &str) -> Result<Self> {
        let wasm_bytes = std::fs::read(wasm_path)?;
        Self::from_wasm_bytes(&wasm_bytes)
    }

    pub fn from_wasm_bytes(wasm_bytes: &[u8]) -> Result<Self> {
        // Transfile wasm to obv
        let mut transpiler = WasmToObvTranspiler::new()?;
        transpiler.parse_wasm(&wasm_bytes)?;
        let obv_text = transpiler.output_string();
        let obv_prog = transpiler.into_obv_program()?;

        Ok(Self {
            wasm_bytes: wasm_bytes.to_vec(),
            obv_prog,
            obv_text,
        })
    }

    pub fn run_emulator(&self, (fn_str, params): &Invoke) -> Result<Vec<u32>> {
        let mut emulator = Emulator::new(&self.obv_prog);
        emulator.call(fn_str.as_str(), params.as_slice())?;
        let last_satck = emulator.stack_bottom(params.len() + 1);
        Ok(last_satck)
    }

    pub fn run_wasmtime(&self, invoke: &Invoke) -> Result<EvalReport> {
        self.eval_wasmtime(invoke, 1, false)
    }

    /// Run wasm, assumes that the entry function is (repeat: i32) -> i32
    pub fn eval_wasmtime(
        &self,
        (fn_str, params): &Invoke,
        repeat: u32,
        use_pulley64: bool,
    ) -> Result<EvalReport> {
        let mut config = Config::new();
        if use_pulley64 {
            config.strategy(Strategy::Auto);
            config.target("pulley64")?;
        }
        let engine = Engine::new(&config)?;
        let module = Module::new(&engine, &self.wasm_bytes)?;
        let linker = Linker::new(&engine);
        // TODO: 10 is a hack, we need to get the correct size what it is????
        let mut store: Store<u32> = Store::new(&engine, 10);
        let instance = linker.instantiate(&mut store, &module)?;
        let entry = instance
            .get_func(&mut store, fn_str)
            .context("Can not find entry function")?;
        // let repeat = 10;

        let memory = instance
            .get_memory(&mut store, "memory")
            .ok_or_else(|| anyhow::anyhow!("No memory export found"))?;

        let memory_size = memory.size(&store) as usize;

        let mut init_memory = vec![0u8; memory_size * 65536];
        memory.read(&mut store, 0, &mut init_memory)?;

        let init_memory = init_memory;

        let results = &mut [wasmtime::Val::I32(0)];

        let wasm_params = params
            .clone()
            .into_iter()
            .map(|v| wasmtime::Val::I32(v as i32))
            .collect::<Vec<_>>();

        // info!("init_memory_size: {}", init_memory.len());

        let wasm_params = wasm_params.as_slice();

        let mut total_duration = Duration::ZERO;
        for _ in 0..repeat {
            memory.write(&mut store, 0, &init_memory)?;
            // info!("wasm_params: {:?}", wasm_params);
            let now = Instant::now();
            black_box(entry.call(&mut store, wasm_params, results)?);
            let duration = now.elapsed();
            total_duration += duration;
        }

        // println!("total duration: {:?}", total_duration);

        let mut memory_after = vec![0u8; memory_size * 65536];
        memory.read(&mut store, 0, &mut memory_after)?;

        Ok(EvalReport {
            total_duration,
            single_duration: total_duration / repeat,
            invoke: (fn_str.clone(), params.clone()),
            repeat,
            memory: Some(memory_after),
        })
    }

    pub fn eval_omachine(
        &self,
        i: &mut MachineInstance,
        (fn_str, params): &Invoke,
        repeat: u32,
    ) -> Result<EvalReport> {
        let m_sym = format!("@{fn_str}");
        let (single_duration, total_duration, _) = i.eval_call(repeat, &m_sym, params)?;

        let (_, memory) = i.test_call(fn_str, params)?;

        Ok(EvalReport {
            invoke: (fn_str.clone(), params.clone()),
            repeat,
            total_duration,
            single_duration,
            memory: Some(memory),
        })
    }
    pub fn test_omachine(
        &self,
        i: &mut MachineInstance,
        (fn_str, params): &Invoke, // ,
                                   // repeat: u32,
    ) -> Result<EvalReport> {
        let m_sym = format!("@{fn_str}");
        let (_, memory) = i.test_call(fn_str, params)?;

        // let (single_duration, total_duration, _) = i.eval_call(repeat, &m_sym, params)?;

        Ok(EvalReport {
            invoke: (fn_str.clone(), params.clone()),
            repeat: 1,
            total_duration: Duration::ZERO,
            single_duration: Duration::ZERO,
            memory: Some(memory),
        })
    }

    pub fn run_wasmi(&self, invoke: &Invoke) -> Result<EvalReport> {
        self.eval_wasmi(invoke, 1)
    }

    pub fn eval_wasmi(&self, (fn_str, params): &Invoke, repeat: u32) -> Result<EvalReport> {
        let engine = wasmi::Engine::default();
        let module = wasmi::Module::new(&engine, std::io::Cursor::new(&self.wasm_bytes))?;
        let mut store = wasmi::Store::new(&engine, ());
        let mut linker = wasmi::Linker::new(&engine);
        let instance_pre = linker.instantiate(&mut store, &module)?;
        let instance = instance_pre.start(&mut store)?;

        let entry = instance
            .get_func(&mut store, fn_str)
            .ok_or_else(|| anyhow::anyhow!("Can not find entry function"))?;

        let memory = instance
            .get_memory(&mut store, "memory")
            .ok_or_else(|| anyhow::anyhow!("No memory export found"))?;

        let memory_pages = memory.current_pages(&store);
        let memory_size = u32::from(memory_pages) as usize;
        let mut init_memory = vec![0u8; memory_size * 65536];
        memory
            .read(&store, 0, &mut init_memory)
            .map_err(|e| anyhow::anyhow!("Failed to read memory: {}", e))?;

        let wasm_params = params
            .clone()
            .into_iter()
            .map(|v| wasmi::Value::I32(v as i32))
            .collect::<Vec<_>>();

        let mut total_duration = Duration::ZERO;
        for _ in 0..repeat {
            memory
                .write(&mut store, 0, &init_memory)
                .map_err(|e| anyhow::anyhow!("Failed to write memory: {}", e))?;
            let now = Instant::now();
            let mut results = [wasmi::Value::I32(0)];
            black_box(entry.call(&mut store, &wasm_params, &mut results)?);
            let duration = now.elapsed();
            total_duration += duration;
        }

        let mut memory_after = vec![0u8; memory_size * 65536];
        memory
            .read(&store, 0, &mut memory_after)
            .map_err(|e| anyhow::anyhow!("Failed to read memory: {}", e))?;

        Ok(EvalReport {
            total_duration,
            single_duration: total_duration / repeat,
            invoke: (fn_str.clone(), params.clone()),
            repeat,
            memory: Some(memory_after),
        })
    }
}

#[derive(Debug)]
pub struct EvalReport {
    pub invoke: Invoke,
    pub total_duration: Duration,
    pub single_duration: Duration,
    pub repeat: u32,
    pub memory: Option<Vec<u8>>,
}

impl EvalReport {
    pub fn compare_memory(
        &self,
        other: &EvalReport,
        mem_cmp_range: Option<Range<usize>>,
    ) -> Result<()> {
        let memory = self.get_memory();
        let other_memory = other.get_memory();
        let min_len = memory.len().min(other_memory.len());

        let mut failed = false;

        let mem_cmp_range = mem_cmp_range.unwrap_or(64..min_len);

        let mut diffs = String::new();
        for i in mem_cmp_range {
            if memory[i] != other_memory[i] {
                failed = true;
                diffs.push_str(&format!(
                    " self[{i}]: {:02x} != other: {:02x}",
                    memory[i], other_memory[i]
                ));
                println!(
                    " self[{i}]: {:02x} != other: {:02x}",
                    memory[i], other_memory[i]
                );
            }
        }

        if failed {
            return Err(anyhow::anyhow!("Memory mismatch\n{}", diffs));
        }

        Ok(())
    }
}

impl Display for EvalReport {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(
            f,
            r#"EvalReport {{ 
    invoke: {:?},
    total_duration: {:?}
    single_duration: {:?}
    repeat: {:?}
"#,
            self.invoke, self.total_duration, self.single_duration, self.repeat
        )?;

        if let Some(memory) = &self.memory {
            write!(f, ", memory[..20]: {:?}", memory[0..20].to_vec())?;
        }

        write!(f, " }}")
    }
}

impl EvalReport {
    pub fn get_memory(&self) -> &Vec<u8> {
        self.memory.as_ref().unwrap()
    }

    pub fn print(&self) {
        println!("invoke: {:?}", self.invoke);
        println!("total_duration: {:?}", self.total_duration);
        println!("single_duration: {:?}", self.single_duration);
        println!("repeat: {:?}", self.repeat);
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use obv::{
        omachine::{emulator::Emulator, machine::*, optimizer::FoOptimizer},
        utils::init_logger_for_test_dbg,
    };

    #[test]
    fn t_eval_des() -> Result<()> {
        init_logger_for_test_dbg();
        let e = Evaluator::from_wasm_bytes(include_bytes!("./t_data/des.0401.wasm"))?;
        // let e = Evaluator::from_wasm_bytes(include_bytes!("./t_data/des.0403.wasm"))?;
        let invoke = ("entry".into(), vec![1000]);

        // let wasm_res = e.eval_wasmtime(&("entry".into(), vec![100]), 1)?;
        let wasm_res = e.eval_wasmtime(&invoke, 100, false)?;
        info!("wasm_res: {:#?}", wasm_res);
        println!("wasm_res: {:#?}", wasm_res);

        let i = MachineInstance::new(
            MachineCompiler::default_eval(),
            MachineConfig::default_test(),
            &e.obv_prog,
        )?
        .into_refcell_rc();

        {
            let mut opt = FoOptimizer::new(i.clone(), invoke.clone()).cost_iter(1);
            opt.opt_memsize([0; 3])?;
            opt.opt_fo_period()?;
            let r = opt.eval_best(1)?;
            info!("r: {:#?}", r);
        }

        let ret = i
            .borrow_mut()
            .test_call(invoke.0.as_str(), invoke.1.as_slice())?;

        info!("ret: {:#?}", ret);

        // let machine_res = e.eval_omachine(&mut i.borrow_mut(), &("entry".into(), vec![10000]), 1)?;
        // println!("machine_res: {:#?}", machine_res);

        // let r = e.run_emulator(invoke)?;
        // println!("r: {:#?}", r);

        Ok(())
    }
}
