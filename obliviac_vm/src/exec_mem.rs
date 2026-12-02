extern crate libc;
const PAGE_SIZE: usize = 4096;
// use std::os::raw::c_void;

use anyhow::{bail, Result};
use bytes::Bytes;
use iced_x86::code_asm::CodeAssembler;

pub struct ExecMem<'m> {
    mem: &'m mut [u8],
}

impl Drop for ExecMem<'_> {
    fn drop(&mut self) {
        unsafe {
            libc::free(self.mem.as_ptr() as *mut libc::c_void);
        }
    }
}

impl ExecMem<'_> {
    const MAX_PAGE_NUM: usize = (1 << 20);

    pub fn from_slice(slice: &[u8]) -> Result<Self> {
        let mut exec_mem = Self::with_capacity(slice.len())?;
        exec_mem.write(0, slice)?;
        Ok(exec_mem)
    }

    pub fn from_bytes(bytes: Bytes) -> Result<Self> {
        let mut mem = Self::with_capacity(bytes.len())?;
        mem.write(0, bytes.iter().as_slice())?;
        Ok(mem)
    }

    pub fn with_capacity(size: usize) -> Result<Self> {
        Self::new((size / PAGE_SIZE) + 1)
    }

    fn libc_aligned_alloc(page_num: usize) -> Result<&'static mut [u8]> {
        use std::slice::from_raw_parts_mut;
        let mem = unsafe {
            let page_ptr = libc::aligned_alloc(PAGE_SIZE, PAGE_SIZE * page_num) as *mut u8;
            if page_ptr.is_null() {
                bail!("Failed to allocate memory");
            }
            from_raw_parts_mut(page_ptr, PAGE_SIZE * page_num)
        };
        Ok(mem)
    }

    pub fn new(page_num: usize) -> Result<Self> {
        if page_num > Self::MAX_PAGE_NUM {
            bail!("page_num should be less than {}", Self::MAX_PAGE_NUM);
        }
        let mem = Self::libc_aligned_alloc(page_num)?;

        // Make it executable
        unsafe {
            let size = mem.len();
            libc::mprotect(
                mem.as_ptr() as *mut libc::c_void,
                size,
                libc::PROT_EXEC | libc::PROT_READ | libc::PROT_WRITE,
            );
        }
        Ok(Self { mem })
    }

    pub fn write(&mut self, offset: usize, data: &[u8]) -> Result<usize> {
        if offset + data.len() > self.mem.len() {
            bail!("{} Out of memory", file!());
        }
        self.mem[offset..offset + data.len()].copy_from_slice(data);
        Ok(offset + data.len())
    }

    pub fn write_asm(&mut self, offset: usize, asm: &mut CodeAssembler) -> Result<usize> {
        let base_addr = self.mem.as_ptr() as u64 + offset as u64;
        let asm_vec = asm.assemble(base_addr)?;
        self.write(offset, asm_vec.as_slice())
    }

    /// Write a ret instruction at the given offset
    pub fn write_ret(&mut self, offset: usize) -> Result<usize> {
        let asm_vec = vec![0xc3];
        self.write(offset, asm_vec.as_slice())
    }

    pub fn call_q<T>(&self, offset: usize, a0: u64) -> T {
        use std::mem::transmute;
        unsafe {
            let func_ptr = self.mem.as_ptr().add(offset);
            let func: fn(a0: u64) -> T = transmute(func_ptr);
            func(a0)
        }
    }

    pub fn call_qq<T>(&self, offset: usize, a0: u64, a1: u64) -> T {
        use std::mem::transmute;
        unsafe {
            let func_ptr = self.mem.as_ptr().add(offset);
            let func: fn(a0: u64, a1: u64) -> T = transmute(func_ptr);
            func(a0, a1)
        }
    }

    pub fn call_qqq<T>(&self, offset: usize, a0: u64, a1: u64, a2: u64) -> T {
        use std::mem::transmute;
        unsafe {
            let func_ptr = self.mem.as_ptr().add(offset);
            let func: fn(a0: u64, a1: u64, a2: u64) -> T = transmute(func_ptr);
            func(a0, a1, a2)
        }
    }

    pub fn call0<T>(&self, offset: usize) -> T {
        use std::mem::transmute;
        unsafe {
            let func_ptr = self.mem.as_ptr().add(offset);
            let func: fn() -> T = transmute(func_ptr);
            func()
        }
    }

    pub fn call_no_args<T>(&self, offset: usize) -> T {
        use std::mem::transmute;
        unsafe {
            let func_ptr = self.mem.as_ptr().add(offset);
            let func: fn() -> T = transmute(func_ptr);
            func()
        }
    }

    // pub fn call_with_cvoid_arg<T>(&self, offset: usize, ptr: *const c_void) -> T {
    //     // use std::mem::transmute;
    //     todo!();
    // }
    pub fn call_with_u64_slice_arg<T>(&self, offset: usize, slice: &[u64]) -> T {
        use std::mem::transmute;
        unsafe {
            let func_ptr = self.mem.as_ptr().add(offset);
            let func: fn(arr: *const u64, len: usize) -> T = transmute(func_ptr);
            func(slice.as_ptr(), slice.len())
        }
    }
    pub fn call_with_u32_slice_arg<T>(&self, offset: usize, slice: &[u32]) -> T {
        use std::mem::transmute;
        unsafe {
            let func_ptr = self.mem.as_ptr().add(offset);
            let func: fn(arr: *const u32, len: usize) -> T = transmute(func_ptr);
            func(slice.as_ptr(), slice.len())
        }
    }
}

