use anyhow::Result;
use obv::exec_mem::ExecMem;

fn main() -> Result<()> {
    use iced_x86::code_asm::*;
    let mut exec_mem = ExecMem::new(1)?;

    let mut a = CodeAssembler::new(64)?;

    Ok(())
}
