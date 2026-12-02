// In ir.rs, define a nested IR structure:
#[derive(Debug, Clone)]
pub enum ImmType {
    U32,
    U16,
    U8,
    S32,
    S16,
    S8,
}

#[derive(Debug, Clone)]
pub enum IrOperand {
    /// Represents a register (for example, a local variable).
    Locals { index: i32, ty: ImmType },
    /// Represents an immediate constant.
    Immediate { value: i32, ty: ImmType },
}

#[derive(Debug, Clone)]
pub enum IrInstruction {
    NOP,
    EXIT,
    JMP { target: String },
    JIF { target: String },

    CALL { target: String },
    RET,

    CONST { value: i32 },
    SEEK_SP { offset: i32 },

    LOCAL_GET { index: i32 },
    LOCAL_SET { index: i32 },
    LOCAL_TEE { index: i32 },

    LOAD32 { offset: i32 },
    LOAD16 { offset: i32 },
    LOAD8 { offset: i32 },

    STORE32 { offset: i32 },
    STORE16 { offset: i32 },
    STORE8 { offset: i32 },

    NOT { operand: IrOperand },
    CLZ { operand: IrOperand },
    CTZ { operand: IrOperand },
    POPCOUNT { operand: IrOperand },

    //OP_BINARY:  (... A B) -> (... res_i32)
    ADD { operand1: IrOperand, operand2: IrOperand },
    SUB { operand1: IrOperand, operand2: IrOperand },
    MUL { operand1: IrOperand, operand2: IrOperand },
    DIV { operand1: IrOperand, operand2: IrOperand },
    DIV_S { operand1: IrOperand, operand2: IrOperand },
    REM { operand1: IrOperand, operand2: IrOperand },
    REM_S { operand1: IrOperand, operand2: IrOperand },

    AND { operand1: IrOperand, operand2: IrOperand },
    OR { operand1: IrOperand, operand2: IrOperand },
    XOR { operand1: IrOperand, operand2: IrOperand },
    SHL { operand1: IrOperand, operand2: IrOperand },
    SHR_U { operand1: IrOperand, operand2: IrOperand },
    SHR_S { operand1: IrOperand, operand2: IrOperand },
    ROTL { operand1: IrOperand, operand2: IrOperand },
    ROTR { operand1: IrOperand, operand2: IrOperand },

    // ---------------------------------------------------
    // CMP_OP:  (... A B) -> (... res_bool)
    // e.g., GT_U (... 1 2) -> (... 0)
    // ---------------------------------------------------  
    EQ   { operand1: IrOperand, operand2: IrOperand },
    GT_U { operand1: IrOperand, operand2: IrOperand },
    LT_U { operand1: IrOperand, operand2: IrOperand },
    GT_S { operand1: IrOperand, operand2: IrOperand },
    LT_S { operand1: IrOperand, operand2: IrOperand },

    NE   { operand1: IrOperand, operand2: IrOperand },
    LE_U { operand1: IrOperand, operand2: IrOperand },
    GE_U { operand1: IrOperand, operand2: IrOperand },
    LE_S { operand1: IrOperand, operand2: IrOperand },
    GE_S { operand1: IrOperand, operand2: IrOperand },

    // // Block control instructions
    // BlockStart { label: String },
    // BlockEnd,
    // Unhandled(String),
}

#[derive(Debug, Clone)]
pub struct IrBlock {
    pub label: String,
    pub instructions: Vec<IrInstruction>,
    // Optionally, you could store nested blocks here.
}

#[derive(Debug, Clone)]
pub struct IrFunction {
    pub signature: wasmparser::FuncType,
    pub index: usize,
    // Instead of a single block, we now have multiple blocks.
    pub blocks: Vec<IrBlock>,
}