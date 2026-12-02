use std::cmp::max;

use crate::compiler::context_switch::{ContextSwitchCompilerExt, HostContext};
use crate::compiler::*;
use crate::oarch::Program;
use crate::omachine::emulator::Emulator;
use crate::storage::mmu::*;
use anyhow::Result;
use log::info;
use memoffset::offset_of;

pub struct StorageConfig {
    // FO RAM config (n_bank, freq)
    pub stack: (u8, u32),
    pub code: (u8, u32),
    pub data: (u8, u32),
    pub frame: (u8, u32),
}

#[derive(Debug, Clone, Copy)]
pub struct MachineConfig {
    pub max_stack_size: usize,
    pub max_frame_size: usize,
    pub max_data_size: Option<usize>,
    pub max_code_size: Option<usize>,

    // FO RAM config (n_bank, freq)
    pub fo_stack: (u8, u32),
    pub fo_code: (u8, u32),
    pub fo_data: (u8, u32),
    pub fo_frame: (u8, u32),
    pub fo_use_linear_oram: bool,

    pub m_sp: u32,
    pub m_ip: u32,
    pub m_bp: u32,
    pub m_fp: u32,
}

impl MachineConfig {
    pub fn default_test() -> Self {
        Self {
            fo_use_linear_oram: false,
            ..Default::default()
        }
    }
    pub fn default_eval() -> Self {
        Self {
            fo_use_linear_oram: true,
            ..Default::default()
        }
    }

    pub fn set_fo_stack_nbank(&mut self, nbank: u8) {
        assert!(&[2, 4, 8].contains(&nbank));
        self.fo_stack.0 = nbank;
    }

    pub fn set_fo_code_nbank(&mut self, nbank: u8) {
        assert!(&[2, 4, 8].contains(&nbank));
        self.fo_code.0 = nbank;
    }

    pub fn set_fo_data_nbank(&mut self, nbank: u8) {
        assert!(&[2, 4, 8].contains(&nbank));
        self.fo_data.0 = nbank;
    }

    pub fn set_fo_frame_nbank(&mut self, nbank: u8) {
        assert!(&[2, 4, 8].contains(&nbank));
        self.fo_frame.0 = nbank;
    }
}

impl Default for MachineConfig {
    fn default() -> Self {
        Self {
            max_stack_size: 64 * 1024,
            max_frame_size: 64 * 1024,
            max_data_size: None,
            max_code_size: None,
            fo_stack: (2, 1000),
            fo_code: (4, 1000),
            fo_data: (8, 1000),
            fo_frame: (2, 1000),
            // fo_use_linear_oram: false, // Disabled for testing
            fo_use_linear_oram: true,
            m_sp: 0,
            m_ip: 0,
            m_bp: 0,
            m_fp: 0,
        }
    }
}

pub struct Machine {
    // Storages
    pub stack: MMU,
    pub code: MMU,
    pub data: MMU,
    pub frame: MMU,

    // Registers
    pub r_sp: Reg64, // rsp
    pub r_ip: Reg64, // rbx
    pub r_bp: Reg64, // rbp
    pub r_fp: Reg64, // r15

    // Host Context
    pub host_ctx: HostContext,

    // Trace Info
    pub n_cycle: u32,

    // States in memory
    // - Used for input
    // - and snapshot on exit
    // !!! Use dword_ptr!
    pub m_sp: u32,
    pub m_ip: u32,
    pub m_bp: u32,
    pub m_fp: u32,

    pub v32_save_state_on_exit: u32,

    /// Fixed-iteration o-cycle counter. Decremented at the end of each
    /// o-cycle when `MachineCompiler::auto_ocycle_iter == false`. The cycle
    /// loop exits when this reaches zero.
    ///
    /// Initial fixed-iteration o-cycle count. Loaded into
    /// `MACHINE_META_ZMM[MACHINE_META_OCYCLE_ITER_IDX]` at machine entry;
    /// the live counter stays in that zmm lane while the o-cycle runs.
    pub v32_ocycle_iter: u32,
}

