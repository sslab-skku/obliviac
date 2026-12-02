use iced_x86::{Decoder, DecoderOptions, Formatter, Instruction, IntelFormatter};

pub fn disasm_to_intel(asm: &[u8], rip: u64) -> String {
    const HEXBYTES_COLUMN_BYTE_LENGTH: usize = 10;
    const CODE_BITNESS: u32 = 64;

    let mut formatter = IntelFormatter::new();
    formatter.options_mut().set_digit_separator("`");
    formatter.options_mut().set_first_operand_char_index(8);

    let mut ret_str = String::new();
    let mut decoder = Decoder::with_ip(CODE_BITNESS, asm, rip, DecoderOptions::NONE);

    // Initialize this outside the loop because decode_out() writes to every field
    let mut instruction = Instruction::default();

    // but can_decode()/decode_out() is a little faster:
    while decoder.can_decode() {
        // There's also a decode() method that returns an instruction but that also
        // means it copies an instruction (40 bytes):
        //     instruction = decoder.decode();
        decoder.decode_out(&mut instruction);

        // Format the instruction ("disassemble" it)
        // output.clear();
        let mut output = String::new();
        formatter.format(&instruction, &mut output);

        ret_str.push_str(&format!("{:016X} ", instruction.ip()));
        let start_index = (instruction.ip() - rip) as usize;
        let instr_bytes = &asm[start_index..start_index + instruction.len()];
        for b in instr_bytes.iter() {
            ret_str.push_str(&format!("{:02X}", b));
        }
        if instr_bytes.len() < HEXBYTES_COLUMN_BYTE_LENGTH {
            for _ in 0..HEXBYTES_COLUMN_BYTE_LENGTH - instr_bytes.len() {
                ret_str.push_str("  ");
            }
        }
        // ret_str.push('\n');
        ret_str.push_str(&format!(" {}\n", output));
    }
    ret_str
}
