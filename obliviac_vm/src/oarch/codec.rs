use std::{
    collections::HashMap,
    fs::{self},
    ops::Range,
    path::PathBuf,
    vec::Vec,
};

use anyhow::Context;
use num_traits::FromPrimitive;
use serde::{Deserialize, Serialize};

use super::{assembler::assemble, *};

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq)]
pub struct Program {
    // pub data_start: usize,
    // pub bin: Vec<u8>,
    code_bytes: Vec<u8>,
    data_bytes: Vec<u8>,
    pub code_syms: HashMap<String, usize>,
    pub data_syms: HashMap<String, usize>,
}

impl Program {
    pub fn new(
        code_bytes: Vec<u8>,
        data_bytes: Vec<u8>,
        code_syms: HashMap<String, usize>,
        data_syms: HashMap<String, usize>,
    ) -> Self {
        // let mut code = code;
        // let data_start = code.len();
        // code.extend_from_slice(&data);
        Self {
            code_bytes,
            data_bytes,
            code_syms,
            data_syms,
        }
    }

    pub fn info(&self) -> String {
        format!(
            "Total size: {}\nCode size: {}\nData size: {} \n Code syms: {:#?} \n Data syms: {:#?}",
            self.code_bytes.len() + self.data_bytes.len(),
            self.code_bytes.len(),
            self.data_bytes.len(),
            self.code_syms,
            self.data_syms,
        )
    }

    pub fn disasm(&self, range: Range<usize>) -> Vec<String> {
        let code_bytes = &self.code_bytes[range.start..range.end];
        let mut disasm = Vec::new();
        for (i, byte) in code_bytes.iter().enumerate() {
            match OpCode::from_u8(*byte) {
                Some(op) => disasm.push(format!("{:02x}  {:?}", op as u8, op)),
                None => disasm.push(format!("{:02x}  ?", byte)),
            }
        }
        disasm
    }

    pub fn code_bytes(&self) -> &Vec<u8> {
        &self.code_bytes
    }

    pub fn data_bytes(&self) -> &Vec<u8> {
        &self.data_bytes
    }

    pub fn decode(binary: &[u8]) -> Result<Self> {
        let obv_program: Self = bincode::deserialize(binary)?;
        Ok(obv_program)
    }

    pub fn save(&self, path: &str) -> Result<()> {
        let binary = &self.encode()?;
        fs::write(path, binary)?;
        Ok(())
    }

    pub fn from_bin_file(path: PathBuf) -> Result<Self> {
        let binary = fs::read(path)?;
        let obv_program = Self::decode(&binary)?;
        Ok(obv_program)
    }

    pub fn from_asm_file(path: PathBuf) -> Result<Self> {
        let asm = fs::read_to_string(path)?;
        Self::from_asm_str(&asm)
    }

    pub fn from_asm_str(asm: impl Into<String>) -> Result<Self> {
        let bin = assemble(asm.into().as_str())?;
        Ok(bin)
    }

    pub fn encode(&self) -> Result<Vec<u8>> {
        let binary = bincode::serialize(&self)?;
        Ok(binary)
    }

    pub fn code_sym(&self, label: &str) -> Result<usize> {
        self.code_syms
            .get(label)
            .context(format!("Symbol not found: {}", label))
            .copied()
    }

    pub fn data_sym(&self, label: &str) -> Result<usize> {
        self.data_syms
            .get(label)
            .context(format!("Symbol not found: {}", label))
            .copied()
    }

    pub fn sym(&self, label: &str) -> Result<usize> {
        if let Some(addr) = self.code_syms.get(label) {
            return Ok(*addr);
        }
        if let Some(addr) = self.data_syms.get(label) {
            return Ok(*addr);
        }
        bail!("Symbol not found: {}", label)
    }

    pub fn read_u32(&self, sym: &str) -> Result<u32> {
        let bytes = self.read::<u32>(sym, 1)?;
        Ok(bytes[0])
    }

    pub fn read<T: ObvFromBytes>(&self, sym: &str, len: usize) -> Result<Vec<T>> {
        let sz = std::mem::size_of::<T>();
        let bytes = if let Some(addr) = self.code_syms.get(sym) {
            &self.code_bytes[*addr..*addr + len * sz]
        } else if let Some(addr) = self.data_syms.get(sym) {
            &self.data_bytes[*addr..*addr + len * sz]
        } else {
            bail!("Symbol not found: {}", sym);
        };
        Ok(bytes.chunks(sz).map(|chunk| T::from_bytes(chunk)).collect())
    }

    pub fn write<T: ObvToBytes>(&mut self, sym: &str, bytes: &[T]) -> Result<()> {
        let bytes = bytes.iter().flat_map(|x| x.to_bytes()).collect::<Vec<_>>();
        if let Some(addr) = self.code_syms.get(sym) {
            self.code_bytes[*addr..*addr + bytes.len()].copy_from_slice(&bytes);
        }
        if let Some(addr) = self.data_syms.get(sym) {
            self.data_bytes[*addr..*addr + bytes.len()].copy_from_slice(&bytes);
        }

        bail!("Symbol not found: {}", sym);
    }
}

pub trait ObvFromBytes {
    fn from_bytes(bytes: &[u8]) -> Self;
}

macro_rules! impl_obv_from_bytes {
    ($type:ty) => {
        impl ObvFromBytes for $type {
            fn from_bytes(bytes: &[u8]) -> Self {
                Self::from_le_bytes(bytes.try_into().unwrap())
            }
        }
    };
}

impl_obv_from_bytes!(u32);
impl_obv_from_bytes!(u16);
impl_obv_from_bytes!(u8);
impl_obv_from_bytes!(i8);

pub trait ObvToBytes {
    fn to_bytes(&self) -> Vec<u8>;
}

macro_rules! impl_obv_to_bytes {
    ($type:ty) => {
        impl ObvToBytes for $type {
            fn to_bytes(&self) -> Vec<u8> {
                self.to_le_bytes().to_vec()
            }
        }
    };
}

impl_obv_to_bytes!(u32);
impl_obv_to_bytes!(u16);
impl_obv_to_bytes!(u8);
impl_obv_to_bytes!(i8);