/// TODO: remove 1 and check if it's correct
fn calc_n_64blk(sz: usize) -> usize {
    1 + (sz + 63) / 64
}

impl Machine {
    pub fn as_ptr(&self) -> u64 {
        self as *const Self as u64
    }
    pub fn new(
        // compiler: &Compiler,
        MachineConfig {
            max_stack_size: stack_size,
            max_frame_size: frame_size,
            max_data_size,
            max_code_size,
            fo_stack: (stack_n_bank, stack_freq),
            fo_code: (code_n_bank, code_freq),
            fo_data: (data_n_bank, data_freq),
            fo_frame: (frame_n_bank, frame_freq),
            fo_use_linear_oram,
            m_sp,
            m_ip,
            m_bp,
            m_fp,
        }: MachineConfig,
        prg_code: &[u8],
        prg_data: &[u8],
    ) -> Result<Self> {
        let mut zi: u8 = 8;

        // Stack
        let stack = {
            let mut fo_mem = MMU::new(
                stack_freq,
                calc_n_64blk(stack_size),
                zi,
                stack_n_bank as usize,
                zi + stack_n_bank,
                /*meta_idx=*/ 0,
            )?;
            fo_mem.use_linear_oram = fo_use_linear_oram;
            fo_mem
        };
        zi += stack_n_bank + 1;

        // Frame
        let frame = {
            let mut fo_mem = MMU::new(
                frame_freq,
                calc_n_64blk(frame_size),
                zi,
                frame_n_bank as usize,
                zi + frame_n_bank,
                /*meta_idx=*/ 1,
            )?;
            fo_mem.use_linear_oram = fo_use_linear_oram;
            fo_mem
        };
        zi += frame_n_bank + 1;

        // Code
        let code = {
            let code_size = match max_code_size {
                Some(sz) => sz,
                None => prg_code.len(),
            };

            let mut fo_mem = MMU::new(
                code_freq,
                calc_n_64blk(code_size),
                zi,
                code_n_bank as usize,
                zi + code_n_bank,
                /*meta_idx=*/ 2,
            )?;
            fo_mem.adjust_n_64blk(calc_n_64blk(prg_code.len()) as u32);
            zi += code_n_bank + 1;

            let m_na = fo_mem.m_na.as_mut_slice_u8();
            m_na[0..prg_code.len()].copy_from_slice(prg_code);

            fo_mem.use_linear_oram = fo_use_linear_oram;
            fo_mem
        };

        // Data
        let data = {
            let data_size = match max_data_size {
                Some(sz) => max(prg_data.len(), sz),
                None => prg_data.len(),
            };

            let mut fo_mem = MMU::new(
                data_freq,
                calc_n_64blk(data_size),
                zi,
                data_n_bank as usize,
                zi + data_n_bank,
                /*meta_idx=*/ 3,
            )?;
            fo_mem.adjust_n_64blk(calc_n_64blk(prg_data.len()) as u32);
            zi += data_n_bank + 1;

            let m_na = fo_mem.m_na.as_mut_slice_u8();
            m_na[0..prg_data.len()].copy_from_slice(prg_data);

            fo_mem.use_linear_oram = fo_use_linear_oram;
            fo_mem
        };

        assert!(zi <= 32);

        Ok(Self {
            stack,
            code,
            data,
            frame,
            // r_sp: Reg64::r14(),
            r_sp: Reg64::sp(),
            r_bp: Reg64::bp(),
            r_ip: Reg64::bx(),
            r_fp: Reg64::r15(),
            host_ctx: HostContext::default(),
            m_sp,
            m_ip,
            m_bp,
            m_fp,
            n_cycle: 0,
            v32_save_state_on_exit: 1,
            v32_ocycle_iter: 0,
        })
    }

    pub fn reset_states(&mut self) {
        self.m_sp = 0;
        self.m_ip = 0;
        self.m_bp = 0;
        self.m_fp = 0;
        self.n_cycle = 0;
    }

