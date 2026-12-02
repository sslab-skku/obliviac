use anyhow::Result;
use iced_x86::code_asm::*;

use crate::register::regpool::{RegPool, VReg64};

pub trait CodeGen {
    fn refs(&mut self) -> (&mut CodeAssembler, RegPool) {
        let pool = self.pool().clone();
        (self.asm(), pool)
    }
    // fn asm(&mut self) -> &mut CodeAssembler;
    fn asm(&mut self) -> &mut CodeAssembler;
    fn pool(&self) -> &RegPool;
    fn ralloc(&self) -> Result<VReg64> {
        self.pool().alloc()
    }
    fn ralloc0(&mut self) -> Result<VReg64> {
        let r = self.ralloc()?;
        self.asm().xor(r.q, r.q)?;
        Ok(r)
    }
}

pub trait CodeAssemblerExt {
    fn o_cdqe(&mut self, cond_bit: &VReg64, src: &VReg64) -> Result<()>;
}

impl CodeAssemblerExt for CodeAssembler {
    fn o_cdqe(&mut self, cond_bit: &VReg64, src: &VReg64) -> Result<()> {
        self.mov(eax, src.d)?;
        self.cdqe()?;
        self.test(cond_bit.q, cond_bit.q)?;
        self.cmovnz(src.q, rax)?;
        Ok(())
    }
}

pub struct TestCodeGen {
    pub a: CodeAssembler,
    reg_pool: RegPool,
}

impl TestCodeGen {
    pub fn new() -> Self {
        Self {
            // asm: Rc::new(RefCell::new(CodeAssembler::new(64).unwrap())),
            a: CodeAssembler::new(64).unwrap(),
            reg_pool: RegPool::default_pool(),
        }
    }
}

impl CodeGen for TestCodeGen {
    fn asm(&mut self) -> &mut CodeAssembler {
        &mut self.a
    }
    fn pool(&self) -> &RegPool {
        &self.reg_pool
    }
}

impl Default for TestCodeGen {
    fn default() -> Self {
        Self::new()
    }
}

pub trait GetCodeAssembler {
    fn asm(&mut self) -> &mut CodeAssembler;
}

impl GetCodeAssembler for CodeAssembler {
    fn asm(&mut self) -> &mut CodeAssembler {
        self
    }
}

impl GetCodeAssembler for TestCodeGen {
    fn asm(&mut self) -> &mut CodeAssembler {
        &mut self.a
    }
}
