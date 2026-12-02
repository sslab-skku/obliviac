use crate::codegen::GetCodeAssembler;

use super::regdefs::*;
use anyhow::{bail, Result};
pub use iced_x86::Register;
use iced_x86::Register::*;
use std::{
    cell::RefCell,
    fmt::{Debug, Display},
    ops::Deref,
    rc::Rc,
};

/// A register pool that maintains a vector of free registers.
#[derive(Clone)]
pub struct RegPool(Rc<RefCell<Vec<Reg64>>>);

impl RegPool {
    const DEFAULT_POOL_REGS: &[Register] = &[
        RDI, RSI, R8, R9, R10, R11, R12, R13, //
            // R14, //
            // R15, //
    ];
    pub fn new(regs: &[Register]) -> Self {
        let regs: Vec<Reg64> = regs
            .iter()
            .copied()
            .map(|r| r.try_into().unwrap())
            .collect();
        Self(Rc::new(RefCell::new(regs)))
    }
    pub fn default_pool() -> Self {
        Self::new(Self::DEFAULT_POOL_REGS)
    }

    /// Allocate a register from the pool.
    /// Returns a `VReg64` guard that will automatically free the register on drop.
    pub fn alloc(&self) -> Result<VReg64> {
        let mut pool = self.0.borrow_mut();
        if let Some(reg) = pool.pop() {
            Ok(VReg64::new(reg, self.clone()))
        } else {
            bail!("no registers available")
        }
    }
    /// Return a register back to the pool.
    fn free(&self, reg: Reg64) {
        self.0.borrow_mut().push(reg);
    }
}

pub struct VReg64 {
    pub reg: Reg64,
    pub pool: RegPool,
}

impl Deref for VReg64 {
    type Target = Reg64;
    fn deref(&self) -> &Self::Target {
        &self.reg
    }
}

impl VReg64 {
    pub fn new(reg: Reg64, pool: RegPool) -> Self {
        let pool = pool.clone();
        Self { reg, pool }
    }
}

impl Drop for VReg64 {
    fn drop(&mut self) {
        self.pool.free(self.reg);
    }
}

impl From<VReg64> for Reg64 {
    fn from(val: VReg64) -> Self {
        val.reg
    }
}

pub trait VReg64AsmExt: GetCodeAssembler {
    fn vreg_dup(&mut self, reg: &VReg64) -> Result<VReg64> {
        let new_reg = reg.pool.clone().alloc()?;
        self.asm().mov(new_reg.reg.q, reg.reg.q)?;
        Ok(new_reg)
    }

    /// Consumes src and moves it to dst
    fn vreg_mov(&mut self, dst: &VReg64, src: VReg64) -> Result<()> {
        self.asm().mov(dst.reg.q, src.reg.q)?;
        Ok(())
    }
}

impl VReg64AsmExt for CodeAssembler {}

// ------------------------------------------------------------------------------------------------
// Display and Debug impls
// ------------------------------------------------------------------------------------------------

impl Display for VReg64 {
    fn fmt(&self, f: &mut core::fmt::Formatter<'_>) -> core::fmt::Result {
        write!(f, "VReg64({:?})", self.reg.reg)
    }
}

impl Debug for RegPool {
    fn fmt(&self, f: &mut core::fmt::Formatter<'_>) -> core::fmt::Result {
        write!(
            f,
            "RegPool({:?})",
            self.0.borrow().iter().map(|r| r.reg).collect::<Vec<_>>()
        )
    }
}

// ------------------------------------------------------------------------------------------------
// Test
// ------------------------------------------------------------------------------------------------
#[test]
fn test_regpool() {
    fn borrow_vreg(vreg: &VReg64) {
        println!("borrow vreg: {}", vreg);
    }
    let pool = RegPool::default_pool();
    println!("pool: {:?}", pool);
    {
        let reg = pool.alloc().unwrap();
        println!();
        println!("->> before alloc: {:?}", pool);
        println!("reg: {}", reg);
        println!();
        println!("->> after alloc: {:?}", pool);
        borrow_vreg(&reg);
        println!("->> after borrow: {:?}", pool);
        println!("drop reg: {}", reg);
    }
    println!("->> after drop: {:?}", pool);
}
