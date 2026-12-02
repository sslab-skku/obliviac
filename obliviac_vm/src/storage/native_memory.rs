use crate::{compiler::VirtReg, prelude::*};
use core::slice;
use std::alloc::{alloc_zeroed, dealloc, handle_alloc_error, Layout};
use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};
use std::sync::Once;

use crate::compiler::CompilerTraits;

const ALIGN: usize = 64;
const PADDING: usize = 0x8000;

const ORAM_POOL_SIZE: usize = 1 << 30; // 1 GiB
const MAX_FIXED_ORAMS: usize = 4;

static ORAM_POOL_INIT: Once = Once::new();
static ORAM_POOL_ENABLED: AtomicBool = AtomicBool::new(false);
static ORAM_POOL_SLOT_COUNT: AtomicUsize = AtomicUsize::new(0);
static ORAM_POOL_ALLOC_COUNT: AtomicUsize = AtomicUsize::new(0);
static mut ORAM_POOL_SLOT_SIZES: [usize; MAX_FIXED_ORAMS] = [0; MAX_FIXED_ORAMS];

// Base pointer of the fixed 1 GiB ORAM pool, populated when `FIXED_ORAM_SIZE`
// is set. Exported as an unmangled C symbol so gdb can resolve it by name.
#[no_mangle]
pub static mut fixed_oram_pool_base: *mut u8 = std::ptr::null_mut();

#[no_mangle]
pub static mut fixed_oram_pool_end: *mut u8 = std::ptr::null_mut();

// Per-ORAM slot markers for the first 4 allocations. These let gdb map an
// accessed address back to a specific ORAM instance. ORAMs beyond index 3 are
// unmarked.
#[no_mangle]
pub static mut fixed_oram1_base: *mut u8 = std::ptr::null_mut();
#[no_mangle]
pub static mut fixed_oram1_end: *mut u8 = std::ptr::null_mut();
#[no_mangle]
pub static mut fixed_oram2_base: *mut u8 = std::ptr::null_mut();
#[no_mangle]
pub static mut fixed_oram2_end: *mut u8 = std::ptr::null_mut();
#[no_mangle]
pub static mut fixed_oram3_base: *mut u8 = std::ptr::null_mut();
#[no_mangle]
pub static mut fixed_oram3_end: *mut u8 = std::ptr::null_mut();
#[no_mangle]
pub static mut fixed_oram4_base: *mut u8 = std::ptr::null_mut();
#[no_mangle]
pub static mut fixed_oram4_end: *mut u8 = std::ptr::null_mut();

fn align_up(value: usize, align: usize) -> usize {
    value.div_ceil(align) * align
}

fn parse_fixed_oram_sizes(raw: &str) -> Option<[usize; MAX_FIXED_ORAMS]> {
    let mut parsed = Vec::new();
    for part in raw.split(',') {
        let part = part.trim();
        if part.is_empty() {
            continue;
        }
        let Ok(size) = part.parse::<usize>() else {
            eprintln!("[NativeMemory] invalid FIXED_ORAM_SIZE={raw:?}, ignoring");
            return None;
        };
        if size == 0 {
            eprintln!("[NativeMemory] invalid FIXED_ORAM_SIZE={raw:?}, ignoring");
            return None;
        }
        parsed.push(align_up(size, ALIGN));
    }

    if parsed.len() == 1 {
        parsed.resize(MAX_FIXED_ORAMS, parsed[0]);
    }
    if parsed.len() != MAX_FIXED_ORAMS {
        eprintln!(
            "[NativeMemory] FIXED_ORAM_SIZE expects 1 or {MAX_FIXED_ORAMS} entries, got {}; ignoring",
            parsed.len()
        );
        return None;
    }

    Some([parsed[0], parsed[1], parsed[2], parsed[3]])
}

fn fixed_oram_slot_offset(idx: usize) -> usize {
    let mut offset = 0;
    for i in 0..idx {
        offset += unsafe { ORAM_POOL_SLOT_SIZES[i] };
    }
    offset
}

