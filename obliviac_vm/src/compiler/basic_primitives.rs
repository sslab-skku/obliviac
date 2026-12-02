use super::*;
use iced_x86::code_asm::{asm_traits::CodeAsmDec, *};
use paste::paste;

type R64 = AsmRegister64;
type R32 = AsmRegister32;
// type R16 = AsmRegister16;
type R8 = AsmRegister8;

macro_rules! impl_unary {
    (@all, $op:ident) => {
        paste! {
            impl_unary!(@b,  $op, R8);
            impl_unary!(@d,  $op, R32);
            impl_unary!(@q,  $op, R64);
        }
    };
    (@$rtype_name:tt, $op:ident, $rtype:ident) => {
        paste! {
            fn [<$op _$rtype_name>](&self, dst: $rtype) -> Result<()> {
                self.asm(|a| a.$op(dst))?;
                Ok(())
            }
        }
    };
}

macro_rules! impl_inst {
    (@$rtype_name:tt, $inst:ident, $ty_op1:ty, $ty_op2:ty) => {
        paste! {
            fn [<$inst _$rtype_name>](&self, op1: $ty_op1, op2: $ty_op2) -> Result<()> {
                self.asm(|a| a.$inst(op1, op2))?;
                Ok(())
            }
        }
    };
}

macro_rules! impl_binary {
    (@all, $prefix:ident, $op:ident) => {
        paste! {
            impl_binary!(@u32, [<$prefix _u32>], $op);
            impl_binary!(@u8, [<$prefix _u8>], $op);
            impl_binary!(@d, [<$prefix _d>], $op);
            impl_binary!(@q, [<$prefix _q>], $op);
            impl_binary!(@b, [<$prefix _b>], $op);
        }
    };
    (@q, $name:ident, $op:ident) => {
        fn $name(&self, dst: R64, src: R64) -> Result<()> {
            self.asm(|a| a.$op(dst, src))?;
            Ok(())
        }
    };
    (@d, $name:ident, $op:ident) => {
        fn $name(&self, dst: R32, src: R32) -> Result<()> {
            self.asm(|a| a.$op(dst, src))?;
            Ok(())
        }
    };
    (@b, $name:ident, $op:ident) => {
        fn $name(&self, dst: R8, src: R8) -> Result<()> {
            self.asm(|a| a.$op(dst, src))?;
            Ok(())
        }
    };
    (@u32, $name:ident, $op:ident) => {
        fn $name(&self, dst: R32, src: u32) -> Result<()> {
            self.asm(|a| a.$op(dst, src))?;
            Ok(())
        }
    };
    (@u8, $name:ident, $op:ident) => {
        fn $name(&self, dst: R8, src: u8) -> Result<()> {
            self.asm(|a| a.$op(dst, src as u32))?;
            Ok(())
        }
    };
}

impl BasicPrimitives for Compiler {}
pub trait BasicPrimitives: CompilerTraits {
    impl_binary!(@all, mov, mov);
    impl_binary!(@all, add, add);
    impl_binary!(@all, sub, sub);
    impl_binary!(@all, and, and);
    impl_binary!(@all, or, or);
    impl_binary!(@all, xor, xor);

    // impl_unary!(@d, dec, R32);
    impl_unary!(@all, dec);
    impl_unary!(@all, inc);
    impl_unary!(@all, not);
}
