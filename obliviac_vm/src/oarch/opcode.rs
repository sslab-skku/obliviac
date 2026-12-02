#![allow(non_snake_case)]
#![allow(clippy::unusual_byte_groupings)]

use num_derive::FromPrimitive;
use serde::{Deserialize, Serialize};
use strum_macros::{EnumIter, EnumString};

pub mod StateRegisters {
    // 32bit Registers (State) stored in AVX512 register
    // Each values are stored in zmm7(xmm7), 32bit x 16

    // xmm7: 4 x 32bit
    // Frequently accessed registers
    pub const X0: u8 = 0; // Always zero
    pub const X1: u8 = 1; // Used for return value and mul/div/rem/load temp
    pub const BP: u8 = 2;
    pub const SP: u8 = 3;

    // ymm7[4:7]
    // Used for mul/div/rem
    pub const D0: u8 = 4;
    pub const D1: u8 = 5;
    pub const D2: u8 = 6;
    pub const D3: u8 = 7;
}

use StateRegisters as VSR;

/*
Representful OpCode
 - Self-Descriptive Opcode
 - Representative Opcode
 - Embedded-Logic
 - Self-Representative Opcode
*/

#[allow(non_camel_case_types, non_upper_case_globals, clippy::identity_op)]
#[rustfmt::skip]
pub mod OpFlags {
    // pub const PUSH1 : u8 = 1 << 4;
    // pub const POP1  : u8 = 1 << 5;
    // pub const POP2  : u8 = 1 << 6;
    // pub const POP_FIELD : u8 = POP1 | POP2;

    // pub const OP_
    pub const OP__MASK    : u8 = 0b_1_111__0000;
    pub const OP_OTHERS   : u8 = 0b_0_000__0000;
    pub const OP_CTRL     : u8 = 0b_0_001__0000;
    pub const OP_UNARY    : u8 = 0b_0_010__0000;
    pub const OP_BINARY   : u8 = 0b_0_011__0000;
    pub const OP_STORE    : u8 = 0b_0_100__0000;
    pub const OP_LOAD     : u8 = 0b_0_101__0000;
    pub const OP_STACK    : u8 = 0b_0_110__0000;
    pub const OP_UNUSED   : u8 = 0b_0_111__0000;
    pub const OP_COMPARE  : u8 = 0b_1_000__0000;

    pub const OP_STACK__MASK    : u8 = OP__MASK | 0b_1__000;
    pub const OP_STACK_LOCAL    : u8 = OP_STACK | 0b_1__000;

    pub const OP_LOAD__MASK     : u8 = OP__MASK | 0b_111__0;
    pub const OP_LOAD_32        : u8 = OP_LOAD  | 0b_100__0;
    pub const OP_LOAD_16        : u8 = OP_LOAD  | 0b_010__0;
    pub const OP_LOAD_8         : u8 = OP_LOAD  | 0b_001__0;

    pub const OP_CTRL__MASK    : u8 = OP__MASK | 0b_1__000;
    pub const OP_CTRL_JMPGRP   : u8 = OP_CTRL  | 0b_0__000;
    pub const OP_CTRL_CALLRET  : u8 = OP_CTRL  | 0b_1__000;

    pub const OP_BINARY__MASK   : u8 = OP__MASK  | 0b_1__000;
    pub const OP_BINARY_ARITH   : u8 = OP_BINARY | 0b_0__000;
    pub const OP_BINARY_BITWISE : u8 = OP_BINARY | 0b_1__000;

    pub const OP_BINARY_ARITH__MASK        : u8 = OP_BINARY__MASK | 0b_1__00;
    pub const OP_BINARY_ARITH_ADDSUBMUL    : u8 = OP_BINARY_ARITH | 0b_0__00;
    pub const OP_BINARY_ARITH_DIVREM       : u8 = OP_BINARY_ARITH | 0b_1__00;
}

