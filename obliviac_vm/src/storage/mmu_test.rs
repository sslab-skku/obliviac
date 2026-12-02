#![cfg(test)]
#![allow(unused)]
use std::hint::black_box;
use std::time::Instant;

use anyhow::bail;
use env_logger::Logger;
use log::info;
use rand::{Rng, SeedableRng};

use crate::compiler::context_switch::{ContextSwitchCompilerExt, HostContext};
use crate::compiler::*;
use crate::prelude::ObvCall;
use crate::register::regdefs::*;
use crate::storage::native_memory::*;
use crate::utils::dump_utils::DumpString;
use anyhow::Result;
use colored::*;

use super::mmu::*;

fn init() {
    env_logger::Builder::from_default_env()
        .filter_level(log::LevelFilter::Debug)
        .try_init()
        .ok();
}

enum FoAccess {
    Read(Reg64, u32),
    Write(u32, Reg64),
}

enum MockFoOpU32 {
    Swap(bool, usize, usize),
    Add(bool, usize, u32),
    Const(bool, usize, u32),
}

fn fo_access_until_success(
    c: &Compiler,
    fo_ram: &mut MMU,
    fo_access: FoAccess,
    use_periodic_swap: bool,
) -> Result<()> {
    let o_flag = c.ralloc()?;
    let mut entry = c.create_label();

    c_asm!(c, a, {
        a.set_label(&mut entry)?;
        a.mov(o_flag.q, 1_u64)?;
    });

    if use_periodic_swap {
        c.mmu_swap_periodic(fo_ram)?;
    } else {
        c.mmu_swap(fo_ram, true)?;
    }

    match fo_access {
        FoAccess::Read(reg, addr) => {
            let r_addr = c.ralloc_u32(addr)?;
            c.mmu_load_u32a(fo_ram, o_flag.b, &reg, &r_addr)?;
        }
        FoAccess::Write(addr, reg) => {
            let r_addr = c.ralloc_u32(addr)?;
            c.mmu_store_u32a(fo_ram, o_flag.b, &r_addr, &reg)?;
        }
    }

    c_asm!(c, a, {
        a.test(o_flag.q, o_flag.q)?;
        unsafe { a.jz(entry)? };
    });

    Ok(())
}

fn fo_load_u32a_nofail(c: &Compiler, o_flag: bool, fo_ram: &mut MMU, addr: u32) -> Result<VirtReg> {
    let ret = c.ralloc_u32(0)?;
    let r_addr = c.ralloc_u32(addr)?;
    let r_o_flag = c.ralloc()?;
    let mut entry = c.create_label();

    c_asm!(c, a, {
        a.set_label(&mut entry)?;
        a.mov(r_o_flag.q, o_flag as u64)?;
    });

    // c.fo_swap(fo_ram, true)?;
    c.mmu_swap_periodic(fo_ram)?;

    c.mmu_load_u32a(fo_ram, r_o_flag.b, &ret, &r_addr)?;

    c_asm!(c, a, {
        a.cmp(r_o_flag.d, o_flag as u32)?;
        unsafe { a.jne(entry)? };
    });

    Ok(ret)
}

fn fo_store_u32a_nofail(
    c: &Compiler,
    o_flag: bool,
    fo_ram: &mut MMU,
    addr: u32,
    val: Reg64,
) -> Result<()> {
    let r_addr = c.ralloc_u32(addr)?;
    let r_o_flag = c.ralloc()?;
    let mut entry = c.create_label();

    c_asm!(c, a, {
        a.set_label(&mut entry)?;
        a.mov(r_o_flag.q, o_flag as u64)?;
    });

    // c.fo_swap(fo_ram, true)?;
    c.mmu_swap_periodic(fo_ram)?;

    c.mmu_store_u32a(fo_ram, r_o_flag.b, &r_addr, &val)?;

    c_asm!(c, a, {
        a.cmp(r_o_flag.d, o_flag as u32)?;
        unsafe { a.jne(entry)? };
    });
    Ok(())
}