    pub fn info_state(&self) -> String {
        let mut s = String::new();
        s.push_str(&format!(
            "ip: {:4}, sp: {:4}, bp: {:4}, fp: {:4} \n",
            self.m_ip, self.m_sp, self.m_bp, self.m_fp,
        ));
        s.push_str(&format!(
            "stack[{}] = {} ({:x}) \n",
            self.m_sp,
            self.stack_top() as i32,
            self.stack_top()
        ));
        s
    }

    pub fn info_stack(&self, n: usize) -> String {
        let mut s = String::new();
        let m_sp = self.m_sp as usize;
        let m_stack = self.stack.m_na.as_slice_u32();
        let n_max = (m_sp + n).min(m_stack.len());
        let n_min = (m_sp as i32 - n as i32).max(0) as usize;

        for i in (n_min..=n_max).rev() {
            let val = m_stack[i];
            let mark = match i as i32 - m_sp as i32 {
                0 => "sp+0 ->",
                -1 => "sp-1 ->",
                _ => "",
            };
            s.push_str(&format!(
                "{mark:>10} s[{}] = {} ({:x}) \n",
                i, val as i32, val
            ));
        }
        s
    }

    pub fn stack_top(&self) -> u32 {
        if self.m_sp == 0 {
            return 0;
        }
        self.stack.m_na.as_slice_u32()[self.m_sp as usize - 1]
    }

    pub fn save_state_on_exit_addr(&self) -> u64 {
        (self as *const _ as u64) + offset_of!(Machine, v32_save_state_on_exit) as u64
    }

    pub fn ocycle_iter_addr(&self) -> u64 {
        (self as *const _ as u64) + offset_of!(Machine, v32_ocycle_iter) as u64
    }

    pub fn set_ocycle_iter(&mut self, n: u32) {
        self.v32_ocycle_iter = n;
    }
}

impl MachineCompilerExt for Compiler {}
pub trait MachineCompilerExt: CompilerTraits + MMUCompilerExt + ContextSwitchCompilerExt {
    fn m_init_state(&self, m: &mut Machine) -> Result<()> {
        self.init_mmu(&mut m.stack)?;
        self.init_mmu(&mut m.code)?;
        self.init_mmu(&mut m.data)?;
        self.init_mmu(&mut m.frame)?;

        // Zero out the machine-metadata zmm register. The hot-loop MMU
        // period/counter lanes, scan-length lanes, and fixed o-cycle counter
        // live here in registers after machine entry.
        let meta = machine_meta_reg();
        c_asm!(self, a, {
            a.vpxorq(meta.z, meta.z, meta.z)?;
        });

        for mmu in [&m.stack, &m.frame, &m.code, &m.data] {
            c_asm!(self, a, {
                a.mov(rax, mmu.v32_period_addr())?;
                a.mov(eax, unsafe { dword_ptr(rax) })?;
                a.shl(eax, MACHINE_META_PERIOD_SHIFT)?;
                a.mov(ecx, mmu.meta_mask())?;
                a.kmovd(k1, ecx)?;
                a.vpbroadcastd(meta.z.k1(), eax)?;

                a.mov(rax, mmu.n_64cb_addr())?;
                a.mov(eax, unsafe { dword_ptr(rax) })?;
                a.mov(ecx, mmu.scan_len_mask())?;
                a.kmovd(k1, ecx)?;
                a.vpbroadcastd(meta.z.k1(), eax)?;
            });
        }

        c_asm!(self, a, {
            a.mov(rax, m.ocycle_iter_addr())?;
            a.mov(eax, unsafe { dword_ptr(rax) })?;
            a.mov(ecx, machine_meta_mask(MACHINE_META_OCYCLE_ITER_IDX))?;
            a.kmovd(k1, ecx)?;
            a.vpbroadcastd(meta.z.k1(), eax)?;
        });

        c_asm!(self, a, {
            info!("Load ip: {:x}, sp:{:x}", m.m_ip, m.m_sp);

            a.mov(rax, m.as_ptr())?;
            a.mov(m.r_sp.d, unsafe { ptr(rax + offset_of!(Machine, m_sp)) })?;
            a.mov(m.r_ip.d, unsafe { ptr(rax + offset_of!(Machine, m_ip)) })?;
            a.mov(m.r_fp.d, unsafe { ptr(rax + offset_of!(Machine, m_fp)) })?;
            a.mov(m.r_bp.d, unsafe { ptr(rax + offset_of!(Machine, m_bp)) })?;
        });
        Ok(())
    }