fn try_oram_pool_alloc(sz: usize) -> Option<*mut u8> {
    ORAM_POOL_INIT.call_once(|| {
        let Ok(raw) = std::env::var("FIXED_ORAM_SIZE") else {
            return;
        };
        let Some(slot_sizes) = parse_fixed_oram_sizes(&raw) else {
            return;
        };
        let total_size = slot_sizes.iter().sum::<usize>();
        assert!(
            total_size <= ORAM_POOL_SIZE,
            "FIXED_ORAM_SIZE total ({total_size} B) exceeds pool size ({ORAM_POOL_SIZE} B)",
        );

        let layout =
            Layout::from_size_align(ORAM_POOL_SIZE, ALIGN).expect("invalid ORAM pool layout");
        let base = unsafe { alloc_zeroed(layout) };
        if base.is_null() {
            handle_alloc_error(layout);
        }
        unsafe {
            fixed_oram_pool_base = base;
            fixed_oram_pool_end = base.add(ORAM_POOL_SIZE);
            ORAM_POOL_SLOT_SIZES = slot_sizes;
        }
        ORAM_POOL_SLOT_COUNT.store(MAX_FIXED_ORAMS, Ordering::SeqCst);
        ORAM_POOL_ENABLED.store(true, Ordering::SeqCst);
        eprintln!(
            "[NativeMemory] ORAM pool base={base:p} fixed_sizes={slot_sizes:?} total={total_size} B (FIXED_ORAM_SIZE={raw})",
        );
    });

    if !ORAM_POOL_ENABLED.load(Ordering::SeqCst) {
        return None;
    }

    let idx = ORAM_POOL_ALLOC_COUNT.fetch_add(1, Ordering::SeqCst);
    let slot_count = ORAM_POOL_SLOT_COUNT.load(Ordering::SeqCst);
    assert!(
        idx < slot_count,
        "FIXED_ORAM_SIZE configured {slot_count} ORAM slots; requested slot #{idx}",
    );

    let offset = fixed_oram_slot_offset(idx);
    let slot_size = unsafe { ORAM_POOL_SLOT_SIZES[idx] };
    assert!(
        offset + slot_size <= ORAM_POOL_SIZE,
        "ORAM pool exhausted: slot #{idx} would exceed 1 GiB capacity",
    );

    let base = unsafe { fixed_oram_pool_base };
    let ptr = unsafe { base.add(offset) };
    let end = unsafe { ptr.add(slot_size) };
    unsafe {
        match idx {
            0 => {
                fixed_oram1_base = ptr;
                fixed_oram1_end = end;
            }
            1 => {
                fixed_oram2_base = ptr;
                fixed_oram2_end = end;
            }
            2 => {
                fixed_oram3_base = ptr;
                fixed_oram3_end = end;
            }
            3 => {
                fixed_oram4_base = ptr;
                fixed_oram4_end = end;
            }
            _ => {}
        }
    }
    eprintln!(
        "[NativeMemory] ORAM #{idx} at {ptr:p} offset={offset:#x} slot_size={slot_size} requested_size={sz}"
    );
    Some(ptr)
}

// 64bytes aligned memory
pub struct NativeMemory {
    ptr: *mut u8,
    layout: Layout,
    _sz_exp: u32,
    from_pool: bool,
}

impl NativeMemory {
    pub fn new(sz_exp: u32) -> Self {
        let sz = 1usize << sz_exp;

        if let Some(ptr) = try_oram_pool_alloc(sz) {
            return Self {
                ptr,
                layout: Layout::from_size_align(1, 1).unwrap(),
                _sz_exp: sz_exp,
                from_pool: true,
            };
        }

        let layout = Layout::from_size_align(sz + 2 * PADDING, ALIGN).expect("invalid layout");
        let ptr = unsafe { alloc_zeroed(layout).add(PADDING) };
        if ptr.is_null() {
            handle_alloc_error(layout);
        }

        Self {
            ptr,
            layout,
            _sz_exp: sz_exp,
            from_pool: false,
        }
    }

    pub fn offset_mask(&self) -> u64 {
        self.size() as u64 - 1
    }

    pub fn as_slice<T>(&self) -> &[T] {
        unsafe {
            slice::from_raw_parts(
                self.as_ptr() as *mut T,
                self.size() / std::mem::size_of::<T>(),
            )
        }
    }

    pub fn as_mut_slice<T>(&mut self) -> &mut [T] {
        unsafe {
            slice::from_raw_parts_mut(
                self.as_ptr() as *mut T,
                self.size() / std::mem::size_of::<T>(),
            )
        }
    }

    pub fn as_slice_u8(&self) -> &[u8] {
        unsafe { slice::from_raw_parts(self.as_ptr() as *mut u8, self.size()) }
    }

    pub fn as_slice_u32(&self) -> &[u32] {
        unsafe { slice::from_raw_parts(self.as_ptr() as *const u32, self.size() / 4) }
    }

    pub fn as_mut_slice_u8(&mut self) -> &mut [u8] {
        unsafe { slice::from_raw_parts_mut(self.as_ptr() as *mut u8, self.size()) }
    }

    pub fn as_mut_slice_u32(&mut self) -> &mut [u32] {
        unsafe { slice::from_raw_parts_mut(self.as_ptr() as *mut u32, self.size() / 4) }
    }

    pub fn size(&self) -> usize {
        1 << self._sz_exp
    }

    pub fn as_ptr(&self) -> *const u8 {
        self.ptr
    }
}

impl Drop for NativeMemory {
    fn drop(&mut self) {
        // unsafe { dealloc(self.ptr, self.layout) };
        let _ = self.from_pool;
    }
}

#[test]
fn le_bytes_test() {
    let mut ram = NativeMemory::new(10);
    let ms_u32 = ram.as_mut_slice_u32();
    ms_u32[0..2].copy_from_slice(&[0x12345678, 0x9abcdef0]);
    let s_u8: &[u8] = ram.as_slice();
    let s_u32 = ram.as_slice_u32();

    s_u32[0..2].iter().for_each(|x| {
        println!("{:x}", x);
    });

    s_u8[0..8].iter().for_each(|x| {
        println!("{:x}", x);
    });
}