#[test]
fn test_load_swap_load() -> Result<()> {
    let c = Compiler::new_dbg();
    let mut logger = AsmLogger::new();

    let n_64pg = 10;

    let mut fo_ram = MMU::new(10, n_64pg, 8, 4, 31, 0)?;

    c.init_mmu(&mut fo_ram)?;

    let addr = 36;

    fo_ram.m_na.as_mut_slice_u8()[addr..addr + 4].copy_from_slice(&0xdeadbeaf_u32.to_le_bytes());

    let o_flag = c.ralloc_u32(1)?;

    let r_addr = c.ralloc_u32(addr as u32)?;
    let r_data = c.ralloc_u32(0)?;

    let log_meta = |logger: &mut AsmLogger, msg: &str| {
        c.log_reg512(logger, format!("32:x meta {msg}"), &fo_ram.r_meta().reg)
            .unwrap();
    };

    log_meta(&mut logger, "before load");
    c.mmu_load_u32a(&fo_ram, o_flag.b, &r_data, &r_addr)?;
    log_meta(&mut logger, "after load");

    log_meta(&mut logger, "before swap");
    c.mmu_swap(&fo_ram, true)?;
    log_meta(&mut logger, "after swap");

    c.mov_u32(o_flag.d, 1)?;
    c.mmu_load_u32a(&fo_ram, o_flag.b, &r_data, &r_addr)?;

    c.mov_d(eax, r_data.d)?;

    c.ret()?;

    let exec = c.create_exec_mem()?;
    let ret = exec.obv_call0(0);

    println!("ret = {:x}", ret);
    println!("{}", logger.pretty_logs());

    assert_eq!(ret, 0xdeadbeaf);

    Ok(())
}

#[test]
fn t_fo_store() -> Result<()> {
    let c = Compiler::new_dbg();
    let mut logger = AsmLogger::new();
    let n_64pg = 10;
    let addr = 36;

    let mut fo_ram = MMU::new(10, n_64pg, 8, 4, 31, 0)?;
    c.init_mmu(&mut fo_ram)?;

    {
        let r_addr = c.ralloc_u32(addr)?;
        let r_reg = c.ralloc_u32(0xdeadbeaf)?;
        fo_access_until_success(&c, &mut fo_ram, FoAccess::Write(addr, r_reg.reg), false)?;
        c.mmu_write_back_all(&fo_ram)?;
        c.ret()?;
    }

    let exec = c.create_exec_mem()?;
    let ret = exec.obv_call0(0);

    let m_na = fo_ram.m_na.as_slice_u8().to_vec();

    println!("{}", fo_ram.m_na.as_slice_u8().to_vec().to_dump_string());

    println!("ret = {:x}", ret);

    Ok(())
}

#[derive(Debug, Clone, Copy)]
struct GenMockOpts {
    n_ops: usize,
    max_addr: usize,
    has_obliv: bool,
    no_const: bool,
    near_max: i32,
}

fn gen_mock_ops(
    GenMockOpts {
        n_ops,
        max_addr,
        has_obliv,
        no_const,
        near_max,
    }: GenMockOpts,
) -> Vec<MockFoOpU32> {
    let mut rng = rand::rngs::SmallRng::from_rng(&mut rand::rng());
    let mut last_idx = max_addr as i32 / 2;
    (0..n_ops)
        .map(|_| {
            let max_idx = max_addr / 4;
            let off = rng.random_range(-near_max..near_max);
            let idx = ((last_idx + off) % max_idx as i32).unsigned_abs() as usize;
            let idx2 = ((last_idx + off) % max_idx as i32).unsigned_abs() as usize;
            last_idx = idx as i32;

            let val = rng.random::<u32>();

            let o_flag: bool = if has_obliv { rng.random() } else { true };

            if no_const {
                match rng.random_range(0..2) {
                    0 => MockFoOpU32::Swap(o_flag, idx, idx2),
                    1 => MockFoOpU32::Add(o_flag, idx, val),
                    _ => unreachable!(),
                }
            } else {
                match rng.random_range(0..3) {
                    0 => MockFoOpU32::Swap(o_flag, idx, idx2),
                    1 => MockFoOpU32::Add(o_flag, idx, val),
                    2 => MockFoOpU32::Const(o_flag, idx, val),
                    _ => unreachable!(),
                }
            }
        })
        .collect::<Vec<_>>()
}

fn mocks_ops_const_spread_137(n: u32, max_addr: usize) -> Vec<MockFoOpU32> {
    (0_usize..n as usize)
        .map(|i| {
            let idx = (i * 137) % (max_addr / 4);
            MockFoOpU32::Const(true, idx, idx as u32)
        })
        .collect::<Vec<_>>()
}

