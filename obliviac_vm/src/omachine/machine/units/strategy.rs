use core::panic;
use serde::de::{self, Deserializer};
use serde::Deserialize;
use std::collections::HashMap;
use std::collections::HashSet;
use std::str::FromStr;

use super::*;
use crate::compiler::*;
use crate::oarch::*;
use anyhow::Result;
use derive_builder::Builder;
use derive_setters::Setters;
use log::warn;
use num_traits::FromPrimitive;

#[derive(Default, Debug, Clone)]
pub enum Strategy {
    Raw(Vec<OUnit>),
    Automatic,
    EmitAllUnits,
    #[default]
    OnlyUsedInsts,
    Proportional(usize),
    OneToOne,
    MuxBitwise,
    MuxCompare,
    MuxDivRem,
    MuxAddSubMul,

    RepeatUntil(usize),

    InsertPeriodicSwap(usize),
    Anonymize(Vec<Program>),
    Nop,
    Universal,
    Pipe(Vec<Strategy>),
}

impl FromStr for Strategy {
    type Err = String;
    fn from_str(s: &str) -> Result<Self, Self::Err> {
        let s = s.trim();
        if let Some(inner) = s.strip_prefix("Pipe([").and_then(|t| t.strip_suffix("])")) {
            let v = inner
                .split(',')
                .map(str::trim)
                .map(Strategy::from_str)
                .collect::<Result<Vec<_>, _>>()?;
            return Ok(Strategy::Pipe(v));
        }
        if let Some(arg) = s
            .strip_prefix("Proportional(")
            .and_then(|t| t.strip_suffix(')'))
        {
            let n = arg
                .parse::<usize>()
                .map_err(|e: std::num::ParseIntError| e.to_string())?;
            return Ok(Strategy::Proportional(n));
        }
        if let Some(arg) = s
            .strip_prefix("InsertPeriodicSwap(")
            .and_then(|t| t.strip_suffix(')'))
        {
            let n = arg
                .parse::<usize>()
                .map_err(|e: std::num::ParseIntError| e.to_string())?;
            return Ok(Strategy::InsertPeriodicSwap(n));
        }
        match s {
            "Automatic" => Ok(Strategy::Automatic),
            "EmitAllUnits" => Ok(Strategy::EmitAllUnits),
            "OnlyUsedInsts" => Ok(Strategy::OnlyUsedInsts),
            "OneToOne" => Ok(Strategy::OneToOne),
            "MuxBitwise" => Ok(Strategy::MuxBitwise),
            "MuxCompare" => Ok(Strategy::MuxCompare),
            "MuxDivRem" => Ok(Strategy::MuxDivRem),
            "MuxAddSubMul" => Ok(Strategy::MuxAddSubMul),
            other => Err(format!("Unknown strategy `{}`", other)),
        }
    }
}

impl<'de> Deserialize<'de> for Strategy {
    fn deserialize<D>(deserializer: D) -> Result<Strategy, D::Error>
    where
        D: Deserializer<'de>,
    {
        let s = String::deserialize(deserializer)?;
        Strategy::from_str(&s).map_err(de::Error::custom)
    }
}

impl Strategy {
    // Automatic: Minimizing cyclic subsequence matching time
    fn automatic(seq: Vec<OUnit>) -> Result<Vec<OUnit>> {
        let mut seq = seq;

        // Always start with a swap
        seq.insert(0, OUnit::SwapPeriodicAll);

        // Use mux versions by default
        for s in [
            Strategy::MuxBitwise,
            Strategy::MuxAddSubMul,
            Strategy::MuxCompare,
            Strategy::MuxDivRem,
        ] {
            seq = s.process(seq)?;
        }

        // Generate trigram graph

        // todo!();
        // seq;

        Ok(seq)
    }