    fn m_save_state(&self, m: &Machine) -> Result<()> {
        let mut skip_label = self.create_label();

        c_asm!(self, a, {
            a.mov(rax, m.save_state_on_exit_addr())?;
            a.cmp(unsafe { dword_ptr(rax) }, 0)?;
            unsafe { a.je(skip_label)? };
        });

        self.mmu_write_back_all(&m.code)?;
        self.mmu_write_back_all(&m.data)?;
        self.mmu_write_back_all(&m.frame)?;
        self.mmu_write_back_all(&m.stack)?;

        c_asm!(self, a, {
            a.mov(rax, m.as_ptr())?;
            a.mov(unsafe { ptr(rax + offset_of!(Machine, m_sp)) }, m.r_sp.d)?;
            a.mov(unsafe { ptr(rax + offset_of!(Machine, m_ip)) }, m.r_ip.d)?;
            a.mov(unsafe { ptr(rax + offset_of!(Machine, m_bp)) }, m.r_bp.d)?;
            a.mov(unsafe { ptr(rax + offset_of!(Machine, m_fp)) }, m.r_fp.d)?;

            a.set_label(&mut skip_label)?;
        });

        Ok(())
    }

    fn m_save_host_ctx(&self, m: &Machine) -> Result<()> {
        self.save_host_context(&m.host_ctx)?;
        Ok(())
    }

    fn m_restore_host_ctx(&self, m: &Machine) -> Result<()> {
        self.restore_host_context(&m.host_ctx)?;
        Ok(())
    }

    fn m_swap_periodic_all(&self, m: &Machine) -> Result<()> {
        self.mmu_swap_periodic(&m.data)?;
        self.mmu_swap_periodic(&m.code)?;
        self.mmu_swap_periodic(&m.stack)?;
        self.mmu_swap_periodic(&m.frame)?;
        Ok(())
    }

    // -------------------------------------------------------------------------------------------
    //                                         Code
    // -------------------------------------------------------------------------------------------

    fn m_fetch_op(&self, m: &Machine, oflag: &Reg64, into: &Reg64, oip: &Reg64) -> Result<()> {
        self.mmu_load_u32a(&m.code, oflag.b, into, oip)?;

        c_asm!(self, a, {
            a.mov(cl, oip.b)?;
            a.and(cl, 0b11)?;
            a.shl(cl, 3)?; // 2^3 = 8bit
            a.shr(into.d, cl)?;
        });
        Ok(())
    }

    /// !!! Dirty Bits included
    /// - It did not guarantee other bits are cleared
    fn m_fetch_op_imm8(&self, m: &Machine, oflag: &Reg64, into: &Reg64, oip: &Reg64) -> Result<()> {
        self.m_fetch_op_imm32(m, oflag, into, oip)?;
        Ok(())
    }

