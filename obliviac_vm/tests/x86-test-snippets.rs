#![allow(non_upper_case_globals)]
#![allow(warnings)]

#[cfg(test)]
use anyhow::Result;
use iced_x86::code_asm::CodeAssembler;
use iced_x86::code_asm::*;
use obv::exec_mem::ExecMem;
use obv::register::regdefs::Reg512;

#[test]
fn test_add() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.push(10)?;
    a.push(20)?;
    a.mov(rax, 0x0u64)?;
    a.pop(rax)?;
    a.pop(rcx)?;
    a.add(rax, rcx)?;
    a.ret()?;

    let ret = exec_asm::<u64>(a, 0x0)?;
    assert_eq!(ret, 30);

    Ok(())
}

#[test]
fn test_unsigned_multiply() -> Result<()> {
    // https://www.felixcloutier.com/x86/mul
    let mut a = CodeAssembler::new(64)?;

    let q0 = rdi;
    let q1 = rsi;

    a.mov(q0, 10_u64)?;
    a.mov(q1, 20_u64)?;

    // We have to move src0 to rax first
    a.mov(rax, q0)?;

    // Then multiply, rdx:rax = rax * q1
    a.mul(q1)?;

    a.ret()?;

    let ret = exec_asm::<u64>(a, 0x0)?;
    assert_eq!(ret, 200);

    Ok(())
}

fn exec_asm<T>(mut assembler: CodeAssembler, base_addr: u64) -> Result<T> {
    let asm = assembler.assemble(base_addr)?;
    let mut exec_mem = ExecMem::new(1)?;
    exec_mem.write(base_addr as usize, &asm)?;
    let ret = exec_mem.call_no_args::<T>(base_addr as usize);
    Ok(ret)
}

#[test]
fn bit_test_cmov_example() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(rax, 0xffu64)?;

    a.mov(r9, 9_u64)?;
    a.mov(r10, 10_u64)?;

    a.mov(r8, 0x0u64)?;

    // Set bit 3
    a.bts(r8, 3)?;
    a.bts(r8, 3)?;

    a.xor(rax, rax)?;

    // This should not be effective
    a.bt(r8, 5)?;
    a.cmovc(rax, r9)?;

    // This should be effective
    a.bt(r8, 3)?; // set CF if bit 3 is set
    a.cmovc(rax, r10)?; // move if CF is set

    a.ret()?;

    let ret = exec_asm::<u64>(a, 0x0)?;
    assert_eq!(ret, 10);

    Ok(())
}

// #[test]
// fn test_conditional_bit_set() -> Result<()> {
//     let mut a = CodeAssembler::new(64)?;

//     a.mov(edi, 0xbeaf_u32)?;
//     a.cmp(edi, 0xbeaf_u32)?;

//     // a.bt(edi, 3)?;
//     // a.cmovc(rax, rsi)?;

//     a.ret()?;

//     let ret = exec_asm::<u64>(a, 0x0)?;
//     assert_eq!(ret, 0);

//     Ok(())
// }

#[test]
fn test_conditional_bit_set() -> Result<()> {
    // https://www.felixcloutier.com/x86/
    let mut a = CodeAssembler::new(64)?;

    a.mov(edi, 0xbeaf_u32)?;
    a.mov(rsi, 0b_1000_u64)?;

    a.cmp(edi, 0xbeaf_u32)?;
    // a.cmovc(rax, rsi)?;

    a.ret()?;

    Ok(())
}

#[test]
fn test_cflag_propagation() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(rax, 0xdead_u64)?;
    a.mov(r9, 0xff_u64)?;
    a.mov(r10, 0x0u64)?;

    a.bts(r8, 3)?;
    a.bt(r8, 3)?; // CF=1
    a.bt(r8, 4)?; // CF=0

    a.stc()?; // CF=1

    a.cmovc(rax, r10)?; // This did not change CF
    a.cmovc(rax, r10)?; // This did not change CF
    a.cmovc(rax, r9)?; // So it should be effective

    a.ret()?;

    let ret = exec_asm::<u64>(a, 0x0)?;
    assert_eq!(ret, 0xff);

    Ok(())
}

