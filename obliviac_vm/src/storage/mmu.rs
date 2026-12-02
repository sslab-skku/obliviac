use std::hint::black_box;
use std::mem::offset_of;
use std::time::Instant;

use log::{info, warn};

use crate::compiler::*;
use crate::omachine::machine::machine_core::MachineCompilerExt;
use crate::prelude::ObvCall;
use crate::register::regdefs::*;
use crate::register::spill::GprSpillCodeAssemblerExt;
use crate::storage::native_memory::*;
use crate::utils::dump_utils::DumpString;

type Result<T = ()> = anyhow::Result<T>;

/*
  32bit | 6bit |
  cbn   | off  |
*/

pub struct MetaReg {
    pub reg: Reg512,
    pub n_bank: usize,
}

impl MetaReg {
    pub fn new(reg: Reg512, n_bank: usize) -> Self {
        assert!([2, 4, 8, 16].contains(&n_bank));
        Self { reg, n_bank }
    }

    /// bi_next = n_bank
    pub fn bi_next(&self) -> u32 {
        self.n_bank as u32
    }

    /// cbn_req = n_bank + 1
    pub fn cbn_req(&self) -> u32 {
        self.n_bank as u32 + 1
    }

    pub fn bi_next_mask(&self) -> u32 {
        1 << self.bi_next()
    }
    pub fn cbn_req_mask(&self) -> u32 {
        1 << self.cbn_req()
    }
}

pub struct MMU {
    pub use_linear_oram: bool,

    pub m_na: NativeMemory,
    r_bank: Vec<Reg512>, // 64x4  ->  256bytes
    r_meta: MetaReg,

    mmu_swap_label: Option<CodeLabel>,

    // This field is directly used by the machine
    v32_n_64cb: u32,
    // Safety: The period is not a secret.
    v32_period: u32,
    /// Element index inside the machine-metadata zmm register at which
    /// this MMU's packed period/counter lives. Each of the 4 MMUs on a
    /// Machine occupies a distinct dword element of `MACHINE_META_ZMM`,
    /// so hot-loop metadata never spills to a cache line and cannot be
    /// observed through memory side-channels.
    meta_idx: u8,

    // trace -> used when use_linear_oram is false
    v32_oram_count: u32,
}

/// Reserved zmm register holding machine-wide metadata that hot paths read
/// without touching memory. Layout (32-bit dword elements):
///   - element[0..4]            = packed MMU period/counter
///                                high 16 bits: period, low 16 bits: counter
///   - element[4..8]            = ORAM scan length for each MMU
///   - element 8                = fixed o-cycle iteration counter
///   - element 9..15 reserved
///
/// zmm7 sits in the scratch range (0..7); MMU bank/meta zmms start at 8,
/// so this reservation does not collide with per-MMU register allocation.
pub const MACHINE_META_ZMM: u8 = 31;
pub const MACHINE_META_MMUS: u8 = 4;
pub const MACHINE_META_SCAN_LEN_BASE_IDX: u8 = 4;
pub const MACHINE_META_OCYCLE_ITER_IDX: u8 = 8;
pub const MACHINE_META_COUNTER_MASK: u32 = 0x0000_FFFF;
pub const MACHINE_META_PERIOD_SHIFT: u32 = 16;

pub fn machine_meta_reg() -> Reg512 {
    Reg512::zmm(MACHINE_META_ZMM)
}

pub fn machine_meta_mask(idx: u8) -> u32 {
    assert!(idx < 16);
    1u32 << idx
}

pub fn machine_meta_scan_len_idx(meta_idx: u8) -> u8 {
    assert!(meta_idx < MACHINE_META_MMUS);
    MACHINE_META_SCAN_LEN_BASE_IDX + meta_idx
}