pub use strum::IntoEnumIterator;
use OpFlags::*;

#[allow(non_camel_case_types, clippy::identity_op)]
#[rustfmt::skip]
#[derive(Debug, FromPrimitive, EnumString, EnumIter, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[repr(u8)]
/// OpCode
pub enum OpCode {
    NULL = 0x00,

    NOP  = OP_OTHERS | 0b1000,
    EXIT = OP_OTHERS | 0b1100,



    // ------------------[ Control ]----------------------
    // JMP: (... addr) -> (...)
    // JIF: (... cond addr) -> (...)
    // CALL: (... addr) -> (...)
    // RET: (...) -> (...)
    // ---------------------------------------------------
    // !! Corresponding Implementations are hard-coded
    // Review related implementations before changing these
    JMP  = OP_CTRL_JMPGRP | 0b000,
    JZ   = OP_CTRL_JMPGRP | 0b010,
    JIF  = OP_CTRL_JMPGRP | 0b011,
    CALL = OP_CTRL_CALLRET | 0b000,
    RET  = OP_CTRL_CALLRET | 0b001,



    // ---------------------------------------------------
    // CONST{32,16,8} <imm32/16/8>: (...) -> (... u32)
    // ---------------------------------------------------
    CONST   = OP_STACK | 0b100, // 0x4
    CONST16 = OP_STACK | 0b010, // 0x2
    CONST8  = OP_STACK | 0b001, // 0x1
    DUP     = OP_STACK | 0b110, // 0x6


    // SEEK_SP <offset_s8>: (..) -> (..)
    SEEK_SP = OP_STACK | 0x05,



    // -----------------[ Local ]-------------------------
    // LOCAL_GET <idx_s8> : (...) -> (... data)
    // LOCAL_SET <idx_s8> : (... data) -> (...)
    // LOCAL_TEE <idx_s8> : (... data) -> (... data)
    // ---------------------------------------------------
    LOCAL_GET  = OP_STACK_LOCAL | 0b001,
    LOCAL_SET  = OP_STACK_LOCAL | 0b010,
    LOCAL_TEE  = OP_STACK_LOCAL | 0b011,



    // ---------------[ Load/Store ]----------------------
    // LOAD{32,16,8}: (... addr) -> (... data)
    // STORE{32,16,8}: (... addr data) -> (...)
    // ---------------------------------------------------
    LOAD32       = OP_LOAD_32 | 0b0,
    LOAD16       = OP_LOAD_16 | 0b0,
    LOAD16_S     = OP_LOAD_16 | 0b1,
    LOAD8        = OP_LOAD_8  | 0b0,
    LOAD8_S      = OP_LOAD_8  | 0b1,

    STORE32    = OP_STORE | 0b100,
    STORE16    = OP_STORE | 0b010,
    STORE8     = OP_STORE | 0b001,

    // ---------------------------------------------------
    // OP_UNARY: (... val) -> (... res_i32)
    // ---------------------------------------------------
    NOT    = OP_UNARY | 0x0,
    CLZ    = OP_UNARY | 0x1,
    CTZ    = OP_UNARY | 0x2,
    POPCNT = OP_UNARY | 0x3,


    // ---------------------------------------------------
    // OP_BINARY:  (... A B) -> (... res_i32)
    // e.g., DIV (... 12 3) -> (... 4)
    // ---------------------------------------------------
    ADD   = OP_BINARY_ARITH_ADDSUBMUL | 0b00,
    SUB   = OP_BINARY_ARITH_ADDSUBMUL | 0b01,
    MUL   = OP_BINARY_ARITH_ADDSUBMUL | 0b10,
    //
    DIV   = OP_BINARY_ARITH_DIVREM | 0b00,
    DIV_S = OP_BINARY_ARITH_DIVREM | 0b01,
    REM   = OP_BINARY_ARITH_DIVREM | 0b10,
    REM_S = OP_BINARY_ARITH_DIVREM | 0b11,