    /// !!! Dirty Bits included
    /// - It did not guarantee other bits are cleared
    fn m_fetch_op_imm32(
        &self,
        m: &Machine,
        oflag: &Reg64,
        into: &Reg64,
        oip: &Reg64,
    ) -> Result<()> {
        let t_ip = self.ralloc()?;
        let t_next = self.ralloc()?;

        // Also read next 4bytes
        c_asm!(self, a, {
            a.mov(t_ip.d, oip.d)?;
            a.add(t_ip.d, 4)?;
        });

        self.mmu_load_u32a(&m.code, oflag.b, into, oip)?;
        self.mmu_load_u32a(&m.code, oflag.b, &t_next, &t_ip)?;

        c_asm!(self, a, {
            //  ______  into.d
            //        OR
            //  t_res.d ______
            // Ensure that upper 32bit is cleared
            // TODO: It seems like fo_load_u32a already does this, try without this
            a.mov(into.d, into.d)?;
            a.mov(t_next.d, t_next.d)?;
            a.shl(t_next.q, 32)?;
            a.or(into.q, t_next.q)?;

            a.mov(cl, oip.b)?;
            a.and(cl, 0b11)?;
            a.shl(cl, 3)?; // 2^3 = 8bit
            a.shr(into.q, cl)?;
        });
        Ok(())
    }

    // -------------------------------------------------------------------------------------------
    //                                         Stack
    // -------------------------------------------------------------------------------------------
    /// OSP: 4(=2^2)byte index 64 = 16 x 4
    fn m_parse_osp(&self, osp: &Reg64) -> Result<(VirtReg, VirtReg)> {
        let vpn = self.ralloc()?;
        let didx = self.ralloc()?;
        c_asm!(self, a, {
            a.mov(vpn.d, osp.d)?;
            a.shr(vpn.d, 6 - 2)?;
            a.mov(didx.d, osp.d)?;
            a.and(didx.d, 0b1111)?;
        });
        Ok((vpn, didx))
    }

    fn m_read_stack(&self, m: &Machine, oflag: &Reg64, osp: &Reg64) -> Result<VirtReg> {
        let ret = self.ralloc()?;
        let (vpn, didx) = self.m_parse_osp(osp)?;

        self.mmu_load_u32a_raw(&m.stack, oflag.b, &ret, &vpn, &didx)?;

        Ok(ret)
    }

    fn m_write_stack(&self, m: &Machine, oflag: &Reg64, osp: &Reg64, val: &Reg64) -> Result<()> {
        let (vpn, didx) = self.m_parse_osp(osp)?;

        self.mmu_store_u32a_raw(&m.stack, oflag.b, &vpn, &didx, val)?;

        Ok(())
    }

    // -------------------------------------------------------------------------------------------
    //                                         Frame
    // -------------------------------------------------------------------------------------------
    /// OFP: 8(=2^3)byte index
    fn m_parse_ofp(&self, ofp: &Reg64) -> Result<(VirtReg, VirtReg)> {
        let vpn = self.ralloc()?;
        let qidx = self.ralloc()?;
        c_asm!(self, a, {
            a.mov(vpn.d, ofp.d)?;
            a.shr(vpn.d, 6 - 3)?;
            a.mov(qidx.d, ofp.d)?;
            a.and(qidx.d, 0b111)?;
        });
        Ok((vpn, qidx))
    }

    fn m_read_frame_ipbp64(&self, m: &Machine, oflag: &Reg64, ofp: &Reg64) -> Result<VirtReg> {
        let ret = self.ralloc()?;
        let (vpn, qidx) = self.m_parse_ofp(ofp)?;

        self.mmu_load_u64a_raw(&m.frame, oflag.b, &ret, (&vpn, &qidx))?;
        Ok(ret)
    }

    fn m_write_frame_ipbp64(
        &self,
        m: &Machine,
        oflag: &Reg64,
        ofp: &Reg64,
        ip32_bp32: &Reg64,
    ) -> Result<()> {
        let (vpn, qidx) = self.m_parse_ofp(ofp)?;

        self.mmu_store_u64a_raw(&m.frame, oflag.b, (&vpn, &qidx), ip32_bp32)?;

        Ok(())
    }

    // -------------------------------------------------------------------------------------------
    //                                         Data
    // -------------------------------------------------------------------------------------------

