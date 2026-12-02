use anyhow::{anyhow, Result};
use wasmparser::ConstExpr;

/// Evaluates a constant expression that is expected to be an `i32.const`
/// and returns its value as a `u32`.
pub fn evaluate_offset_expr(offset_expr: &ConstExpr) -> Result<u32> {
    // Get the instruction reader for the constant expression
    let mut reader = offset_expr.get_operators_reader();

    // Read the first operator (should be i32.const)
    let op = reader.read()?;
    match op {
        wasmparser::Operator::I32Const { value } => Ok(value as u32),
        _ => Err(anyhow!("Expected i32.const, found {:?}", op)),
    }
}
