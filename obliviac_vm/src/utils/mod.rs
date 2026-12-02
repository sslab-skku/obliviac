pub mod disasm;
pub mod dump_utils;
pub mod mem_tester;

// pub mod bench_utils;

pub mod vec_utils;

use anyhow::Result;
use iced_x86::code_asm::CodeAssembler;

use crate::exec_mem::ExecMem;

pub fn init_logger_for_test_dbg() {
    env_logger::Builder::from_default_env()
        .filter_level(log::LevelFilter::Debug)
        .try_init()
        .ok();
}

pub fn assembler() -> CodeAssembler {
    CodeAssembler::new(64).unwrap()
}

pub fn exec_asm_no_args<T>(mut assembler: CodeAssembler, base_addr: u64) -> Result<T> {
    let asm = assembler.assemble(base_addr)?;
    let mut exec_mem = ExecMem::new(2)?;
    exec_mem.write(base_addr as usize, &asm)?;
    let ret = exec_mem.call_no_args::<T>(base_addr as usize);
    Ok(ret)
}

pub trait IntoVec32 {
    fn into_vec32(self) -> Vec<u32>;
}

impl IntoVec32 for Vec<u8> {
    fn into_vec32(self) -> Vec<u32> {
        self.chunks_exact(4)
            .map(|c| u32::from_le_bytes(c.try_into().unwrap()))
            .collect()
    }
}

pub trait DumpVecOld {
    fn dump_vec(&self) -> String;
}

impl DumpVecOld for Vec<u8> {
    fn dump_vec(&self) -> String {
        self.chunks_exact(4)
            .enumerate()
            .map(|(i, c)| {
                let mut s = String::new();
                let u32_val = u32::from_le_bytes(c.try_into().unwrap());
                s.push_str(&format!("[{:>3}] {:03x}: ", i, i * 4));
                s.push_str(&format!("{:>7} | ", u32_val as i32));
                for b in c {
                    s.push_str(&format!("{:02x} ", b));
                }
                s
            })
            .collect::<Vec<String>>()
            .join("\n")
    }
}
