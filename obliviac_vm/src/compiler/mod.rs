pub mod asm_logger;
pub mod avx512_primitives;
pub mod basic_primitives;
pub mod context_switch;
pub mod oblivious_primitives;

use std::cell::RefCell;

pub use asm_logger::*;
pub use avx512_primitives::*;
pub use basic_primitives::*;
pub use oblivious_primitives::*;

use anyhow::Result;
pub use iced_x86::code_asm::{CodeAssembler, CodeLabel};

// Expose some registers for convenience
pub use iced_x86::code_asm::k1;
pub use iced_x86::code_asm::{al, ax, cl, cx, eax, ebx, ecx, edx, rax, rbx, rcx, rdx};
pub use iced_x86::code_asm::{xmm0, xmm1, xmm2, xmm3, xmm4 /* xmm5, xmm6, xmm7 */};
pub use iced_x86::code_asm::{ymm0, ymm1, ymm2, ymm3, ymm4 /* ymm5, ymm6, ymm7 */};
pub use iced_x86::code_asm::{zmm0, zmm1, zmm2, zmm3, zmm4 /* zmm5, zmm6, zmm7 */};
// use iced_x86::IcedError;

pub use crate::exec_mem::{ExecMem, ObvCall};
pub use crate::register::regdefs::*;
pub use crate::register::regpool::*;

pub type VirtReg = VReg64;

pub type AsmResult<T = ()> = std::result::Result<T, IcedError>;

pub type AsmFn = fn(&mut CodeAssembler) -> AsmResult<()>;

pub enum CompilerMode {
    Debug,
    Release,
}

#[macro_export]
macro_rules! c_asm {
    ($c:ident, $a:ident, $($t:tt)*) => {
        $c.asm_(|$a|{ $($t)* Ok(()) } )
    };
}
pub use c_asm;

pub struct Compiler {
    assembler: RefCell<CodeAssembler>,
    reg_pool: RegPool,
    _mode: CompilerMode,
}

pub trait CompilerTraits {
    fn create_label(&self) -> CodeLabel;
    fn ralloc(&self) -> Result<VirtReg>;
    fn ralloc_dup(&self, src: &Reg64) -> Result<VirtReg> {
        let r = self.ralloc()?;
        self.asm(|a| a.mov(r.q, src.q))?;
        Ok(r)
    }
    fn ralloc0(&self) -> Result<VirtReg> {
        let r = self.ralloc()?;
        self.asm(|a| a.xor(r.q, r.q))?;
        Ok(r)
    }

    fn ralloc_u32(&self, val: u32) -> Result<VirtReg> {
        let r = self.ralloc()?;
        self.asm(|a| a.mov(r.d, val))?;
        Ok(r)
    }

    fn ralloc_u64(&self, val: u64) -> Result<VirtReg> {
        let r = self.ralloc()?;
        self.asm(|a| a.mov(r.q, val))?;
        Ok(r)
    }

    fn asm<F>(&self, asm_fn: F) -> Result<()>
    where
        F: FnOnce(&mut CodeAssembler) -> std::result::Result<(), IcedError>;

    fn asm_<F>(&self, asm_fn: F)
    where
        F: FnOnce(&mut CodeAssembler) -> std::result::Result<(), IcedError>,
    {
        self.asm(|a| asm_fn(a)).unwrap();
    }

    fn ralloc_(&self) -> VirtReg {
        self.ralloc().unwrap()
    }

    fn ralloc_u32_(&self, val: u32) -> VirtReg {
        self.ralloc_u32(val).unwrap()
    }

    fn ralloc_u64_(&self, val: u64) -> VirtReg {
        self.ralloc_u64(val).unwrap()
    }

    fn regpool(&self) -> &RegPool;
}

impl CompilerTraits for Compiler {
    fn asm<F>(&self, asm_fn: F) -> Result<()>
    where
        F: FnOnce(&mut CodeAssembler) -> std::result::Result<(), IcedError>,
    {
        asm_fn(&mut self.assembler.borrow_mut())?;
        Ok(())
    }
    fn ralloc(&self) -> Result<VirtReg> {
        self.reg_pool.alloc()
    }
    fn create_label(&self) -> CodeLabel {
        self.assembler.borrow_mut().create_label()
    }
    fn regpool(&self) -> &RegPool {
        &self.reg_pool
    }
}

impl Default for Compiler {
    fn default() -> Self {
        Self::new(CompilerMode::Debug)
    }
}

impl Compiler {
    pub fn new(mode: CompilerMode) -> Self {
        Self {
            assembler: RefCell::new(CodeAssembler::new(64).unwrap()),
            reg_pool: RegPool::default_pool(),
            _mode: mode,
        }
    }

    pub fn new_dbg() -> Self {
        Self::new(CompilerMode::Debug)
    }

    pub fn new_release() -> Self {
        Self::new(CompilerMode::Release)
    }

    pub fn create_exec_mem(&self) -> Result<ExecMem> {
        let asm_size;
        {
            let mut a = self.assembler.borrow_mut();
            asm_size = a.assemble(0)?.len();
        }

        let mut mem = ExecMem::with_capacity(asm_size)?;

        // let code = a.assemble(mem.base_ptr() as u64)?;
        let code = self.compile()?;
        mem.write(0, &code)?;
        Ok(mem)
    }

    pub fn compile(&self) -> Result<Vec<u8>> {
        let mut a = self.assembler.borrow_mut();
        let mut code = a.assemble(0)?;

        match code.last().unwrap() {
            0xC3 => {}
            _ => {
                eprintln!("[WARN]: Last instruction is not a ret!!!");
                eprintln!("[WARN]: Added ret instruction automatically");
                code.push(0xC3);
            }
        }

        Ok(code)
    }

    pub fn ret(&self) -> Result<()> {
        self.asm(|a| a.ret())?;
        Ok(())
    }

    pub fn set_label(&self, label: &mut CodeLabel) -> Result<()> {
        self.assembler.borrow_mut().set_label(label)?;
        Ok(())
    }
}

#[test]
fn test_compiler() -> Result<()> {
    let mut c = Compiler::new_dbg();

    let r = c.ralloc()?;
    c.asm(|a| {
        a.push(r.q)?;
        a.mov(r.d, 0x32_u32)?;
        a.mov(eax, r.d)?;
        a.pop(r.q)?;
        a.ret()
    })?;

    let em = c.create_exec_mem()?;
    let ret = em.obv_call0(0);

    println!("ret = {:x}", ret);

    assert_eq!(ret, 0x32);

    Ok(())
}
