use std::fmt::Debug;

use anyhow::{bail, Result};
pub use iced_x86::{code_asm::*, Register};

#[derive(Clone, Copy)]
pub struct Reg64 {
    pub b: AsmRegister8,
    pub w: AsmRegister16,
    pub d: AsmRegister32,
    pub q: AsmRegister64,
    pub reg: Register,
}

#[allow(non_upper_case_globals)]
impl Reg64 {
    pub fn new(reg: Register) -> Result<Self> {
        Self::try_from(reg)
    }

    pub fn ax() -> Self {
        Self::new(Register::RAX).unwrap()
    }
    pub fn bx() -> Self {
        Self::new(Register::RBX).unwrap()
    }
    pub fn cx() -> Self {
        Self::new(Register::RCX).unwrap()
    }

    pub fn dx() -> Self {
        Self::new(Register::RDX).unwrap()
    }
    pub fn bp() -> Self {
        Self::new(Register::RBP).unwrap()
    }
    pub fn sp() -> Self {
        Self::new(Register::RSP).unwrap()
    }
    pub fn r14() -> Self {
        Self::new(Register::R14).unwrap()
    }
    pub fn r15() -> Self {
        Self::new(Register::R15).unwrap()
    }
}

impl std::fmt::Display for Reg64 {
    fn fmt(&self, f: &mut core::fmt::Formatter<'_>) -> core::fmt::Result {
        write!(f, "Reg64({:?})", self.reg)
    }
}

impl Debug for Reg64 {
    fn fmt(&self, f: &mut core::fmt::Formatter<'_>) -> core::fmt::Result {
        write!(f, "Reg64({})", self)
    }
}

// impl From<Register> for Reg64 {
//     fn from(reg: Register) -> Self {
//         Self::try_from(reg).unwrap()
//     }
// }

impl TryFrom<Register> for Reg64 {
    type Error = anyhow::Error;

    fn try_from(reg: Register) -> Result<Self, Self::Error> {
        let reg_tuples = match reg {
            Register::RAX => (rax, eax, ax, al),
            Register::RBX => (rbx, ebx, bx, bl),
            Register::RCX => (rcx, ecx, cx, cl),
            Register::RDX => (rdx, edx, dx, dl),
            // Allocatable
            Register::RSI => (rsi, esi, si, sil),
            Register::RDI => (rdi, edi, di, dil),
            Register::R8 => (r8, r8d, r8w, r8b),
            Register::R9 => (r9, r9d, r9w, r9b),
            Register::R10 => (r10, r10d, r10w, r10b),
            Register::R11 => (r11, r11d, r11w, r11b),
            Register::R12 => (r12, r12d, r12w, r12b),
            Register::R13 => (r13, r13d, r13w, r13b),
            Register::R14 => (r14, r14d, r14w, r14b),
            Register::R15 => (r15, r15d, r15w, r15b),
            // Non-Allocatable
            Register::RSP => (rsp, esp, sp, spl),
            Register::RBP => (rbp, ebp, bp, bpl),
            _ => bail!("Invalid GPR64 register: {:?}", reg),
        };
        Ok(Self {
            b: reg_tuples.3,
            w: reg_tuples.2,
            d: reg_tuples.1,
            q: reg_tuples.0,
            reg,
        })
    }
}

#[derive(Clone, Copy)]
pub struct Reg512 {
    pub z: AsmRegisterZmm,
    pub y: AsmRegisterYmm,
    pub x: AsmRegisterXmm,
    pub idx: u8,
}

impl Reg512 {
    pub fn zmm(idx: u8) -> Self {
        Self::from_idx(idx)
    }

    pub fn from_idx(idx: u8) -> Self {
        let avx512_reg_tuple = match idx {
            0 => (zmm0, ymm0, xmm0),
            1 => (zmm1, ymm1, xmm1),
            2 => (zmm2, ymm2, xmm2),
            3 => (zmm3, ymm3, xmm3),
            4 => (zmm4, ymm4, xmm4),
            5 => (zmm5, ymm5, xmm5),
            6 => (zmm6, ymm6, xmm6),
            7 => (zmm7, ymm7, xmm7),
            8 => (zmm8, ymm8, xmm8),
            9 => (zmm9, ymm9, xmm9),
            10 => (zmm10, ymm10, xmm10),
            11 => (zmm11, ymm11, xmm11),
            12 => (zmm12, ymm12, xmm12),
            13 => (zmm13, ymm13, xmm13),
            14 => (zmm14, ymm14, xmm14),
            15 => (zmm15, ymm15, xmm15),
            16 => (zmm16, ymm16, xmm16),
            17 => (zmm17, ymm17, xmm17),
            18 => (zmm18, ymm18, xmm18),
            19 => (zmm19, ymm19, xmm19),
            20 => (zmm20, ymm20, xmm20),
            21 => (zmm21, ymm21, xmm21),
            22 => (zmm22, ymm22, xmm22),
            23 => (zmm23, ymm23, xmm23),
            24 => (zmm24, ymm24, xmm24),
            25 => (zmm25, ymm25, xmm25),
            26 => (zmm26, ymm26, xmm26),
            27 => (zmm27, ymm27, xmm27),
            28 => (zmm28, ymm28, xmm28),
            29 => (zmm29, ymm29, xmm29),
            30 => (zmm30, ymm30, xmm30),
            31 => (zmm31, ymm31, xmm31),
            _ => panic!("Invalid ZMM register index: {}", idx),
        };
        Self {
            z: avx512_reg_tuple.0,
            y: avx512_reg_tuple.1,
            x: avx512_reg_tuple.2,
            idx,
        }
    }
}

pub fn zmm_reg(idx: u8) -> AsmRegisterZmm {
    match idx {
        0 => zmm0,
        1 => zmm1,
        2 => zmm2,
        3 => zmm3,
        4 => zmm4,
        5 => zmm5,
        6 => zmm6,
        7 => zmm7,
        8 => zmm8,
        9 => zmm9,
        10 => zmm10,
        11 => zmm11,
        12 => zmm12,
        13 => zmm13,
        14 => zmm14,
        15 => zmm15,
        16 => zmm16,
        17 => zmm17,
        18 => zmm18,
        19 => zmm19,
        20 => zmm20,
        21 => zmm21,
        22 => zmm22,
        23 => zmm23,
        24 => zmm24,
        25 => zmm25,
        26 => zmm26,
        27 => zmm27,
        28 => zmm28,
        29 => zmm29,
        30 => zmm30,
        31 => zmm31,
        _ => panic!("Invalid ZMM register index: {}", idx),
    }
}

pub struct Reg512Vec32 {
    reg: Reg512,
    idx: u8,
    len: u8,
}

impl Reg512Vec32 {
    pub fn new(reg: Reg512, idx: u8, len: u8) -> Self {
        assert!(
            idx + len < 16,
            "Invalid ZMM element index: {} len: {}",
            idx,
            len
        );
        Self { reg, idx, len }
    }
}