impl MMU {
    pub fn new(
        c_period: u32,
        n_64byte_cache_block: usize,
        idx_r_bank: u8,
        n_bank: usize,
        idx_r_meta: u8,
        meta_idx: u8,
    ) -> Result<MMU> {
        assert!([1, 2, 4, 8, 16].contains(&n_bank));
        assert!(idx_r_bank >= 8);
        assert!(!(idx_r_bank <= idx_r_meta && idx_r_meta < idx_r_bank + n_bank as u8));
        assert!(meta_idx < MACHINE_META_MMUS);
        assert!(c_period <= MACHINE_META_COUNTER_MASK);

        let sz_exp = (n_64byte_cache_block * 64 + 1)
            .next_power_of_two()
            .trailing_zeros();

        let m_na = NativeMemory::new(sz_exp);

        let r_bank = (0..n_bank)
            .map(|i| Reg512::zmm(idx_r_bank + i as u8))
            .collect::<Vec<_>>();

        let r_meta = MetaReg::new(Reg512::zmm(idx_r_meta), n_bank);

        let mmu = MMU {
            m_na,
            v32_n_64cb: n_64byte_cache_block as u32,
            r_bank,
            r_meta,
            v32_period: c_period,
            meta_idx,
            v32_oram_count: 0,
            mmu_swap_label: None,
            use_linear_oram: false,
        };
        Ok(mmu)
    }

    pub fn meta_idx(&self) -> u8 {
        self.meta_idx
    }

    pub fn meta_mask(&self) -> u32 {
        machine_meta_mask(self.meta_idx)
    }

    pub fn scan_len_idx(&self) -> u8 {
        machine_meta_scan_len_idx(self.meta_idx)
    }

    pub fn scan_len_mask(&self) -> u32 {
        machine_meta_mask(self.scan_len_idx())
    }

    pub fn get_period(&self) -> u32 {
        self.v32_period
    }

    pub fn set_period(&mut self, period: u32) {
        self.v32_period = period;
    }

    pub fn adjust_n_64blk(&mut self, n_64pg: u32) {
        assert!(n_64pg * 64 < self.m_na.size() as u32);

        self.v32_n_64cb = n_64pg;
    }

    pub fn r_meta(&self) -> &MetaReg {
        &self.r_meta
    }

    pub fn n_64cb(&self) -> u32 {
        self.v32_n_64cb
    }

    pub fn r512(&self, idx: u8) -> Reg512 {
        self.r_bank[idx as usize]
    }

    pub fn n_64cb_addr(&self) -> u64 {
        let off = offset_of!(MMU, v32_n_64cb) as u64;
        let self_ptr = self as *const _ as u64;
        self_ptr + off
    }

    pub fn v32_oram_count_addr(&self) -> u64 {
        let off = offset_of!(MMU, v32_oram_count) as u64;
        let self_ptr = self as *const _ as u64;
        self_ptr + off
    }

    pub fn v32_oram_count(&self) -> u32 {
        self.v32_oram_count
    }

    pub fn set_v32_oram_count(&mut self, count: u32) {
        self.v32_oram_count = count;
    }

    pub fn v32_period_addr(&self) -> u64 {
        let off = offset_of!(MMU, v32_period) as u64;
        let self_ptr = self as *const _ as u64;
        self_ptr + off
    }

    pub fn m_na_addr(&self) -> u64 {
        self.m_na.as_ptr() as u64
    }
    pub fn m_na_size(&self) -> usize {
        self.m_na.size()
    }
    pub fn n_bank(&self) -> usize {
        self.r_bank.len()
    }

    pub fn bank_mask(&self) -> u32 {
        (1 << self.n_bank()) - 1
    }
}

impl MMUCompilerExt for Compiler {}
pub trait MMUCompilerExt: CompilerTraits + R512Primitives {
    fn init_mmu(&self, mmu: &mut MMU) -> Result<()> {
        mmu.mmu_swap_label = Some(self.create_label());

        let mut skip_label = self.create_label();

        c_asm!(self, a, {
            unsafe { a.jmp(skip_label)? };
            a.set_label(&mut mmu.mmu_swap_label.unwrap())?;
        });

        {
            self.mmu_swap(mmu, true)?;
        }

        c_asm!(self, a, {
            a.ret()?;
            a.set_label(&mut skip_label)?;
        });

        let r_bank = &mmu.r_bank;
        let r_meta = &mmu.r_meta;

        // Optional: Initialize bank regs
        for reg in r_bank.iter() {
            self.asm(|a| a.vpxorq(reg.z, reg.z, reg.z))?;
        }

        // Initialize meta reg(tagtable, swap_req, next_bank)
        let r_not0 = self.ralloc_u64_(!0);
        let r_0 = self.ralloc_u32_(0);
        c_asm!(self, a, {
            // fill up with 1s
            a.vpbroadcastd(r_meta.reg.z, r_not0.d)?;

            // meta->bi_next = 0
            a.mov(eax, 1_u32)?;
            a.shl(eax, r_meta.bi_next())?;
            a.kmovd(k1, eax)?;
            a.vpbroadcastd(r_meta.reg.z.k1(), r_0.d)?;

            // meta->cbn_req = 0xffffffff
            a.mov(eax, 1_u32)?;
            a.shl(eax, r_meta.cbn_req())?;
            a.kmovd(k1, eax)?;
            a.vpbroadcastd(r_meta.reg.z.k1(), r_not0.d)?;
        });
        Ok(())
    }

