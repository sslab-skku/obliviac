use std::{
    mem::{self, transmute},
    slice::{from_raw_parts, from_raw_parts_mut},
};

extern crate libc;
const PAGE_SIZE: usize = 4096;
// ...

fn main() {
    let code_page = unsafe {
        let page_ptr = libc::aligned_alloc(PAGE_SIZE, PAGE_SIZE) as *mut u8;
        println!("ret: {:p}", page_ptr);
        from_raw_parts_mut(page_ptr, PAGE_SIZE)
    };
    unsafe {
        let size = code_page.len();
        libc::mprotect(
            code_page.as_ptr() as *mut libc::c_void,
            size,
            libc::PROT_EXEC | libc::PROT_READ | libc::PROT_WRITE,
        );
    }

    println!("code_page: done");

    code_page.fill(0xc3);
    code_page[0] = 0x48; // mov RAX, 0x3
    code_page[1] = 0xc7;
    code_page[2] = 0xc0;
    code_page[3] = 0x03;
    code_page[4] = 0x00;
    code_page[5] = 0x00;
    code_page[6] = 0x00;
    let func_ptr = code_page.as_ptr();

    println!("Call func_ptr");

    let ret = unsafe {
        let func: fn() -> u64 = mem::transmute(func_ptr);
        func()
    };

    assert_eq!(ret, 0x3);
    println!("Expected ret({}) == 3", ret);
}