#[no_mangle]
#[inline(never)]
pub extern "C" fn single_step_entry() {}

pub trait ObvCall {
    fn base_ptr(&self) -> *const u8;
    fn obv_call0(&self, offset: usize) -> u32 {
        use std::mem::transmute;
        unsafe {
            let func_ptr = self.base_ptr().add(offset);
            let func: fn() -> u32 = transmute(func_ptr);
            single_step_entry();
            func()
        }
    }

    fn obv_call1(&self, offset: usize, a0: u32) -> u32 {
        use std::mem::transmute;
        unsafe {
            let func_ptr = self.base_ptr().add(offset);
            let func: fn(a0: u32) -> u32 = transmute(func_ptr);
            single_step_entry();
            func(a0)
        }
    }

    fn obv_call2(&self, offset: usize, a0: u32, a1: u32) -> u32 {
        use std::mem::transmute;
        unsafe {
            let func_ptr = self.base_ptr().add(offset);
            let func: fn(a0: u32, a1: u32) -> u32 = transmute(func_ptr);
            single_step_entry();
            func(a0, a1)
        }
    }

    fn obv_call3(&self, offset: usize, a0: u32, a1: u32, a2: u32) -> u32 {
        use std::mem::transmute;
        unsafe {
            let func_ptr = self.base_ptr().add(offset);
            let func: fn(a0: u32, a1: u32, a2: u32) -> u32 = transmute(func_ptr);
            single_step_entry();
            func(a0, a1, a2)
        }
    }
}

impl ObvCall for ExecMem<'_> {
    fn base_ptr(&self) -> *const u8 {
        self.mem.as_ptr()
    }
}

pub trait ToExecMem {
    fn to_exec_mem(&self) -> Result<ExecMem>;
}

impl ToExecMem for Vec<u8> {
    fn to_exec_mem(&self) -> Result<ExecMem> {
        ExecMem::from_slice(self.as_slice())
    }
}

/*****************************************************************************************************/

#[cfg(test)]
mod exec_mem_test {
    use anyhow::Result;
    use bytes::{BufMut, BytesMut};
    use rand::Rng;
    use std::vec;