    fn mmu_write_back_all(&self, mmu: &MMU) -> Result {
        c_asm!(self, a, {
            for (i, bank) in mmu.r_bank.iter().enumerate() {
                let cbn = self.ralloc_();
                // cbn = tagtable[i]
                a.mov(eax, i as u32)?;
                a.vmovd(xmm0, eax)?;
                a.vpermd(zmm0, zmm0, mmu.r_meta.reg.z)?;
                a.vmovd(cbn.d, xmm0)?;

                let na_addr = self.ralloc_();
                a.mov(na_addr.q, mmu.m_na_addr())?;

                let off = {
                    a.shl(cbn.d, 6)?;
                    // !!Sanitize
                    a.and(cbn.d, (mmu.m_na_size() - 1) as u32)?;
                    cbn
                };

                a.add(na_addr.q, off.q)?;
                a.vmovdqu64(unsafe { ptr(na_addr.q) }, bank.z)?;
            }
        });
        Ok(())
    }

    /// Increment this MMU's invocation counter.
    ///
    fn mmu_inc_counter(&self, mmu: &MMU) -> Result {
        let meta = machine_meta_reg();
        c_asm!(self, a, {
            a.mov(eax, mmu.meta_mask())?;
            a.kmovd(k1, eax)?;
            a.mov(eax, 1_u32)?;
            a.vpbroadcastd(zmm0, eax)?;
            a.vpaddd(meta.z.k1(), meta.z, zmm0)?;
        });
        Ok(())
    }

    fn mmu_swap_periodic(&self, mmu: &MMU) -> Result {
        self.mmu_inc_counter(mmu)?;
        let meta = machine_meta_reg();
        let idx_xmm = (mmu.meta_idx() / 4) as u32;
        let idx_dword = (mmu.meta_idx() % 4) as u32;
        let counter = self.ralloc_();
        let mut l_skip_swap = self.create_label();
        c_asm!(self, a, {
            a.vextracti32x4(xmm0, meta.z, idx_xmm)?;
            if idx_dword == 0 {
                a.vmovd(counter.d, xmm0)?;
            } else {
                a.pextrd(counter.d, xmm0, idx_dword)?;
            }
            a.mov(ecx, counter.d)?;
            a.shr(ecx, MACHINE_META_PERIOD_SHIFT)?;
            a.and(counter.d, MACHINE_META_COUNTER_MASK)?;
            a.cmp(counter.d, ecx)?;
            unsafe { a.jl(l_skip_swap)? };

            a.mov(eax, mmu.meta_mask())?;
            a.kmovd(k1, eax)?;
            a.vpbroadcastd(zmm0, counter.d)?;
            a.vpsubd(meta.z.k1(), meta.z, zmm0)?;

            // log oram access
            if !mmu.use_linear_oram {
                a.mov(rax, mmu.v32_oram_count_addr())?;
                a.inc(unsafe { dword_ptr(rax) })?;
            }
        });

        // info!("swap_periodic: regpool: {:?}", self.regpool());
        // c_asm!(self, a, {
        //     a.call(mmu.fo_swap_label.unwrap())?;
        // });
        {
            self.mmu_swap(mmu, true)?;
        }

        c_asm!(self, a, {
            a.set_label(&mut l_skip_swap)?;
        });
        Ok(())
    }