    /// 8bit unaligned data load
    fn m_load_data_8u(&self, m: &Machine, oflag: &Reg64, addr: &Reg64) -> Result<VirtReg> {
        let data = self.ralloc()?;
        self.mmu_load_u32a(&m.data, oflag.b, &data, addr)?;
        c_asm!(self, a, {
            a.mov(cl, addr.b)?;
            a.and(cl, 0b11)?;
            a.shl(cl, 3)?; // 2^3 = 8bit
            a.shr(data.q, cl)?;
            a.and(data.q, 0xff)?;
        });
        Ok(data)
    }

    /// 8bit unaligned data store
    /// TODO: Use optimized fo_store_u8u
    fn m_store_data_8u(&self, m: &Machine, oflag: &Reg64, addr: &Reg64, val: &Reg64) -> Result<()> {
        let (vpn, didx) = self.mmu_parse_u32_addr(addr)?;
        let data = self.ralloc()?;
        self.mmu_load_u32a_raw(&m.data, oflag.b, &data, &vpn, &didx)?;

        c_asm!(self, a, {
            a.mov(cl, addr.b)?;
            a.and(cl, 0b11)?;
            a.shl(cl, 3)?; // 2^3 = 8bit
            a.ror(data.d, cl)?;
            a.mov(data.b, val.b)?;
            a.rol(data.d, cl)?;
        });

        self.mmu_store_u32a_raw(&m.data, oflag.b, &vpn, &didx, &data)?;

        Ok(())
    }

    /// 16bit unaligned data store
    /// TODO: Optimize
    fn m_store_data_16u(
        &self,
        m: &Machine,
        oflag: &Reg64,
        addr: &Reg64,
        val: &Reg64,
    ) -> Result<()> {
        let (vpn, didx) = self.mmu_parse_u32_addr(addr)?;
        let data = self.ralloc()?;
        self.mmu_load_u32a_raw(&m.data, oflag.b, &data, &vpn, &didx)?;

        c_asm!(self, a, {
            a.mov(cl, addr.b)?;
            a.and(cl, 0b11)?;
            a.shl(cl, 3)?; // bit position = (addr & 3) * 8
            a.ror(data.d, cl)?;
            a.mov(data.w, val.w)?;
            a.rol(data.d, cl)?;
        });

        self.mmu_store_u32a_raw(&m.data, oflag.b, &vpn, &didx, &data)?;

        Ok(())
    }

    /// 32bit aligned data load
    fn m_load_data_32a(&self, m: &Machine, oflag: &Reg64, addr: &Reg64) -> Result<VirtReg> {
        let res = self.ralloc()?;
        self.mmu_load_u32a(&m.data, oflag.b, &res, addr)?;
        Ok(res)
    }

    /// 32bit aligned data store
    fn m_store_data_32a(
        &self,
        m: &Machine,
        oflag: &Reg64,
        addr: &Reg64,
        val: &Reg64,
    ) -> Result<()> {
        self.mmu_store_u32a(&m.data, oflag.b, addr, val)?;
        Ok(())
    }

    /// 32bit unaligned data load
    fn m_load_data_32u(&self, m: &Machine, oflag: &Reg64, addr: &Reg64) -> Result<VirtReg> {
        let t_addr = self.ralloc()?;
        let data = self.ralloc()?;
        let data2 = self.ralloc()?;

        // Also read next 4bytes
        c_asm!(self, a, {
            a.mov(t_addr.d, addr.d)?;
            a.add(t_addr.d, 4)?;
        });

        self.mmu_load_u32a(&m.code, oflag.b, &data, addr)?;
        self.mmu_load_u32a(&m.code, oflag.b, &data2, &t_addr)?;

        c_asm!(self, a, {
            //  ______  into.d
            //        OR
            //  t_res.d ______
            // Ensure that upper 32bit is cleared
            // TODO: It seems like fo_load_u32a already does this, try without this
            a.mov(data.d, data.d)?;
            a.mov(data2.d, data2.d)?;
            a.shl(data2.q, 32)?;
            a.or(data.q, data2.q)?;

            a.mov(cl, addr.b)?;
            a.and(cl, 0b11)?;
            a.shl(cl, 3)?; // 2^3 = 8bit
            a.shr(data.q, cl)?;
        });
        Ok(data)
    }

