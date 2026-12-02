use super::*;
use iced_x86::code_asm::*;

/*
IMPORTANT: It did not save rflags & rax register
- rax is used for temporary storage
 */
pub struct HostContext {
    old_regs: [u64; 16],
}

impl HostContext {
    pub fn new() -> Self {
        Self { old_regs: [0; 16] }
    }

    pub fn reg_seq() -> &'static [AsmRegister64] {
        &[
            /* ax regs */
            rax, rbx, rcx, rdx, rdi, rsi, rbp, rsp, //
            /* r8 ~ r15 */
            r8, r9, r10, r11, r12, r13, r14, r15,
        ]
    }

    pub fn old_regs_addr(&self) -> u64 {
        self.old_regs.as_ptr() as u64
    }
}

impl Default for HostContext {
    fn default() -> Self {
        Self::new()
    }
}

impl ContextSwitchCompilerExt for Compiler {}

pub trait ContextSwitchCompilerExt: CompilerTraits {
    fn save_host_context(&self, ctx: &HostContext) -> Result<()> {
        let regs = HostContext::reg_seq();
        for (i, reg) in regs.iter().enumerate() {
            let offset = i as i32 * 8;
            c_asm!(self, a, {
                a.mov(rax, ctx.old_regs_addr())?;
                a.mov(unsafe { qword_ptr(rax + offset) }, *reg)?;
            });
        }
        Ok(())
    }
    fn restore_host_context(&self, ctx: &HostContext) -> Result<()> {
        let regs = HostContext::reg_seq();
        for (i, reg) in regs.iter().enumerate() {
            let offset = i as i32 * 8;
            c_asm!(self, a, {
                a.mov(rax, ctx.old_regs_addr())?;
                a.mov(*reg, unsafe { qword_ptr(rax + offset) })?;
            });
        }
        Ok(())
    }
}

#[test]
fn test_context_switch() -> Result<()> {
    let c = Compiler::new(CompilerMode::Debug);
    let ctx = HostContext::new();
    c.save_host_context(&ctx).unwrap();
    c_asm!(c, a, {
        a.mov(ebp, 0xffffffff_u32)?;
        a.mov(esp, 0xdeadbeaf_u32)?;
    });
    c.restore_host_context(&ctx).unwrap();
    c.ret()?;

    let exec = c.create_exec_mem().unwrap();
    let ret = exec.obv_call0(0);
    println!("ret: {:?}", ret);
    Ok(())
}