    /*

        bi = meta->bi_next
        cbn_req = meta->cbn_req

        cbn_old = tagtable[bi]


        cbn_new = cbn_req < 0 ? cbn_old : cbn_req

        tagtable[bi] = cbn_new

        block_old = m_reg[bi]

            block_new = m_swap[cbn_new]
            m_swap[cbn_old] = block_old

        m_reg[bi] = block_new

        bi_inc = cbn_old != cbn_new
        bi = (bi + bi_inc) % n_bank

        meta->bi_next = bi
        meta->cbn_req = !0
    */
    fn mmu_swap(&self, mmu: &MMU, do_swap_out: bool) -> Result {
        let c = self;
        let meta = &mmu.r_meta;
        let r_meta = &meta.reg;

        c_asm!(c, a, {
            let block_new = Reg512::zmm(2);
            let block_old = Reg512::zmm(3);

            let bi = c.ralloc_(); // 1 << n_bank
            let cbn_req = c.ralloc_(); // 1<< n_bank + 1
            let cbn_old = c.ralloc_();

            /*
                bi = meta->bi_next
                cbn_req = meta->cbn_req
            */
            {
                a.mov(eax, (1 << meta.bi_next()) | (1 << meta.cbn_req()))?;
                a.kmovq(k1, rax)?;
                a.vpcompressd(zmm0.k1(), meta.reg.z)?;
                a.vmovq(rax, xmm0)?;

                a.mov(bi.d, eax)?;
                a.shr(rax, 32)?;
                a.mov(cbn_req.d, eax)?;
            }

            /*
                cbn_old = tagtable[bi]
                cbn_new = cbn_req < 0 ? cbn_old : cbn_req
                tagtable[bi] = cbn_new
            */
            let cbn_new;
            {
                a.xor(eax, eax)?;
                a.bts(eax, bi.d)?;
                a.kmovq(k1, rax)?;

                // cbn_old = tagtable[bi]
                a.vpcompressd(zmm0.k1(), meta.reg.z)?;
                a.vmovd(cbn_old.d, xmm0)?;

                // cbn_new = cbn_req < 0 ? cbn_old : cbn_req
                // a.test(cbn_req.d, cbn_req.d)?;
                // a.cmovl(cbn_req.d, cbn_old.d)?;
                a.cmp(cbn_req.d, !0)?;
                a.cmove(cbn_req.d, cbn_old.d)?;
                cbn_new = cbn_req;

                // tagtable[bi] = cbn_new
                a.vpbroadcastd(r_meta.z.k1(), cbn_new.d)?;
            }

            /*
               block_old = m_reg[bi]
            */
            if do_swap_out {
                // rcx = !0
                a.xor(ecx, ecx)?;
                a.not(rcx)?;

                for (i, bank) in mmu.r_bank.iter().enumerate() {
                    a.xor(eax, eax)?;
                    a.cmp(bi.b, i as u32)?;
                    a.cmove(rax, rcx)?;
                    a.kmovq(k1, rax)?;

                    a.vmovdqu64(block_old.z.k1(), bank.z)?;
                }
            }

            // a.spill_out(0, &bi).expect("valid GPR spill slot");

            // SWAP Storage: Linear ORAM
            // -------------------------
            /*
               block_new = m_swap[cbn_new]
               m_swap[cbn_old] = block_old
            */
            {
                let na_addr = c.ralloc_();
                a.mov(na_addr.q, mmu.m_na_addr())?;

                // !!! LINEAR ORAM for evaluation
                // TODO: Enhance this,
                // - we can use more ZMM registers
                // - calculate the dst/src address with vec operation
                // Scan all 64byte pages
                // for (i = 0; i < n_64pg; i++) ...
                if !mmu.use_linear_oram {
                    // Only for debug
                    // eprintln!(
                    //     "[WARN] Linear ORAM is disabled for test by default, do not use it for evaluation"
                    // );
                    if do_swap_out {
                        a.mov(eax, cbn_old.d)?;
                        a.shl(eax, 6)?;

                        // !!Sanitize
                        a.and(eax, (mmu.m_na_size() - 1) as u32)?;

                        a.add(rax, na_addr.q)?;
                        a.vmovdqu64(unsafe { ptr(rax) }, block_old.z)?;
                    }

                    // !!!Order is important
                    // Read block_new
                    {
                        a.mov(eax, cbn_new.d)?;
                        a.shl(eax, 6)?;
                        // !!Sanitize
                        a.and(eax, (mmu.m_na_size() - 1) as u32)?;

                        a.add(rax, na_addr.q)?;
                        a.vmovdqu64(block_new.z, unsafe { ptr(rax) })?;
                    }
                }
                if mmu.use_linear_oram {
                    let ri = c.ralloc_();
                    let mut entry = a.create_label();
                    let mut exit = a.create_label();
                    let na_ptr = c.ralloc_();
                    let n_64cb = c.ralloc_();
                    let scan_idx = mmu.scan_len_idx();
                    let scan_idx_xmm = (scan_idx / 4) as u32;
                    let scan_idx_dword = (scan_idx % 4) as u32;

                    a.vextracti32x4(xmm0, machine_meta_reg().z, scan_idx_xmm)?;
                    if scan_idx_dword == 0 {
                        a.vmovd(n_64cb.d, xmm0)?;
                    } else {
                        a.pextrd(n_64cb.d, xmm0, scan_idx_dword)?;
                    }

                    a.xor(ri.q, ri.q)?;
                    a.set_label(&mut entry)?;

                    a.mov(na_ptr.q, na_addr.q)?;
                    a.mov(ecx, ri.d)?;
                    a.shl(ecx, 6)?;

                    a.and(ecx, (mmu.m_na.size() - 1) as u32)?;
                    a.add(na_ptr.q, rcx)?;

                    unsafe {
                        a.xor(ecx, ecx)?;
                        a.not(rcx)?;

                        a.xor(eax, eax)?;
                        a.cmp(ri.d, cbn_new.d)?;
                        a.cmove(rax, rcx)?;
                        a.kmovq(k1, rax)?; // k1 = bi_next == i ? 0xffffffff : 0

                        a.xor(eax, eax)?;
                        a.cmp(ri.d, cbn_old.d)?;
                        a.cmove(rax, rcx)?;
                        a.kmovq(k2, rax)?; // k2 = bi_old == i ? 0xffffffff : 0

                        // Read block from oram
                        a.vmovdqu64(zmm1, unsafe { ptr(na_ptr.q) })?;
                        // a.vmovdqu64(zmm1.k3(), cb_old.z)?; // Read block_old if block_new == block_old

                        // Get code block data
                        // block_new is *ptr(na_ptr.q) iff bi_next == i
                        a.vmovdqu64(block_new.z.k1(), zmm1)?;

                        // Write back block_old if bi_old == i
                        a.vmovdqu64(zmm1.k2(), block_old.z)?;
                        a.vmovdqu64(unsafe { ptr(na_ptr.q) }, zmm1)?;

                        a.inc(ri.d)?;
                        a.cmp(ri.d, n_64cb.d)?;
                        // println!("compare ri.d = {}", mmu.n_64pg);

                        unsafe { a.je(exit)? };
                        unsafe { a.jmp(entry)? };
                    }

                    a.set_label(&mut exit)?;
                }

                {
                    a.xor(ecx, ecx)?;
                    a.not(rcx)?;
                    a.xor(eax, eax)?;
                    a.cmp(cbn_new.d, cbn_old.d)?;
                    a.cmove(rax, rcx)?;
                    a.kmovq(k1, rax)?;
                    a.vmovdqu64(block_new.z.k1(), block_old.z)?;
                }

                // !!!Order is important
                // - block_old might be same as block_new
                // - So we need to write block_old first
                // Write back block_old

                // if do_swap_out {
                //     a.mov(eax, cbn_old.d)?;
                //     a.shl(eax, 6)?;

                //     // !!Sanitize
                //     a.and(eax, (mmu.m_na_size() - 1) as u32)?;

                //     a.add(rax, na_addr.q)?;
                //     a.vmovdqu64(ptr(rax), cb_old.z)?;
                // }

                // !!!Order is important
                // Read block_new
                // {
                //     a.mov(eax, cbn_new.d)?;
                //     a.shl(eax, 6)?;
                //     // !!Sanitize
                //     a.and(eax, (mmu.m_na_size() - 1) as u32)?;

                //     a.add(rax, na_addr.q)?;
                //     a.vmovdqu64(block_new.z, ptr(rax))?;
                // }
            }

            // a.spill_in(&bi, 0).expect("valid GPR spill slot");

            // m_reg[bi] = block_new
            {
                a.xor(ecx, ecx)?;
                a.not(rcx)?;

                for (i, bank) in mmu.r_bank.iter().enumerate() {
                    a.xor(eax, eax)?;
                    a.cmp(bi.b, i as u32)?;
                    a.cmove(rax, rcx)?;
                    a.kmovq(k1, rax)?; // k1 = bi_next == i ? 0xffffffff : 0
                    a.vmovdqu64(bank.z.k1(), block_new.z)?;
                }
            }

            /*
               bi_inc = cbn_old != cbn_new
               bi = (bi + bi_inc) % n_bank
            */
            {
                // a.xor(eax, eax)?;
                a.mov(eax, bi.d)?;
                a.inc(eax)?;
                a.cmp(cbn_old.d, cbn_new.d)?;
                a.cmovne(bi.d, eax)?;
                // a.setne(al)?;
                // a.add(bi.d, eax)?;

                a.and(bi.d, mmu.n_bank() as u32 - 1)?;
            }

            /*
               meta->bi_next = bi
               meta->cbn_req = !0
            */
            let r_packed = c.ralloc_();
            a.mov(r_packed.q, !0_u64 << 32)?;
            a.or(r_packed.q, bi.q)?;

            a.xor(eax, eax)?;
            a.bts(eax, meta.bi_next() / 2)?;
            a.kmovq(k1, rax)?;

            a.vpbroadcastq(meta.reg.z.k1(), r_packed.q)?;
        });
        Ok(())
    }