    pub fn process(&self, input: Vec<OUnit>) -> Result<Vec<OUnit>> {
        let mut output: Vec<OUnit> = Vec::new();
        match self {
            Strategy::Raw(units) => {
                return Ok(units.clone());
            }
            Strategy::Automatic => {
                return Self::automatic(input);
            }
            Strategy::RepeatUntil(len) => {
                if *len == 0 {
                    bail!("RepeatUntil length must be greater than 0");
                }
                while output.len() < *len {
                    for u in input.iter() {
                        output.push(*u);
                        if output.len() >= *len {
                            break;
                        }
                    }
                }
                return Ok(output);
            }
            Strategy::Pipe(strategies) => {
                let mut output = input.clone();
                for strategy in strategies {
                    output = strategy.process(output)?;
                }
                return Ok(output);
            }
            Strategy::MuxBitwise => {
                for u in input.iter() {
                    match u {
                        OUnit::Bitwise(_) => {
                            output.push(OUnit::MuxBitwise);
                        }
                        _ => output.push(*u),
                    }
                }
                return Ok(output);
            }
            Strategy::MuxCompare => {
                for u in input.iter() {
                    match u {
                        OUnit::Compare(_) => {
                            output.push(OUnit::MuxCompare);
                        }
                        _ => output.push(*u),
                    }
                }
                return Ok(output);
            }
            Strategy::MuxDivRem => {
                for u in input.iter() {
                    match u {
                        OUnit::Arith(OpCode::DIV)
                        | OUnit::Arith(OpCode::REM)
                        | OUnit::Arith(OpCode::DIV_S)
                        | OUnit::Arith(OpCode::REM_S) => {
                            output.push(OUnit::MuxDivRem);
                        }
                        _ => output.push(*u),
                    }
                }
                return Ok(output);
            }
            Strategy::MuxAddSubMul => {
                for u in input.iter() {
                    match u {
                        OUnit::Arith(OpCode::ADD)
                        | OUnit::Arith(OpCode::SUB)
                        | OUnit::Arith(OpCode::MUL) => {
                            output.push(OUnit::MuxAddSubMul);
                        }
                        _ => output.push(*u),
                    }
                }
                return Ok(output);
            }
            Strategy::EmitAllUnits => return Ok(OUnitCycle::all_units().units),
            Strategy::Universal => {
                // Use all units
                return Ok(OUnitCycle::all_units().units);
            }
            Strategy::OnlyUsedInsts => {
                // let mut unit_map = HashSet::new();
                for op in input.iter() {
                    if output.contains(op) {
                        continue;
                    }
                    output.insert(0, *op);
                }
                // output;
            }
            Strategy::Proportional(len) => {
                // Count the number of each opcode
                let mut op_cnt_map = HashMap::new();
                let total_cnt = input.len();

                for op in input.iter() {
                    *op_cnt_map.entry(op).or_insert(0) += 1;
                }

                // Shrink the op_cnt_map
                for (op, cnt) in op_cnt_map.iter_mut() {
                    *cnt = (*cnt as f64 * (*len as f64 / total_cnt as f64)) as usize;
                    *cnt = (*cnt).max(1);
                }

                let mut units = Vec::new();
                while !op_cnt_map.is_empty() {
                    let mut ops_to_rm = Vec::new();

                    for (op, cnt) in op_cnt_map.iter_mut() {
                        units.push(**op);
                        *cnt -= 1;
                        if *cnt == 0 {
                            ops_to_rm.push(*op);
                        }
                    }

                    for op in ops_to_rm {
                        op_cnt_map.remove(&op);
                    }
                }

                // Ensure the result contains all the opcodes
                for op in input.iter() {
                    if !units.contains(op) {
                        bail!("{:?} [emit_ocycle] Missing opcode: {:?}", self, op);
                    }
                }
                return Ok(units);
            }
            Strategy::OneToOne => {
                bail!("Deprecated Strategy: OneToOne");
                // return Ok(input);
            }
            Strategy::InsertPeriodicSwap(interval) => {
                for (swap_count, u) in input.iter().enumerate() {
                    if swap_count % interval == 0 {
                        output.push(OUnit::SwapPeriodicAll);
                    }
                    output.push(*u);
                }
            }
            Strategy::Anonymize(programs) => {
                let mut ordered_programs = programs.clone();
                ordered_programs.sort_by_key(|p| p.code_bytes().len());
                for prog in ordered_programs.iter() {
                    let cur_ops = Strategy::Nop.emit_ocycle(prog)?;
                    for u in cur_ops.units.iter() {
                        output.push(*u);
                    }
                }
            }
            Strategy::Nop => {
                // Do nothing
                return Ok(input);
            } // _ => todo!(),
        }

        // Validate if the output contains all the opcodes
        for op in input.iter() {
            if !output.contains(op) {
                bail!("{:?} [emit_ocycle] Missing opcode: {:?}", self, op);
            }
        }
        Ok(output)
    }

    pub fn emit_ounits(&self, units: Vec<OUnit>) -> Result<Vec<OUnit>> {
        let units = self.process(units.clone())?;
        Ok(units)
    }

    pub fn emit_ocycle(&self, prg: &Program) -> Result<OUnitCycle> {
        let code = prg.code_bytes();
        let mut op_list = Vec::new();
        let mut i = 0;
        while i < code.len() {
            match OpCode::from_u8(code[i]) {
                Some(op) => {
                    let ounit = OUnit::from_op_code(op);
                    op_list.push(ounit);
                    i += 1;
                    i += op.get_imm_size();
                }
                None => {
                    bail!("Invalid opcode: {}", code[i]);
                }
            }
        }

        let mut units = self.process(op_list.clone())?;

        // Check if the units contains Swap period
        if !units.contains(&OUnit::SwapPeriodicAll) {
            // bail!("Strategy {:?} must contain SwapPeriodicAll", self);
            warn!("Insert periodic swap ops");
            units = Strategy::InsertPeriodicSwap(5).process(units)?;
        }

        Ok(OUnitCycle { units })
    }
}