#[derive(Debug, Clone, Copy)]
pub struct FoFuzzCfg {
    n_64pg: usize,
    n_bank: usize,
    freq: u32,
}

impl Default for FoFuzzCfg {
    fn default() -> Self {
        Self {
            n_64pg: 16,
            n_bank: 4,
            freq: 10,
        }
    }
}

fn create_fo_fuzz(
    FoFuzzCfg {
        n_64pg,
        n_bank,
        freq,
    }: FoFuzzCfg,
) -> Result<(Compiler, MMU, Vec<u32>, Box<AsmLogger>)> {
    let mem_size = n_64pg * 64;

    let c = Compiler::new_dbg();
    let mut logger = Box::new(AsmLogger::new());

    let mut fo_ram = MMU::new(freq, n_64pg, 8, n_bank, 31, 0)?;
    c.init_mmu(&mut fo_ram)?;

    let mock_mem = vec![0_u32; mem_size / 4];

    Ok((c, fo_ram, mock_mem, logger))
}

fn check_fo_ram(fo_ram: &MMU, mock_mem: &[u32]) -> Result<()> {
    let m_na = fo_ram.m_na.as_slice_u8().to_vec();

    // println!("{}", fo_ram.m_na.as_slice_u8().to_vec().to_dump_string());

    let m_na_u32 = m_na
        .chunks_exact(4)
        .map(|c| u32::from_le_bytes(c.try_into().unwrap()))
        .collect::<Vec<_>>();

    let zip_iter = m_na_u32.iter().zip(mock_mem.iter());

    for (i, (res, exp)) in zip_iter.enumerate() {
        if res != exp {
            eprintln!("---------- Failed -------------");
            eprintln!(
                "at index {}(addr= {}), res = {:x}, expected {:x}\n",
                i,
                i * 4,
                res,
                exp
            );
            let pad = 5;
            let i_start = ((i as i32 - pad) * 4).max(0) as usize;
            let i_end = ((i as i32 + pad) * 4).min(m_na.len() as i32) as usize;
            eprintln!(
                "{}",
                fo_ram.m_na.as_slice_u8()[i_start..i_end]
                    .to_vec()
                    .to_dump_string()
            );
            eprintln!("--------------------------------");
            bail!(
                "Failed at index {i}(addr= {}), res = {res:x}, expected {exp:x}\n",
                i * 4,
            );
        }
    }

    Ok(())
}

fn process_mock_ops(
    c: &Compiler,
    fo_ram: &mut MMU,
    mock_mem: &mut [u32],
    mock_ops: Vec<MockFoOpU32>,
) -> Result<()> {
    let m = mock_mem;
    for op in mock_ops {
        match op {
            MockFoOpU32::Swap(o_flag, idx, idx2) => {
                if o_flag {
                    m.swap(idx, idx2);
                }
                let addr = idx as u32 * 4;
                let addr2 = idx2 as u32 * 4;
                let r_tmp = fo_load_u32a_nofail(c, o_flag, fo_ram, addr)?;
                let r_tmp2 = fo_load_u32a_nofail(c, o_flag, fo_ram, addr2)?;
                fo_store_u32a_nofail(c, o_flag, fo_ram, addr2, r_tmp.reg)?;
                fo_store_u32a_nofail(c, o_flag, fo_ram, addr, r_tmp2.reg)?;
            }
            MockFoOpU32::Add(o_flag, idx, val) => {
                if o_flag {
                    m[idx] = m[idx].overflowing_add(val).0;
                }
                let addr = idx as u32 * 4;
                let r_tmp = fo_load_u32a_nofail(c, o_flag, fo_ram, addr)?;
                c.add_u32(r_tmp.d, val)?;
                fo_store_u32a_nofail(c, o_flag, fo_ram, addr, r_tmp.reg)?;
            }
            MockFoOpU32::Const(o_flag, idx, val) => {
                if o_flag {
                    m[idx] = val;
                }
                let addr = idx as u32 * 4;
                let r_val = c.ralloc_u32(val)?;
                fo_store_u32a_nofail(c, o_flag, fo_ram, addr, r_val.reg)?;
            }
        }
    }
    c.mmu_write_back_all(fo_ram)?;
    Ok(())
}