    fn mmu_parse_u32_addr(&self, addr: &Reg64) -> Result<(VirtReg, VirtReg)> {
        let vpn = self.ralloc_();
        let didx = self.ralloc_();
        c_asm!(self, a, {
            a.mov(vpn.d, addr.d)?;
            a.shr(vpn.d, 6)?;
            a.mov(didx.d, addr.d)?;
            a.shr(didx.d, 2)?;
            a.and(didx.d, 0b_1111)?; // TODO: Do we need this?
        });
        Ok((vpn, didx))
    }

    /// Load aligned u32
    /// sub 2bits of addr will be ignored
    fn mmu_load_u32a(&self, mmu: &MMU, o_flag: AsmRegister8, into: &Reg64, addr: &Reg64) -> Result {
        let (vpn, didx) = self.mmu_parse_u32_addr(addr)?;

        self.mmu_load_u32a_raw(mmu, o_flag, into, &vpn, &didx)?;

        Ok(())
    }

    /// Store aligned u32
    /// sub 2bits of addr will be ignored
    fn mmu_store_u32a(&self, mmu: &MMU, o_flag: AsmRegister8, addr: &Reg64, val: &Reg64) -> Result {
        let (vpn, didx) = self.mmu_parse_u32_addr(addr)?;
        self.mmu_store_u32a_raw(mmu, o_flag, &vpn, &didx, val)?;

        Ok(())
    }

