use super::*;
use crate::compiler::*;
use crate::oarch::OpCode;
use crate::storage::mmu::*;
use anyhow::Result;
use serde::{Deserialize, Serialize};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct OUnitCycle {
    pub units: Vec<OUnit>,
}

impl OUnitCycle {
    pub fn units(&self) -> &[OUnit] {
        &self.units
    }

    pub fn all_units() -> Self {
        use OUnit::*;

        let arith_units = vec![
            Arith(OpCode::ADD),
            Arith(OpCode::SUB),
            // Arith(OpCode::MUL),
            // Arith(OpCode::DIV),
        ];

        let bitwise_units = vec![
            Bitwise(OpCode::AND),
            Bitwise(OpCode::OR),
            Bitwise(OpCode::XOR),
            Bitwise(OpCode::NOT),
            Bitwise(OpCode::SHL),
        ];

        let cmp_units = vec![
            Compare(OpCode::EQ),
            Compare(OpCode::NE),
            // Unsigned
            Compare(OpCode::GE_U),
            Compare(OpCode::GT_U),
            Compare(OpCode::LE_U),
            Compare(OpCode::LT_U),
            // Signed
            Compare(OpCode::GE_S),
            Compare(OpCode::GT_S),
            Compare(OpCode::LE_S),
            Compare(OpCode::LT_S),
        ];

        let other_units = vec![
            SwapPeriodicAll,
            //
            // Exit,
            Nop,
            MuxBitwise,
            MuxCompare,
            MuxUnary,
            MuxDivRem,
            MuxAddSubMul,
            Const32,
            Jmp,
            Jif,
            Jz,
            Call,
            Ret,
            LocalGet,
            LocalSet,
            LocalTee,
            SeekSp,
            Load32a,
            Store32a,
            Load16a,
            Store16a,
            Load8a,
            Store8a,
            // Load32u,
            // Store32u,
        ];

        let units = other_units
            .into_iter()
            .chain(cmp_units)
            .chain(arith_units)
            .chain(bitwise_units)
            .collect();

        Self { units }.insert_periodic_swap_ops(1)
    }

    pub fn insert_periodic_swap_ops(self, interval: usize) -> Self {
        let mut units = vec![];

        for (swap_count, u) in self.units.iter().enumerate() {
            units.push(*u);
            if swap_count % interval == 0 {
                units.push(OUnit::SwapPeriodicAll);
            }
        }

        OUnitCycle { units }
    }

