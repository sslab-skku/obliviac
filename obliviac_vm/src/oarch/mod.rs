#![allow(unused_variables)]

pub use anyhow::{bail, Result};
pub use codec::*;
pub use iced_x86::code_asm::*;
pub use opcode::*;

pub mod assembler;
pub mod codec;

pub mod opcode;