    fn mmu_lookup_table(&self, mmu: &MMU, o_flag: AsmRegister8, vpn: &Reg64) -> Result<VirtReg> {
        // self.mmu_inc_counter(m_fo)?;

        let meta = &mmu.r_meta;
        let bi_bit = self.ralloc_();

        c_asm!(self, a, {
            // Lookup tagtable
            {
                a.vpbroadcastd(zmm0, vpn.d)?;
                a.vpcmpeqd(k1, meta.reg.z, zmm0)?;
                a.kmovq(bi_bit.q, k1)?;
                // !!! Important: We need to mask the pi_bit
                // Because of a.test(bi_bit.b, bi_bit.b)
                a.and(bi_bit.q, (1 << mmu.n_bank()) - 1)?;
            }

            // - Set swap_req into pgn
            // - Unset oflag
            {
                a.xor(eax, eax)?;
                a.test(bi_bit.b, bi_bit.b)?;
                a.setz(al)?; // al = Page_NOT_Found? 1 : 0
                a.setnz(cl)?; // cl = Page_Found? 1 : 0

                // al = 0 => Page not foud but it is oblivious
                a.and(al, o_flag)?;

                // o_flag &= Page_Found? 1 : 0
                a.and(o_flag, cl)?;

                // Obliviously write pgn
                a.shl(rax, meta.cbn_req())?;
                a.kmovq(k1, rax)?;
                a.vpbroadcastd(meta.reg.z.k1(), vpn.d)?;
            }
        });
        Ok(bi_bit)
    }