    pub fn compile(&self, c: &Compiler, m: &Machine, l_exit: &CodeLabel) -> Result<()> {
        for unit in self.units().iter() {
            unit.compile(c, m, l_exit)?;
        }
        Ok(())
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
pub enum OUnit {
    SwapPeriodicAll,
    //
    Exit,
    Nop,

    Compare(OpCode),
    Arith(OpCode),
    Bitwise(OpCode),
    MuxBitwise,
    MuxCompare,
    MuxUnary,
    MuxDivRem,
    MuxAddSubMul,

    Const32,

    Jmp,
    Jif,
    Jz,

    Call,
    Ret,

    LocalGet,
    LocalSet,
    LocalTee,
    SeekSp,

    Load32a,
    Store32a,
    Load16a,
    Store16a,

    Load8a,
    Store8a,

    Load32u,
    Store32u,
}

impl OUnit {
    pub fn from_op_code(opc: OpCode) -> Self {
        match opc {
            OpCode::CONST => OUnit::Const32,
            OpCode::DUP => todo!(),
            // Control
            OpCode::JMP => OUnit::Jmp,
            OpCode::JZ => OUnit::Jz,
            OpCode::JIF => OUnit::Jif,
            OpCode::CALL => OUnit::Call,
            OpCode::RET => OUnit::Ret,

            // Others
            OpCode::EXIT => OUnit::Exit,
            OpCode::NOP => OUnit::Nop,
            OpCode::NULL => todo!(),

            // Memory
            OpCode::LOAD32 => OUnit::Load32a,
            OpCode::STORE32 => OUnit::Store32a,
            OpCode::LOAD16 => OUnit::Load16a,
            OpCode::LOAD16_S => OUnit::Load16a,
            OpCode::LOAD8 => OUnit::Load8a,
            OpCode::LOAD8_S => OUnit::Load8a,
            OpCode::STORE16 => OUnit::Store16a,
            OpCode::STORE8 => OUnit::Store8a,
            // Local
            OpCode::SEEK_SP => OUnit::SeekSp,
            OpCode::LOCAL_GET => OUnit::LocalGet,
            OpCode::LOCAL_SET => OUnit::LocalSet,
            OpCode::LOCAL_TEE => OUnit::LocalTee,

            // Unary
            OpCode::CLZ => OUnit::MuxUnary,
            OpCode::CTZ => OUnit::MuxUnary,
            OpCode::POPCNT => OUnit::MuxUnary,

            // Arithmetic
            OpCode::ADD => OUnit::Arith(opc),
            OpCode::SUB => OUnit::Arith(opc),
            OpCode::MUL => OUnit::Arith(opc),
            OpCode::DIV => OUnit::Arith(opc),
            OpCode::REM => OUnit::Arith(opc),
            OpCode::DIV_S => OUnit::Arith(opc),
            OpCode::REM_S => OUnit::Arith(opc),

            // Bitwise
            OpCode::AND => OUnit::Bitwise(opc),
            OpCode::OR => OUnit::Bitwise(opc),
            OpCode::XOR => OUnit::Bitwise(opc),
            OpCode::NOT => OUnit::Bitwise(opc),
            OpCode::SHL => OUnit::Bitwise(opc),
            OpCode::SHR_U => OUnit::Bitwise(opc),
            OpCode::SHR_S => OUnit::Bitwise(opc),
            OpCode::ROTL => OUnit::Bitwise(opc),
            OpCode::ROTR => OUnit::Bitwise(opc),
            // Compare
            OpCode::EQ => OUnit::Compare(opc),
            OpCode::NE => OUnit::Compare(opc),
            OpCode::GE_U => OUnit::Compare(opc),
            OpCode::GT_U => OUnit::Compare(opc),
            OpCode::LE_U => OUnit::Compare(opc),
            OpCode::LT_U => OUnit::Compare(opc),
            OpCode::GE_S => OUnit::Compare(opc),
            OpCode::GT_S => OUnit::Compare(opc),
            OpCode::LE_S => OUnit::Compare(opc),
            OpCode::LT_S => OUnit::Compare(opc),

            // Unimplemented
            OpCode::CONST16 => todo!(),
            OpCode::CONST8 => todo!(),
            OpCode::GET_X1 => todo!(),
            OpCode::SET_X1 => todo!(),
        }
    }

    pub fn compile(self, c: &Compiler, m: &Machine, l_exit: &CodeLabel) -> Result<()> {
        match self {
            OUnit::SwapPeriodicAll => c.m_swap_periodic_all(m),
            OUnit::Exit => ounit_exit(c, m, l_exit),
            OUnit::Nop => ounit_nop(c, m),
            // Generic Binary
            OUnit::Compare(op_code) => ounit_generic_compare(c, m, op_code),
            OUnit::Arith(op_code) => ounit_generic_arith(c, m, op_code),
            OUnit::Bitwise(op_code) => ounit_generic_bitwise(c, m, op_code),
            // Mux
            OUnit::MuxBitwise => ounit_mux_bitwise(c, m),
            OUnit::MuxCompare => ounit_mux_compare(c, m),
            OUnit::MuxUnary => ounit_mux_unary(c, m),
            OUnit::MuxDivRem => ounit_mux_div_rem(c, m),
            OUnit::MuxAddSubMul => ounit_mux_add_sub_mul(c, m),
            // Const
            OUnit::Const32 => ounit_const32(c, m),
            // Jmp
            OUnit::Jmp => ounit_jmp(c, m),
            OUnit::Jz => ounit_jz(c, m),
            OUnit::Jif => ounit_jif(c, m),
            // Fn
            OUnit::Call => ounit_call(c, m),
            OUnit::Ret => ounit_ret(c, m, l_exit),
            // Local
            OUnit::LocalGet => ounit_local_get(c, m),
            OUnit::LocalSet => ounit_local_set(c, m),
            OUnit::LocalTee => ounit_local_tee(c, m),
            OUnit::SeekSp => ounit_seek_sp(c, m),
            // Load / Store
            OUnit::Load32a => ounit_load_32a(c, m),
            OUnit::Store32a => ounit_store_32a(c, m),
            OUnit::Load16a => ounit_load_16a(c, m),
            OUnit::Store16a => ounit_store_16a(c, m),
            OUnit::Load8a => ounit_load8a(c, m),
            OUnit::Store8a => ounit_store_8a(c, m),
            OUnit::Load32u => todo!(),
            OUnit::Store32u => todo!(),
        }
    }
}
