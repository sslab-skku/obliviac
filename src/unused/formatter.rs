use crate::ir::{IrFunction, IrInstruction};

pub fn format_function_with_name(func: &IrFunction, func_name: &str) -> String {
    let mut s = format!("{}\n", func_name);
    for block in &func.blocks {
        // Print the block label.
        s.push_str(&format!("{}:\n", block.label));
        for instr in &block.instructions {
            let line = match instr {
                IrInstruction::Const { value } => format!("    CONST {}", value),
                IrInstruction::Add => "    ADD".to_string(),
                IrInstruction::Branch { target } => format!("    BRANCH {}", target),
                IrInstruction::BranchIf { true_target, false_target } => {
                    format!("    BRANCHIF {}, {}", true_target, false_target)
                }
                IrInstruction::BlockStart { label } => format!("    ; Start Block {}", label),
                IrInstruction::BlockEnd => "    ; End Block".to_string(),
                IrInstruction::Unhandled(text) => format!("    UNHANDLED: {}", text),
            };
            s.push_str(&format!("{}\n", line));
        }
        s.push_str("\n"); // Extra newline between blocks
    }
    s
}