    fn mmu_load_u32a_raw(
        &self,
        mmu: &MMU,
        o_flag: AsmRegister8,
        into: &Reg64,
        vpn: &Reg64,
        didx: &Reg64,
    ) -> Result {
        let bi_bit = self.mmu_lookup_table(mmu, o_flag, vpn)?;
        self.asm_(|a| {
            // Load the page
            // Setup k2
            a.xor(eax, eax)?;
            a.bts(eax, didx.d)?;
            a.kmovq(k2, rax)?;

            // Obliv load
            // TODO: We can use permi2d here
            for (i, reg) in mmu.r_bank.iter().enumerate() {
                a.vpcompressd(zmm0.k2(), reg.z)?;
                a.vmovq(rax, xmm0)?;
                a.bt(bi_bit.q, i as u32)?;
                a.cmovc(into.d, eax)?;
            }

            Ok(())
        });
        Ok(())
    }

    fn mmu_store_u32a_raw(
        &self,
        mmu: &MMU,
        o_flag: AsmRegister8,
        vpn: &Reg64,
        didx: &Reg64,
        val: &Reg64,
    ) -> Result {
        // Lookup tagtable and update o_flag
        let bi_bit = self.mmu_lookup_table(mmu, o_flag, vpn)?;

        // o_flag == 0 => We don't want to write the value
        c_asm!(self, a, {
            a.xor(eax, eax)?;
            a.test(o_flag, o_flag)?;
            a.cmovz(bi_bit.d, eax)?;
        });

        c_asm!(self, a, {
            // Store the value
            let e_mask = Reg64::cx(); //self.ralloc_();
            a.xor(e_mask.d, e_mask.d)?;
            a.bts(e_mask.d, didx.d)?;

            // Obliviously write
            for (i, reg) in mmu.r_bank.iter().enumerate() {
                a.xor(eax, eax)?;
                a.bt(bi_bit.q, i as u32)?;
                a.cmovc(eax, e_mask.d)?;
                a.kmovq(k1, rax)?;
                a.vpbroadcastd(reg.z.k1(), val.d)?;
            }
        });
        Ok(())
    }

    fn mmu_parse_u64_addr(&self, addr: &Reg64) -> Result<(VirtReg, VirtReg)> {
        let vpn = self.ralloc_();
        let qidx = self.ralloc_();
        c_asm!(self, a, {
            a.mov(vpn.d, addr.d)?;
            a.shr(vpn.d, 6)?;
            a.mov(qidx.d, addr.d)?;
            a.shr(qidx.d, 3)?;
            a.and(qidx.d, 0b_111)?; // TODO: Do we need this?
        });
        Ok((vpn, qidx))
    }

    fn mmu_load_u64a_raw(
        &self,
        mmu: &MMU,
        o_flag: AsmRegister8,
        into: &Reg64,
        (vpn, qidx): (&Reg64, &Reg64),
    ) -> Result {
        let bi_bit = self.mmu_lookup_table(mmu, o_flag, vpn)?;

        self.asm_(|a| {
            // Load the page
            // Setup k2
            a.xor(eax, eax)?;
            a.bts(eax, qidx.d)?;
            a.kmovq(k2, rax)?;

            // Obliv load
            // TODO: We can use permi2d here
            for (i, reg) in mmu.r_bank.iter().enumerate() {
                a.vpcompressq(zmm0.k2(), reg.z)?;
                a.vmovq(rax, xmm0)?;
                a.bt(bi_bit.q, i as u32)?;
                a.cmovc(into.q, rax)?;
            }

            Ok(())
        });
        Ok(())
    }

