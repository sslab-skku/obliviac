// use anyhow::{bail, Result};
// use iced_x86::code_asm::asm_traits::CodeAsmKmovq;
// use iced_x86::code_asm::CodeAssembler;
// use iced_x86::code_asm::*;

// // use crate::wasm_rt::WasmVMState;

fn main() {}

// // pub struct GenAsm<'a> {
// //     pub rt: &'a mut WasmVMState,
// //     pub a: CodeAssembler,
// // }
// // impl<'a> GenAsm<'a> {
// //     pub fn new(rt: &'a mut WasmVMState) -> Self {
// //         Self {
// //             rt,
// //             a: CodeAssembler::new(64).unwrap(),
// //         }
// //     }
// // }

// /* SysV ABI Note:
// rdi (1), rsi (2), rdx (3), rcx (4), r8 (5), r9 (6): 1st to 6th arguments (caller-saved)
// r10 : Used to pass 4th argument in syscall (Linux)
// */
// #[repr(u8, align(1))]
// #[derive(Debug, Clone, Copy)]
// pub enum Uop {
//     Nop,
//     Err,
//     Add,
//     Mul,
//     Cmp,
//     Jmp,
//     Mov,
//     Ret,
// }

// pub struct MicroISA {
//     pub opcode: Uop,
// }

// // trait GenAsmPrimitivies<'a>{

// // }

// // const R32_PRED: AsmRegister32 = r10d;
// /* Our Execution Model Register Usage
//  */
// #[allow(non_snake_case)]
// pub struct UnexAsmPrinter<'a> {
//     pub assembler: &'a mut CodeAssembler,
//     pub P_SLOT: u64,
//     pub P_DATA: u64,
//     pub P_GLOBAL: u64,
//     pub P_CODE: u64,
// }

// #[allow(non_snake_case)]
// pub struct PreservedRegs {
//     pub SP: AsmRegister64,
//     pub OP_PRED: AsmRegister8,
//     // pub SBP: AsmRegister64,
//     pub IP_OP: AsmRegister64,
//     pub IP_IMM: AsmRegister64,
//     pub Q_DUMMY: AsmRegister64,
//     pub D_DUMMY: AsmRegister32,
// }

// impl Default for PreservedRegs {
//     fn default() -> Self {
//         PreservedRegs {
//             OP_PRED: r9b,
//             SP: r10,
//             // SBP: r13,
//             IP_OP: r11,
//             IP_IMM: r12,

//             Q_DUMMY: r15,
//             D_DUMMY: r15d,
//         }
//     }
// }

// // trait Register<T> {
// //     fn SP(&self) -> T;
// //     fn PC(&self) -> T;
// // }

// #[allow(non_snake_case)]
// impl<'a> UnexAsmPrinter<'a> {
//     pub fn registers() -> PreservedRegs {
//         PreservedRegs::default()
//     }

//     pub fn a(&mut self) -> &mut CodeAssembler {
//         &mut self.assembler
//     }

//     pub fn uasm_next_uop(&mut self, op0: AsmRegister8) -> Result<&mut Self> {
//         let (r, a) = (Self::registers(), &mut self.assembler);

//         // We can not use SLOT_P directly since it is 64-bit pointer
//         // TODO: Using `rax` as a temp register might not be a good idea
//         // Need to generalize this
//         // However, this code will be replaced by uStorage operation
//         a.mov(rax, self.P_CODE)?;
//         a.mov(op0, byte_ptr(rax + r.IP_OP))?;
//         a.add(r.IP_OP, 1)?;

//         Ok(self)
//     }

//     pub fn uasm_push32(&mut self, op0: AsmRegister32) -> Result<&mut Self> {
//         let (r, a) = (Self::registers(), &mut self.assembler);

//         // TODO: Same as `uasm_next_uop`
//         a.mov(rax, self.P_SLOT)?;
//         a.mov(dword_ptr(rax + r.SP), op0)?;

//         a.add(r.SP, 4)?;

//         Ok(self)
//     }

//     pub fn uasm_pop32(&mut self, op0: AsmRegister32) -> Result<&mut Self> {
//         let (r, a) = (Self::registers(), &mut self.assembler);

//         a.sub(r.SP, 4)?;

//         // TODO: Same as `uasm_next_uop`
//         a.mov(rax, self.P_SLOT)?;
//         a.mov(op0, dword_ptr(rax + r.SP))?;

//         Ok(self)
//     }

//     pub fn uasm_store32(&mut self, op0: AsmRegister32, op1: AsmRegister32) -> Result<&mut Self> {
//         let (r, a) = (Self::registers(), &mut self.assembler);

//         a.mov(dword_ptr(self.P_DATA + r.SP * 4), op0)?;

//         Ok(self)
//     }