    // op & OP_BINARY_MASK == OP_BITWISE
    AND   = OP_BINARY_BITWISE | 0b000,
    OR    = OP_BINARY_BITWISE | 0b001,
    XOR   = OP_BINARY_BITWISE | 0b010,

    SHL   = OP_BINARY_BITWISE | 0b011,
    SHR_U = OP_BINARY_BITWISE | 0b100,
    SHR_S = OP_BINARY_BITWISE | 0b101,
    ROTL  = OP_BINARY_BITWISE | 0b110,
    ROTR  = OP_BINARY_BITWISE | 0b111,

    // ---------------------------------------------------
    // CMP_OP:  (... A B) -> (... res_bool)
    // e.g., GT_U (... 1 2) -> (... 0)
    // ---------------------------------------------------
    // CMP                 F CSZ msk
    // EQ   = OP_COMPARE | 0b_0_001_101,
    // GT_U = OP_COMPARE | 0b_0_000_101,
    // LT_U = OP_COMPARE | 0b_0_100_101,
    // GT_S = OP_COMPARE | 0b_0_000_011,
    // LT_S = OP_COMPARE | 0b_0_010_011,

    // NE   = OP_COMPARE | 0b_1_001_101,
    // LE_U = OP_COMPARE | 0b_1_000_101,
    // GE_U = OP_COMPARE | 0b_1_100_101,
    // LE_S = OP_COMPARE | 0b_1_000_011,
    // GE_S = OP_COMPARE | 0b_1_010_011,


    EQ   = OP_COMPARE | 0b_0000,
    GT_U = OP_COMPARE | 0b_0001,
    LT_U = OP_COMPARE | 0b_0010,
    GT_S = OP_COMPARE | 0b_0011,
    LT_S = OP_COMPARE | 0b_0100,

    NE   = OP_COMPARE | 0b_1000,
    LE_U = OP_COMPARE | 0b_1001,
    GE_U = OP_COMPARE | 0b_1010,
    LE_S = OP_COMPARE | 0b_1011,
    GE_S = OP_COMPARE | 0b_1100,


    // Unused
    // ---------------------------------------------------
    GET_X1 = OP_UNUSED | 0b1100,
    SET_X1 = OP_UNUSED | 0b1101,

}

pub enum OpGroup {
    Control,
    Data,
    Local,
    Unary,
    Arithmetic,
    Bitwise,
    Compare,
}

#[derive(Debug, Clone, Copy)]
pub enum ImmType {
    U32,
    U16,
    U8,
    S32,
    S16,
    S8,
}

impl OpCode {
    pub fn get_imm_type(&self) -> Option<ImmType> {
        use OpCode::*;
        match *self {
            CONST => Some(ImmType::U32),
            // CONST16 => Some(ImmType::U16),
            // CONST8 => Some(ImmType::U8),
            CONST16 => unimplemented!("CONST with 16bit immediate is not implemented"),
            CONST8 => unimplemented!("CONST with 8bit immediate is not implemented"),
            SEEK_SP | LOCAL_TEE | LOCAL_GET | LOCAL_SET => Some(ImmType::S8),
            _ => None,
        }
    }

    pub fn get_imm_size(&self) -> usize {
        match self.get_imm_type() {
            Some(imm_type) => match imm_type {
                ImmType::U32 => 4,
                ImmType::U16 => 2,
                ImmType::U8 => 1,
                ImmType::S32 => 4,
                ImmType::S16 => 2,
                ImmType::S8 => 1,
            },
            None => 0,
        }
    }
}

// #[test]
fn test_ops_convert() {
    use num_traits::FromPrimitive;
    let op = OpCode::from_u8(141).unwrap();
    println!("op: {:?}", op);

    let op_from_str = "EQ".parse::<OpCode>().unwrap();
    println!("op_from_str: {:?}", op_from_str);
}
