pub use anyhow::Result;
pub use iced_x86::code_asm::CodeAssembler;

// Expose some registers for convenience
pub use iced_x86::code_asm::k1;
pub use iced_x86::code_asm::{al, ax, cl, cx, eax, ebx, ecx, edx, rax, rbx, rcx, rdx};
pub use iced_x86::code_asm::{xmm0, xmm1, xmm2, xmm3, xmm4 /* xmm5, xmm6, xmm7 */};
pub use iced_x86::code_asm::{ymm0, ymm1, ymm2, ymm3, ymm4 /* ymm5, ymm6, ymm7 */};
pub use iced_x86::code_asm::{zmm0, zmm1, zmm2, zmm3, zmm4 /* zmm5, zmm6, zmm7 */};
pub use iced_x86::IcedError;

pub use crate::exec_mem::{ExecMem, ObvCall};
pub use crate::register::regpool::{RegPool, VReg64};