#[test]
fn test_assemble_multiple_times() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(rax, 0x0u64)?;
    a.ret()?;

    let asm0 = a.assemble(0)?;
    println!("{:?}", asm0);

    // Add additional instructions
    a.mov(rax, 0x123456u64)?;

    let asm1 = a.assemble(0)?;
    println!("{:?}", asm1);

    assert_eq!(asm0, asm1[..asm0.len()]);

    Ok(())
}

#[test]
fn test_partial_add() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(rax, 0xffff_ffff_0000_0000_u64)?;
    a.add(rax, 0x32)?;
    a.ret()?;

    let ret = exec_asm::<u64>(a, 0x0)?;
    assert_eq!(ret, 0xffff_ffff_0000_0032_u64);

    // Test with lower 32-bit with overflow
    let mut a = CodeAssembler::new(64)?;
    a.mov(rax, 0xffff_ffff_u64)?;

    // a.add(eax, 0x1)?; -> This does not work (Overflow)
    a.add(rax, 0x1)?;
    a.ret()?;

    let ret = exec_asm::<u64>(a, 0x0)?;
    assert_eq!(ret, 0x1_0000_0000_u64);

    Ok(())
}

#[test]
fn test_lea_ptr() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(rcx, 0x0u64)?;
    a.mov(rbx, 0x0000_u64)?;
    a.lea(rax, unsafe { ptr(rcx + 0x1000_u32) })?;
    a.ret()?;

    let ret: u64 = exec_asm(a, 0x0)?;
    assert_eq!(ret, 0x1000);

    Ok(())
}

// #[test]
/// Unsupported Instruction!!
fn test_vpermb() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    let mut arr = vec![0u8; 64];
    for i in 0..64 {
        arr[i] = i as u8;
    }

    a.mov(r8, arr.as_ptr() as u64)?;
    a.vmovdqu8(zmm0, unsafe { ptr(r8) })?;

    a.mov(rax, 0x8u64)?;
    a.vpbroadcastb(zmm1, eax)?;

    a.vpermb(zmm0, zmm1, zmm0)?;

    a.mov(r8, arr.as_ptr() as u64)?;
    a.vmovdqu8(unsafe { ptr(r8) }, zmm0)?;

    a.ret()?;

    let ret = exec_asm::<u64>(a, 0x0)?;
    // assert_eq!(ret, 0x8);

    println!("{:?}", arr);

    Ok(())
}

/*
- vcompress{D,Q} -> Supported
- vcompress{B,W} -> UN-Supported
 */
#[test]
fn test_vpcompress() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    let mut arr = vec![0u32; 16];
    for i in 0..16 {
        arr[i] = i as u32;
    }

    // Load array into zmm0
    a.mov(r8, arr.as_ptr() as u64)?;
    a.vmovdqu8(zmm0, unsafe { ptr(r8) })?;

    // Set mask
    a.mov(rax, 0x1u64)?;
    a.mov(r9, 0x2u64)?;
    a.shlx(rax, rax, r9)?;
    a.kmovq(k1, rax)?;

    a.vpcompressd(zmm0.k1(), zmm0)?;
    // a.evex().vpcompressb(zmm0.k1(), zmm0)?;

    // Store back to memory
    a.mov(r8, arr.as_ptr() as u64)?;
    a.vmovdqu8(unsafe { ptr(r8) }, zmm0)?;

    a.ret()?;

    let ret = exec_asm::<u64>(a, 0x0)?;

    println!("{:?}", arr);

    assert_eq!(arr[0], arr[2]);

    Ok(())
}

#[test]
fn test_repr() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    let mut arr = vec![0u32; 16];
    arr[0] = 0x12345678; // 78 56 34 12 in memory

    // Load array into zmm0
    a.mov(r8, arr.as_ptr() as u64)?;
    // a.vmovdqu8(zmm0, ptr(r8))?;
    a.vmovdqu64(zmm0, unsafe { ptr(r8) })?;

    a.pextrq(rax, xmm0, 0)?;

    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;

    println!("0x{:x}", ret);

    // assert_eq!(arr[0], arr[2]);

    Ok(())
}