    fn mmu_store_u64a_raw(
        &self,
        mmu: &MMU,
        o_flag: AsmRegister8,
        (vpn, qidx): (&Reg64, &Reg64),
        val: &Reg64,
    ) -> Result {
        // Lookup tagtable and update o_flag
        let bi_bit = self.mmu_lookup_table(mmu, o_flag, vpn)?;

        // o_flag == 0 => We don't want to write the value
        c_asm!(self, a, {
            a.xor(eax, eax)?;
            a.test(o_flag, o_flag)?;
            a.cmovz(bi_bit.d, eax)?;
        });

        c_asm!(self, a, {
            // Store the value
            let e_mask = Reg64::cx(); //self.ralloc_();
            a.xor(e_mask.d, e_mask.d)?;
            a.bts(e_mask.d, qidx.d)?;

            // Obliviously write
            for (i, reg) in mmu.r_bank.iter().enumerate() {
                a.xor(eax, eax)?;
                a.bt(bi_bit.q, i as u32)?;
                a.cmovc(eax, e_mask.d)?;
                a.kmovq(k1, rax)?;
                a.vpbroadcastq(reg.z.k1(), val.q)?;
            }
        });
        Ok(())
    }

    fn mmu_store_u8u(&self, mmu: &MMU, o_flag: AsmRegister8, addr: &Reg64, val: &Reg64) -> Result {
        let (vpn, didx) = self.mmu_parse_u32_addr(addr)?;

        // Lookup tagtable and update o_flag
        let bi_bit = self.mmu_lookup_table(mmu, o_flag, &vpn)?;

        // o_flag == 0 => We don't want to write the value
        c_asm!(self, a, {
            a.xor(eax, eax)?;
            a.test(o_flag, o_flag)?;
            a.cmovz(bi_bit.d, eax)?;
        });

        c_asm!(self, a, {
            // Load the page
            // Setup k1
            a.xor(eax, eax)?;
            a.bts(eax, didx.d)?;
            a.kmovq(k1, rax)?;

            a.mov(ecx, addr.d)?;
            a.and(ecx, 0b_11)?;
            a.shl(ecx, 3)?;

            let tmp = self.ralloc_();

            // Obliv load32-> write8 -> store32
            for (i, reg) in mmu.r_bank.iter().enumerate() {
                a.vpcompressd(zmm0.k1(), reg.z)?;
                a.vmovq(tmp.q, xmm0)?;

                a.mov(eax, tmp.d)?;
                a.rcr(eax, cl)?;
                a.mov(al, val.b)?;
                a.rcl(eax, cl)?;

                a.bt(bi_bit.q, i as u32)?;
                a.cmovc(tmp.d, eax)?;

                a.vpbroadcastd(reg.z.k1(), tmp.d)?;
            }
        });
        Ok(())
    }
}

#[cfg(test)]
mod unit_tests {
    use super::*;

    #[test]
    fn test_mmu_init() -> Result<()> {
        let c = Compiler::new_dbg();
        let mut fo = MMU::new(1, 10, 8, 2, 31, 0)?;
        c.init_mmu(&mut fo)?;
        let mut logger = AsmLogger::new();

        c.log_reg512(&mut logger, "code_meta_reg".to_string(), &fo.r_meta().reg)?;

        c.ret()?;

        let exec = c.create_exec_mem()?;
        let ret = exec.obv_call0(0);
        println!("ret={ret}");

        println!("{}", logger.pretty_logs());
        Ok(())
    }

    #[test]
    fn test_mmu_counter_uses_machine_meta_zmm() -> Result<()> {
        let c = Compiler::new_dbg();
        let fo = MMU::new(1, 10, 8, 2, 31, 3)?;
        let mut dumped_meta = [0_u32; 16];
        let meta = machine_meta_reg();

        c_asm!(c, a, {
            a.vpxorq(meta.z, meta.z, meta.z)?;
        });
        c.mmu_inc_counter(&fo)?;
        c.mmu_inc_counter(&fo)?;
        c.dump_zmm(dumped_meta.as_mut_ptr(), MACHINE_META_ZMM as u32)?;
        c.ret()?;

        let exec = c.create_exec_mem()?;
        let ret = exec.obv_call0(0);
        println!("ret={ret}");

        assert_eq!(dumped_meta[fo.meta_idx() as usize], 2);
        for (idx, value) in dumped_meta.iter().enumerate() {
            if idx != fo.meta_idx() as usize {
                assert_eq!(*value, 0);
            }
        }
        Ok(())
    }

    #[test]
    fn test_size() {
        let n_64pg = 127_u64;
        let sz_exp = (n_64pg * 64 + 1).next_power_of_two().trailing_zeros();
        println!("sz_exp={sz_exp}");
        println!("size={}", 1 << sz_exp);
    }
}