//     pub fn uop_add_u32(
//         &mut self,
//         pred: AsmRegister8,
//         dst: AsmRegister32,
//         src0: AsmRegister32,
//         src1: AsmRegister32,
//     ) -> Result<&mut Self> {
//         let (r, a) = (Self::registers(), &mut self.assembler);

//         if r.D_DUMMY == src0 || r.D_DUMMY == src1 || r.D_DUMMY == dst {
//             bail!("r.D_DUMMY is already used");
//         }

//         a.mov(r.D_DUMMY, src0)?;
//         a.add(r.D_DUMMY, src1)?;
//         a.cmp(pred, Uop::Add as u32)?;
//         a.cmove(dst, r.D_DUMMY)?;

//         Ok(self)
//     }

//     pub fn uop_mul_u32(
//         &mut self,
//         pred: AsmRegister8,
//         dst: AsmRegister32,
//         src0: AsmRegister32,
//         src1: AsmRegister32,
//     ) -> Result<&mut Self> {
//         let (r, a) = (Self::registers(), &mut self.assembler);

//         if r.D_DUMMY == src0 || r.D_DUMMY == src1 || r.D_DUMMY == dst {
//             bail!("r.D_DUMMY is already used");
//         }

//         a.mov(eax, src0)?;
//         a.mov(r.D_DUMMY, src1)?;
//         // At this point, the result is stored in RDX:RAX
//         a.mul(r.D_DUMMY)?;
//         a.cmp(pred, Uop::Mul as u32)?;
//         a.cmove(dst, eax)?;

//         Ok(self)
//     }
// }
// #[cfg(test)]
// mod test_asm_printer {
//     use std::io::Bytes;

//     use crate::exec_pages::ExecPages;

//     use super::*;

//     #[test]
//     fn test_simple_add_program() -> Result<()> {
//         let mut exec_mem = ExecPages::new_with_page_num(1)?;

//         let mut slot = [0_u32; 800];

//         slot[0] = 3; //  50*3 = 150
//         slot[1] = 20; // 30+20 = 50
//         slot[2] = 14; // 14+16 = 30
//         slot[3] = 16;
//         slot[4] = 4000;
//         slot[5] = 99999;
//         // slot.resize(1000, 0);

//         let mut data = vec![10, 20];
//         data.resize(1000, 0);

//         let mut code: [Uop; 1000] = [Uop::Nop; 1000];
//         code[0] = Uop::Add;
//         code[1] = Uop::Add;
//         code[2] = Uop::Mul;
//         code[3] = Uop::Mul;
//         code[8] = Uop::Add;
//         // code.resize(1000, Uop::Nop);

//         let mut global = vec![0];
//         global.resize(1000, 0);
//         let mut p = UnexAsmPrinter {
//             assembler: &mut CodeAssembler::new(64)?,
//             P_SLOT: slot.as_ptr() as u64,
//             P_DATA: data.as_ptr() as u64,
//             P_GLOBAL: global.as_ptr() as u64,
//             P_CODE: code.as_ptr() as u64,
//         };

//         let r = UnexAsmPrinter::registers();

//         {
//             let a = &mut p.a();
//             a.mov(r.IP_OP, 0x0_u64)?;
//             a.mov(r.SP, 0x0_u64)?;

//             // We have manually setuped the slot memory
//             a.mov(r.SP, 0x4_u64 * 4)?;
//         }

//         dbg!(&slot[0..10]);

//         // Execute Stack Machine !
//         for _i in 0..3 {
//             // Pop values that might used in the next op
//             p.uasm_pop32(r12d)?;
//             p.uasm_pop32(r13d)?;

//             // Next Op should be 'add'
//             p.uasm_next_uop(r.OP_PRED)?;

//             // Obliv Add
//             p.uop_add_u32(r.OP_PRED, r14d, r12d, r13d)?;

//             // Obliv Mul
//             p.uop_mul_u32(r.OP_PRED, r14d, r12d, r13d)?;

//             p.uasm_push32(r14d)?;
//         }

//         p.a().mov(rax, 0x0_u64)?;
//         p.uasm_pop32(eax)?;
//         p.a().ret()?;

//         const ENTRY_OFFSET: usize = 0;
//         let asm = p.a().assemble(0)?;
//         exec_mem.write(ENTRY_OFFSET, &asm)?;

//         let ret = exec_mem.call_no_args::<u32>(ENTRY_OFFSET);
//         println!("ret: 0x{:x} slot[0]: 0x{:x}", ret, slot[0]);
//         println!("ret: 0x{:x} slot[1]: 0x{:x}", ret, slot[2]);
//         dbg!(&slot[0..10]);
//         assert_eq!(ret, 150);

//         // panic!("Just an example");
//         Ok(())
//     }
// }