#[test]
fn fo_fuzz_var_n_64pg_x_n_bank() -> Result<()> {
    env_logger::Builder::from_default_env()
        .filter_level(log::LevelFilter::Debug)
        .try_init()?;
    let mut exec_mem = ExecMem::new(1 << 19)?;

    let n_pgs = 
    ((1..=1).step_by(1))
    // ((1..=32).step_by(1))
        // .chain((32..=100).step_by(10))
        // .chain((100..=1000).step_by(100))
        // .chain((1000..=4000).step_by(1000))
        // .chain((4000..=10000).step_by(4000))
        // .chain((10000..=100000).step_by(8000))
        // ...
        ;

    // let n_banks = [2, 4, 8, 16];
    let n_banks = [2, 4, 8];

    let n_ops = 1000;

    for n_64pg in n_pgs {
        for n_bank in n_banks {
            let cfg = FoFuzzCfg {
                n_64pg,
                n_bank,
                freq: 10,
            };
            let (c, mut fo_ram, mut mock_mem, mut logger) = create_fo_fuzz(cfg)?;
            let host_ctx = HostContext::new();

            c.save_host_context(&host_ctx)?;

            let mut max_addr = n_64pg * 64;
            if max_addr / 4 > n_ops / 4 {
                max_addr = n_ops / 2;
            }

            let mock_opts = GenMockOpts {
                n_ops,
                max_addr,
                has_obliv: true,
                no_const: true,
                near_max: 1000,
            };
            let mock_ops = gen_mock_ops(mock_opts);
            process_mock_ops(&c, &mut fo_ram, &mut mock_mem, mock_ops)?;

            c.restore_host_context(&host_ctx)?;
            c.ret();

            let code = c.compile()?;
            exec_mem.write(0, code.as_slice())?;
            // info!("Compiled, running...");
            let ret = exec_mem.obv_call0(0);

            let res = check_fo_ram(&fo_ram, &mock_mem);

            let info_msg = format!("n_64pg = {n_64pg}, n_bank = {n_bank}");
            match res {
                Ok(_) => {
                    let msg = format!("[O] Success, {}", info_msg);
                    info!("{}", msg.bold().green());
                }
                Err(e) => {
                    let msg = format!("[X] Failed, {}", info_msg);
                    info!("{}", msg.bold().red());
                }
            }
        }
    }

    println!("ok");
    Ok(())
}

#[test]
fn fo_test_sweep() -> Result<()> {
    env_logger::Builder::from_default_env()
        .filter_level(log::LevelFilter::Debug)
        .try_init()?;
    let mut exec_mem = ExecMem::new(1 << 19)?;

    let n_pgs = ((1..=32).step_by(1))
        .chain((32..=100).step_by(10))
        .chain((100..=1000).step_by(100))
        .chain((1000..=4000).step_by(1000))
        .chain((4000..=10000).step_by(4000))
        .chain((10000..=100000).step_by(8000));

    // let n_banks = [2, 4, 8, 16];
    let n_banks = [2, 4, 8];

    let n_ops = 1000;

    for n_64pg in n_pgs {
        for n_bank in n_banks {
            let cfg = FoFuzzCfg {
                n_64pg,
                n_bank,
                freq: 1,
            };
            let (c, mut fo_ram, mut mock_mem, mut logger) = create_fo_fuzz(cfg)?;
            let mut max_addr = n_64pg * 64;

            let mock_ops = mocks_ops_const_spread_137(n_ops, max_addr.min(n_ops as usize * 4));
            process_mock_ops(&c, &mut fo_ram, &mut mock_mem, mock_ops)?;
            c.ret();

            let code = c.compile()?;
            exec_mem.write(0, code.as_slice())?;
            info!("Compiled, running...");
            let ret = exec_mem.obv_call0(0);

            let res = check_fo_ram(&fo_ram, &mock_mem);

            let info_msg = format!("n_64pg = {n_64pg}, n_bank = {n_bank}");
            match res {
                Ok(_) => {
                    let msg = format!("[O] Success, {}", info_msg);
                    info!("{}", msg.bold().green());
                }
                Err(e) => {
                    let msg = format!("[X] Failed, {}", info_msg);
                    info!("{}", msg.bold().red());
                }
            }
        }
    }
    Ok(())
}