#[test]
fn test_and_byte_setz() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(eax, 0xffff_u32)?;
    a.mov(r8, 0xff_00_u64)?;
    a.and(r8b, 0xff)?;
    a.setz(al)?;

    a.ret()?;

    let ret = exec_asm::<u64>(a, 0x0)?;
    println!("ret: 0x{:x}", ret);
    assert_eq!(ret, 0xff01);

    Ok(())
}

fn exec_div_s(src1: i32, src2: i32) -> Result<i32> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(eax, src1)?;
    a.cdq()?;
    a.mov(r8d, src2)?;
    // This test intentionally emits hardware IDIV with a non-zero divisor.
    unsafe {
        a.idiv(r8d)?;
    }

    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;

    Ok(ret as i32)
}

fn exec_div_u(src1: u32, src2: u32) -> Result<u32> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(eax, src1)?;
    a.mov(r8d, src2)?;
    a.xor(rdx, rdx)?;
    // This test intentionally emits hardware DIV with a non-zero divisor.
    unsafe {
        a.div(r8d)?;
    }

    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;

    Ok(ret)
}

#[test]
fn test_div() -> Result<()> {
    let ret = exec_div_s(10, -1)?;
    assert_eq!(ret, -10);

    let ret = exec_div_u(1, 1)?;
    assert_eq!(ret, 1);

    let ret = exec_div_u((-12_i32) as u32, 3)?;
    println!("ret: {}", ret);
    println!("ret: {}", ret as i32);

    let ret = exec_div_s((-12_i32) as i32, 3)?;
    println!("ret: {}", ret);
    println!("ret: {}", ret as i32);

    Ok(())
}

#[test]
fn test_bt() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.xor(rax, rax)?;
    a.mov(rcx, 0b100_u64)?;
    a.bt(rcx, 2)?;
    a.setc(al)?;
    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    assert_eq!(ret, 1);

    Ok(())
}

#[test]
fn test_extract_inserti() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    // a.xor(rax, rax)?;
    a.mov(edi, 0x12345678_u32)?;
    a.vmovq(xmm0, rdi)?;
    a.vinserti64x2(zmm1, zmm1, xmm0, 1)?;
    a.vextracti64x2(xmm0, zmm1, 1)?;
    a.vmovq(rax, xmm0)?;
    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    assert_eq!(ret, 0x12345678);

    Ok(())
}

#[test]
fn test_vpcmpeqw() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    // a.xor(rax, rax)?;
    a.mov(rdi, 0x0123_4567_89ab_cdef_u64)?;
    a.vmovq(xmm1, rdi)?;
    a.mov(rdi, 0x4567_u64)?;
    a.vpbroadcastw(xmm2, edi)?;
    a.vpcmpeqw(k1, xmm1, xmm2)?;
    a.kmovd(eax, k1)?;
    a.tzcnt(eax, eax)?;
    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    println!("ret: {:0x}", ret);
    // assert_eq!(ret, 0x12345678);

    Ok(())
}

#[test]
fn test_vpcmpeqw_not_exists() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    // a.xor(rax, rax)?;
    a.mov(rdi, 0x0123_4567_89ab_cdef_u64)?;
    a.vmovq(xmm1, rdi)?;

    {
        // a.kxorq(k1, k1, k1)?;
        a.mov(rdi, 0xdead_u64)?;
        a.vpbroadcastw(xmm2, edi)?;
        a.vpcmpeqw(k1, xmm1, xmm2)?;
        a.kmovd(eax, k1)?;
        a.tzcnt(eax, eax)?;
    }

    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    println!("ret: {}", ret);
    // assert_eq!(ret, 0x12345678);

    Ok(())
}

#[test]
fn test_vpcmpuw() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    // a.xor(rax, rax)?;
    a.mov(rdi, 0x0123_4567_89ab_cdef_u64)?;
    a.vmovq(xmm1, rdi)?;

    {
        a.mov(rdi, 0x0000_u64)?;
        a.vpbroadcastw(xmm2, edi)?;
        a.vpcmpuw(k1, zmm1, zmm2, 0)?;
        a.kmovd(eax, k1)?;
        a.tzcnt(eax, eax)?;
    }

    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    println!("ret: {:0x}", ret);
    // assert_eq!(ret, 0x12345678);

    Ok(())
}

