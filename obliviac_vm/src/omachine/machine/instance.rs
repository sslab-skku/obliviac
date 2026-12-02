use std::{
    cell::RefCell,
    hint::black_box,
    rc::Rc,
    time::{Duration, Instant},
};

use crate::{
    oarch::codec::Program,
    omachine::machine::{MachineCompiler, MachineConfig},
    prelude::{ExecMem, ObvCall},
};
use anyhow::Result;
use log::{info, warn};

use super::{Machine, Strategy};

pub struct MachineInstance<'m> {
    pub prg: Program,
    m: Box<Machine>,
    exec: Box<ExecMem<'m>>,
}

impl MachineInstance<'_> {
    pub fn into_refcell_rc(self) -> Rc<RefCell<Self>> {
        Rc::new(RefCell::new(self))
    }

    pub fn into_machine(self) -> Box<Machine> {
        self.m
    }

    pub fn new(
        m_compiler: MachineCompiler,
        m_config: MachineConfig,
        prg: &Program,
    ) -> Result<Self> {
        if !m_config.fo_use_linear_oram {
            warn!("Linear ORAM is not enabled");
        }

        let (m, exec) = m_compiler.compile(prg, m_config)?;

        Ok(Self {
            prg: prg.clone(),
            m,
            exec,
        })
    }

    /// Call and return dump of data memory
    pub fn test_call(&mut self, entry: &str, args: &[u32]) -> Result<(Vec<u32>, Vec<u8>)> {
        self.reset();

        self.save_state_on_exit(true);
        let (ret, _elapsed) = self.raw_call(entry, args)?;
        let data = self.read_data();

        Ok((ret, data))
    }

    /// returns (avg_elapsed, total_elapsed, elapsed_arr)
    pub fn eval_call(
        &mut self,
        repeat: u32,
        entry: &str,
        args: &[u32],
    ) -> Result<(Duration, Duration, Vec<Duration>)> {
        let mut total_elapsed = Duration::from_secs(0);
        let mut alapsed_arr = Vec::new();

        self.save_state_on_exit(false);
        for _ in 0..repeat {
            self.reset();
            let (_ret, elapsed_iter) = self.raw_call(entry, args)?;
            total_elapsed += elapsed_iter;
            alapsed_arr.push(elapsed_iter);
        }
        self.save_state_on_exit(true);

        let avg_elapsed = total_elapsed / repeat;
        Ok((avg_elapsed, total_elapsed, alapsed_arr))
    }

    // Call without Reset
    pub fn raw_call(&mut self, entry: &str, args: &[u32]) -> Result<(Vec<u32>, Duration)> {
        let entry = if !entry.starts_with("@") {
            format!("@{}", entry)
        } else {
            entry.to_string()
        };
        let m = self.m.as_mut();
        m.m_sp = args.len() as u32;
        m.m_ip = self.prg.sym(&entry)? as u32;
        m.m_bp = m.m_sp;
        m.m_fp = 0;

        m.stack.m_na.as_mut_slice_u32()[0..m.m_sp as usize].copy_from_slice(args);

        let now = Instant::now();
        let _ret = black_box(self.exec.obv_call0(0));
        let elapsed = now.elapsed();

        Ok((
            m.stack.m_na.as_slice_u32()[0..args.len() + 1_usize].to_vec(),
            elapsed,
        ))
    }

    pub fn reset(&mut self) {
        let m = self.m.as_mut();
        m.data.set_v32_oram_count(0);
        m.stack.set_v32_oram_count(0);
        m.frame.set_v32_oram_count(0);
        m.code.set_v32_oram_count(0);

        m.data.m_na.as_mut_slice_u8()[0..self.prg.data_bytes().len()]
            .copy_from_slice(self.prg.data_bytes());

        let max_stack_size = m.stack.n_64cb() * 64;
        m.stack.m_na.as_mut_slice_u8()[0..max_stack_size as usize].fill(0);
        m.n_cycle = 0;
    }

    /// save_state_on_exit
    fn save_state_on_exit(&mut self, save: bool) {
        let m = self.m.as_mut();
        m.v32_save_state_on_exit = if save { 1 } else { 0 };
    }

    /// get data memory
    pub fn read_data(&self) -> Vec<u8> {
        self.m.data.m_na.as_slice_u8()[0..self.prg.data_bytes().len()].to_vec()
    }

    /// get stack memory
    pub fn read_stack(&self) -> Vec<u32> {
        self.m.stack.m_na.as_slice_u32().to_vec()
    }

    /// get periods (data, code, stack, frame)
    pub fn get_fo_periods(&self) -> Vec<u32> {
        let m = self.m.as_ref();
        vec![
            m.data.get_period(),
            m.code.get_period(),
            m.stack.get_period(),
            m.frame.get_period(),
        ]
    }

    /// set periods (data, code, stack, frame)
    pub fn set_fo_period<T: Into<u32> + Copy>(&mut self, periods: &[T]) {
        let m = self.m.as_mut();
        m.data.set_period(periods[0].into());
        m.code.set_period(periods[1].into());
        m.stack.set_period(periods[2].into());
        m.frame.set_period(periods[3].into());
    }

    /// set max stack size
    pub fn adjust_stack_size(&mut self, size: u32) {
        self.m.as_mut().stack.adjust_n_64blk((size + 63) / 64);
    }

    /// set max frame size
    pub fn adjust_frame_size(&mut self, size: u32) {
        self.m.as_mut().frame.adjust_n_64blk((size + 63) / 64);
    }

    /// set max data size
    pub fn adjust_data_size(&mut self, size: u32) {
        self.m.as_mut().data.adjust_n_64blk((size + 63) / 64);
    }

    /// set max code size
    pub fn adjust_code_size(&mut self, size: u32) {
        self.m.as_mut().code.adjust_n_64blk((size + 63) / 64);
    }

    /// max stack size
    pub fn stack_size(&mut self) -> u32 {
        self.m.as_mut().stack.n_64cb() * 64
    }

    /// max frame size
    pub fn frame_size(&mut self) -> u32 {
        self.m.as_mut().frame.n_64cb() * 64
    }

    /// max data size
    pub fn data_size(&mut self) -> u32 {
        self.m.as_mut().data.n_64cb() * 64
    }

    /// max data oram count
    pub fn get_data_oram_count(&mut self) -> u32 {
        self.m.as_mut().data.v32_oram_count()
    }

    /// oram count
    pub fn get_dcsf_oram_count(&mut self) -> (u32, u32, u32, u32) {
        (
            self.m.as_mut().data.v32_oram_count(),
            self.m.as_mut().code.v32_oram_count(),
            self.m.as_mut().stack.v32_oram_count(),
            self.m.as_mut().frame.v32_oram_count(),
        )
    }

    pub fn get_oram_addrs(&mut self) -> Vec<(u64, u64, u64, u64)> {
        let m = self.m.as_mut();
        let data_oram_addr = m.data.m_na_addr();
        let code_oram_addr = m.code.m_na_addr();
        let stack_oram_addr = m.stack.m_na_addr();
        let frame_oram_addr = m.frame.m_na_addr();

        vec![(
            data_oram_addr,
            code_oram_addr,
            stack_oram_addr,
            frame_oram_addr,
        )]
    }
}

#[test]
fn test_instance() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
            !CODE:
            @add:
                add
                ret
            @entry:
                add
                add
                add
                ret
        "#,
    )?;
    let mut instance = MachineInstance::new(
        MachineCompiler::default_eval(),
        MachineConfig::default(),
        &prg,
    )?;
    let (ret, elapsed) = instance.raw_call("@entry", &[1, 2, 3])?;

    println!("ret: {:?}", ret);
    println!("elapsed: {:?}", elapsed.as_nanos());
    Ok(())
}