// impl<'a> GenAsm<'a> {
//     pub fn obliv_asm(&mut self, op_pred: Uop) -> Result<()> {
//         const R_SP: AsmRegister64 = rdi;
//         const R_PC: AsmRegister64 = rsi;
//         const R_DUMMY: AsmRegister64 = r11;
//         const D_DUMMY: AsmRegister32 = r11d;
//         const D_OP1: AsmRegister32 = r12d;
//         const D_OP2: AsmRegister32 = r13d;
//         const D_PRED: AsmRegister32 = r10d;
//         const D_RESULT: AsmRegister32 = r14d;
//         let a = &mut self.a;
//         let rt = &mut self.rt;
//         // self.next_op(a, rt)?;

//         // Read opcode
//         let opcode = rt.code_mem[rt.pc];
//         rt.pc += 1;

//         a.mov(D_PRED, opcode as u32)?;
//         a.mov(D_PRED, op_pred as u32)?;
//         a.mov(R_SP, rt.slot_mem.as_ptr() as u64)?;

//         a.mov(D_OP1, dword_ptr(R_SP))?;
//         a.mov(D_OP2, dword_ptr(R_SP - 4))?;

//         // ADD Unsigned
//         a.mov(D_DUMMY, D_OP1)?;
//         a.add(D_DUMMY, D_OP2)?;
//         a.cmp(D_PRED, Uop::Add as u32)?;
//         a.cmove(D_RESULT, D_DUMMY)?;

//         // Mul Unsigned
//         a.mov(eax, D_OP1)?;
//         a.mov(D_DUMMY, D_OP2)?;
//         a.mul(D_DUMMY)?;
//         a.cmp(D_PRED, Uop::Mul as u32)?;
//         a.cmove(D_RESULT, D_DUMMY)?;

//         // CMP
//         a.mov(D_DUMMY, D_OP1)?;
//         a.cmp(D_DUMMY, D_OP2)?;
//         // a.cmp(D_PRED, OpPred::Cmp as u32)?;
//         // a.cmove(D_RESULT, D_DUMMY)?;

//         a.mov(dword_ptr(R_SP - 4), D_RESULT)?;

//         a.mov(rax, 0b0000_0001u64)?;
//         a.kmovq(k1, rax)?;

//         a.vmovdqu64(zmm0.k1().z(), zmm4)?;

//         a.kshiftlq(k1, k1, 1)?;
//         a.vmovdqu64(zmm0.k1().z(), zmm4)?;

//         a.kshiftlq(k1, k1, 1)?;

//         // a.cmp(self)
//         // a.add()

//         // CMP

//         // JMP

//         // MOV

//         // RET

//         Ok(())
//     }

//     fn local_get(&mut self, index: u32) -> Result<()> {
//         let (a, rt) = (&mut self.a, &mut self.rt);
//         a.mov(rax, rt.slot_mem.as_ptr() as u64)?;
//         a.mov(rax, dword_ptr(rax + 4 * index))?;
//         a.ret()?;

//         Ok(())
//     }
//     fn load32_s(&mut self, addr: u32) -> Result<()> {
//         let (a, rt) = (&mut self.a, &mut self.rt);
//         // a.mov(rax, rt.mem.as_ptr() as u64)?;
//         // a.mov(rax, dword_ptr(rax + 4 * rdi))?;
//         // a.ret()?;

//         // *sp -= 4;
//         // stack[*sp] = (val as u8) as u8;
//         // *pc += 1;

//         Ok(())
//     }
//     // fn load32_u(&self, value: u32) -> Re
//     // fn store32(&self, value: u32) -> Result<()>;
//     // fn add(&self, value: u32) -> Result<()>;
//     // fn sub(&self, value: u32) -> Result<()>;
//     // fn mul(&self, value: u32) -> Result<()>;
//     // fn div(&self, value: u32) -> Result<()>;
// }

// #[cfg(test)]
// mod tests {
//     use anyhow::Result;
//     use iced_x86::code_asm::*;

//     use crate::ducktapes::disasm::disasm_to_intel;
//     use crate::exec_pages::ExecPages;

//     #[test]
//     fn test_add() -> Result<()> {
//         let mut exec_mem = ExecPages::new_with_page_num(1)?;
//         let mut a = CodeAssembler::new(64)?;

//         a.push(10)?;
//         a.push(20)?;
//         a.mov(rax, 0x0u64)?;
//         a.pop(rax)?;
//         a.pop(rcx)?;
//         a.add(rax, rcx)?;
//         a.ret()?;

//         let asm = a.assemble(0x0)?;

//         println!("\nDisassembly:");
//         println!("{}", disasm_to_intel(&asm, 0));

//         exec_mem.write(0, &asm)?;
//         let ret = exec_mem.call_no_args::<u64>(0);
//         assert_eq!(ret, 30);

//         Ok(())
//     }
// }