    use super::*;
    #[test]
    fn test_jit_mem() -> Result<()> {
        let mut code_bytes = vec![0u8; 30];
        /* mov RAX, 0x3 */
        // mov RAX ...
        code_bytes[0] = 0x48;
        code_bytes[1] = 0xc7;
        code_bytes[2] = 0xc0;
        // ....... 0x3
        code_bytes[3] = 0x03;
        code_bytes[4] = 0x00;
        code_bytes[5] = 0x00;
        code_bytes[6] = 0x00;

        // ret
        code_bytes[7] = 0xc3;

        let ret = ExecMem::from_slice(code_bytes.as_slice())?.call_no_args::<u64>(0);

        assert_eq!(ret, 0x3);
        Ok(())
    }

    #[test]
    fn test_jit_mem_with_bytes_mut() -> Result<()> {
        let mut buf = BytesMut::with_capacity(20);
        buf.put_u8(0x48);
        buf.put_u8(0xc7);
        buf.put_u8(0xc0);
        buf.put_u8(0x03);
        buf.put_u8(0x00);
        buf.put_u8(0x00);
        buf.put_u8(0x00);
        buf.put_u8(0xc3);

        let ret = ExecMem::from_slice(buf.iter().as_slice())?.call_no_args::<u64>(0);
        assert_eq!(ret, 0x3);
        Ok(())
    }

    #[test]
    fn test_call_with_u32_slice() -> Result<()> {
        use iced_x86::code_asm::*;
        let mut exec_mem = ExecMem::new(1)?;

        let mut a = CodeAssembler::new(64)?;
        let mut l1 = a.create_label();
        a.mov(rax, 0x0u64)?;
        a.mov(rcx, 0x0u64)?; // arg1: len
        a.set_label(&mut l1)?;
        a.mov(edx, unsafe { dword_ptr(rdi + rcx * 4) })?;
        a.add(rax, rdx)?;
        a.inc(ecx)?;
        a.cmp(ecx, esi)?;
        unsafe { a.jl(l1)? };
        a.ret()?;

        let bytes = a.assemble(0x0)?;
        exec_mem.write(0, &bytes)?;

        let rand_slice = {
            let mut rng = rand::rng();
            let mut slice = vec![0u32; 30];
            (0..30).for_each(|i| {
                slice[i] = rng.random_range(0..=1000);
            });
            slice
        };
        let sum = rand_slice.iter().sum::<u32>();
        let ret = exec_mem.call_with_u32_slice_arg::<u32>(0, &rand_slice);
        assert_eq!(ret, sum);
        Ok(())
    }

    #[test]
    fn test_aligned_alloc_max_page() -> Result<()> {
        let n_exp = 25;
        let _mem = ExecMem::libc_aligned_alloc(1 << n_exp)?;
        println!("{:x}", _mem.len() / PAGE_SIZE);
        Ok(())
    }

    #[test]
    fn test_max_num_page() -> Result<()> {
        let mut code_bytes = [0u8; 30];
        code_bytes.fill(0xc3);
        code_bytes[0] = 0x48; // mov RAX, 0x3
        code_bytes[1] = 0xc7;
        code_bytes[2] = 0xc0;
        code_bytes[3] = 0x03;
        code_bytes[4] = 0x00;
        code_bytes[5] = 0x00;
        code_bytes[6] = 0x00;

        fn test_exec_mem(page_num: usize, code_bytes: Vec<u8>) -> Result<()> {
            let mut exec_mem = ExecMem::new(page_num)?;
            exec_mem.write(0, code_bytes.clone().as_slice())?;
            let ret = exec_mem.call_no_args::<u64>(0);
            if ret != 0x3 {
                bail!("ret({}) != 3", ret);
            }
            Ok(())
        }

        const MAX: usize = ExecMem::MAX_PAGE_NUM;
        for i in 1..=MAX {
            test_exec_mem(i, code_bytes.to_vec())?;
        }

        test_exec_mem(MAX + 1, code_bytes.to_vec()).expect_err("Should fail");

        Ok(())
    }
}
