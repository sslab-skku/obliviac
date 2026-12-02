use super::machine_core::*;
use super::units;
use crate::compiler::*;
use crate::oarch::Program;
use anyhow::Result;
use derive_setters::Setters;
use log::info;

pub use units::strategy::Strategy;

#[derive(Debug, Clone, Setters)]
pub struct MachineCompiler {
    pub limit_cycle: u32,
    pub strategy: Strategy,
    /// When true (default), the o-cycle loop exits as soon as the last
    /// frame returns (r_fp == 0). When false, the loop instead runs for a
    /// fixed number of iterations driven by `Machine.v32_ocycle_iter`.
    /// The fixed-iter path exists to demonstrate that fixed o-cycle iteration
    /// counts are supported; production runs use the auto path.
    pub auto_ocycle_iter: bool,
}

impl MachineCompiler {
    pub fn compile<'m>(
        &self,
        prg: &Program,
        cfg: MachineConfig,
    ) -> Result<(Box<Machine>, Box<ExecMem<'m>>)> {
        let c = Compiler::new_release();
        let mut m = Box::new(Machine::new(cfg, prg.code_bytes(), prg.data_bytes())?);

        // Prologue
        {
            c.m_save_host_ctx(&m)?;
            c.m_init_state(&mut m)?;
        }

        // Cycle
        {
            let mut l_entry = c.create_label();
            let mut l_exit = c.create_label();
            c.set_label(&mut l_entry)?;

            if self.limit_cycle > 0 {
                c.m_trace_inc_cycle(&m)?;
                c.m_trace_limit_cycle(&m, self.limit_cycle, &l_exit)?;
            }

            let ocycle = self.strategy.emit_ocycle(prg)?;

            ocycle.compile(&c, &m, &l_exit)?;

            // End-of-ocycle exit decision (moved out of ounit_ret).
            if self.auto_ocycle_iter {
                c.m_ocycle_auto_exit(&m, &l_exit)?;
            } else {
                c.m_ocycle_fixed_iter_exit(&m, &l_exit)?;
            }

            c.asm(|a| unsafe { a.jmp(l_entry) })?;
            c.set_label(&mut l_exit)?;
            // Speculation barrier on o-cycle exit: prevent the CPU from
            // speculatively executing past the loop boundary on the data of
            // an in-flight ocycle.
            c.asm(|a| a.lfence())?;
        }

        // Epilogue
        {
            c.m_save_state(&m)?;
            c.m_restore_host_ctx(&m)?;
            c.ret()?;
        }

        let code = c.compile()?;
        let exec = Box::new(ExecMem::from_slice(&code)?);

        Ok((m, exec))
    }

    pub fn default_test(limit_cycle: u32) -> Self {
        Self {
            limit_cycle,
            strategy: Strategy::OnlyUsedInsts,
            auto_ocycle_iter: true,
        }
    }

    pub fn default_eval() -> Self {
        Self {
            limit_cycle: 0,
            strategy: Strategy::OnlyUsedInsts,
            auto_ocycle_iter: true,
        }
    }
}

impl Default for MachineCompiler {
    fn default() -> Self {
        Self::default_eval()
    }
}