    /// 32bit unaligned data store
    fn m_store_data_32u(
        &self,
        m: &Machine,
        oflag: &Reg64,
        addr: &Reg64,
        val: &Reg64,
    ) -> Result<()> {
        todo!();
        self.mmu_store_u32a(&m.data, oflag.b, addr, val)?;
        Ok(())
    }

    // -------------------------------------------------------------------------------------------
    //                                         Trace
    // -------------------------------------------------------------------------------------------
    fn m_trace_inc_cycle(&self, m: &Machine) -> Result<()> {
        c_asm!(self, a, {
            a.mov(rax, m.as_ptr())?;
            a.inc(unsafe { dword_ptr(rax + offset_of!(Machine, n_cycle)) })?;
        });
        Ok(())
    }

    fn m_trace_limit_cycle(&self, m: &Machine, cycle_limit: u32, l_exit: &CodeLabel) -> Result<()> {
        c_asm!(self, a, {
            a.mov(rax, m.as_ptr())?;
            a.cmp(
                unsafe { dword_ptr(rax + offset_of!(Machine, n_cycle)) },
                cycle_limit,
            )?;
            unsafe { a.jg(*l_exit)? };
        });
        Ok(())
    }

    // -------------------------------------------------------------------------------------------
    //                              End-of-o-cycle exit primitives
    // -------------------------------------------------------------------------------------------
    /// Auto-exit when the program tried to RET past the outermost frame.
    /// Emitted at the end of the o-cycle when MachineCompiler.auto_ocycle_iter
    /// is true. Replaces the historical jnz-on-RET check that lived inside
    /// `ounit_ret`; moving it to the end of the o-cycle makes the exit
    /// decision uniform regardless of which o-unit cleared the last frame.
    ///
    /// Detection: ounit_ret unconditionally subtracts oflag from r_fp, so a
    /// RET when r_fp was already zero leaves r_fp underflowed (high bit set,
    /// i.e., signed-negative). We trigger exit on that condition and reset
    /// r_fp to 0 in the same step so the saved state stays clean.
    fn m_ocycle_auto_exit(&self, m: &Machine, l_exit: &CodeLabel) -> Result<()> {
        let zero = self.ralloc_u32(0)?;
        c_asm!(self, a, {
            a.cmp(m.r_fp.d, 0)?;
            a.cmovl(m.r_fp.d, zero.d)?;
            unsafe { a.jl(*l_exit)? };
        });
        Ok(())
    }

    /// Fixed-iteration o-cycle exit: decrement the machine-metadata zmm lane,
    /// jump to `l_exit` once it reaches zero. Emitted at the end of the
    /// o-cycle when MachineCompiler.auto_ocycle_iter is false.
    fn m_ocycle_fixed_iter_exit(&self, _m: &Machine, l_exit: &CodeLabel) -> Result<()> {
        let meta = machine_meta_reg();
        let idx_xmm = (MACHINE_META_OCYCLE_ITER_IDX / 4) as u32;
        let idx_dword = (MACHINE_META_OCYCLE_ITER_IDX % 4) as u32;
        let ocycle_iter = self.ralloc_();
        c_asm!(self, a, {
            a.mov(eax, machine_meta_mask(MACHINE_META_OCYCLE_ITER_IDX))?;
            a.kmovd(k1, eax)?;
            a.mov(eax, 1_u32)?;
            a.vpbroadcastd(zmm0, eax)?;
            a.vpsubd(meta.z.k1(), meta.z, zmm0)?;

            a.vextracti32x4(xmm0, meta.z, idx_xmm)?;
            if idx_dword == 0 {
                a.vmovd(ocycle_iter.d, xmm0)?;
            } else {
                a.pextrd(ocycle_iter.d, xmm0, idx_dword)?;
            }
            a.test(ocycle_iter.d, ocycle_iter.d)?;
            unsafe { a.je(*l_exit)? };
        });
        Ok(())
    }
}