#[test]
fn test_bts() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.xor(rax, rax)?;
    a.bts(eax, 3)?;
    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    println!("ret: {:0b}", ret);
    // assert_eq!(ret, 0x12345678);

    Ok(())
}

#[test]
fn test_rsp_rbp_restore() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    let storage = [0_u8; 1024];

    let stor_ptr = storage.as_ptr() as u64;

    a.mov(rax, stor_ptr)?;
    a.mov(unsafe { qword_ptr(rax + 0) }, rsp)?;
    a.mov(unsafe { qword_ptr(rax + 8) }, rbp)?;

    a.mov(rsp, 0x0_u64)?;
    a.mov(rbp, 0x0_u64)?;
    // Do something...

    // Restore
    a.mov(rax, stor_ptr)?;
    a.mov(rsp, unsafe { qword_ptr(rax + 0) })?;
    a.mov(rbp, unsafe { qword_ptr(rax + 8) })?;

    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;

    println!("ret = {}", ret);

    Ok(())
}

#[test]
fn test_not_op() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    let storage = [0_u8; 1024];

    let stor_ptr = storage.as_ptr() as u64;

    a.xor(rax, rax)?;
    a.not(rax)?;

    a.ret()?;

    let ret = exec_asm::<u64>(a, 0x0)?;

    println!("ret = {:x}", ret);

    Ok(())
}

#[test]
fn test_variadic_bts() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    let n_bit = 3;

    a.xor(rax, rax)?;
    a.mov(rcx, n_bit as u64)?;
    a.bts(rax, rcx)?;
    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    println!("ret: {:0b}", ret);
    assert_eq!(ret, 1 << n_bit);

    Ok(())
}

#[test]
fn test_set_byte() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    let n_bit = 3;

    a.mov(rax, 0xffffff_u64)?;
    a.mov(rcx, 0xdeadu64)?;
    a.cmp(ecx, 0xdead_u32)?;
    a.sete(al)?;
    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    println!("ret: {:0b}", ret);
    // assert_eq!(ret, 1 << n_bit);

    Ok(())
}

#[test]
fn test_bl_bh_op() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(ebx, 0x1234_5678u32)?;
    a.mov(ebx, 0)?;
    a.add(bh, 0x4)?;
    a.add(bl, 0x2)?;
    a.add(bl, 0x2)?;
    a.add(bl, 0xff)?;
    a.add(bh, 0xff)?;
    a.cmp(bl, 1)?;

    a.mov(eax, ebx)?;
    a.cmove(bx, ax)?;
    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    println!("ret: {:0x}", ret);
    Ok(())
}

#[test]
fn test_btc() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(rax, 0b1100_1101_u64)?;
    a.mov(rcx, 1u64)?;
    a.btc(rax, rcx)?;
    a.mov(rcx, 5u64)?;
    a.btc(rax, rcx)?;

    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    println!("ret: {:0b}", ret);
    assert_eq!(ret, 0b1110_1111);

    Ok(())
}

#[test]
fn test_clz() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(eax, 0b00000000_10000000_00000000_00000000)?;
    a.lzcnt(eax, eax)?;
    // a.mov(rax, 0b1100_1100_u64)?;

    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    println!("ret: {}", ret);
    assert_eq!(ret, 8);

    Ok(())
}

#[test]
fn test_ctz() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(eax, 0b00000000_10000000_00000000_00000000)?;
    a.tzcnt(eax, eax)?;
    // a.mov(rax, 0b1100_1100_u64)?;

    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    println!("ret: {}", ret);
    assert_eq!(ret, 23);

    Ok(())
}

#[test]
fn test_popcnt() -> Result<()> {
    let mut a = CodeAssembler::new(64)?;

    a.mov(eax, 0b10010010)?;
    a.popcnt(eax, eax)?;
    // a.mov(rax, 0b1100_1100_u64)?;

    a.ret()?;

    let ret = exec_asm::<u32>(a, 0x0)?;
    println!("ret: {}", ret);
    assert_eq!(ret, 3);

    Ok(())
}
