use core::fmt;
use std::{ffi::CString, fmt::Display};

use super::*;
use anyhow::Ok;
use iced_x86::code_asm::*;
use memoffset::offset_of;

macro_rules! addr {
    ($id:expr) => {{
        (&($id) as *const _) as u64
    }};
}

#[derive(Copy, Clone)]
#[repr(align(128))]
pub struct LogItem {
    info: *const u8,
    data: [u8; 64],
    len: u64,
}

impl LogItem {
    pub fn info(&self) -> String {
        use std::ffi::CStr;
        unsafe { CStr::from_ptr(self.info as *const i8) }
            .to_string_lossy()
            .to_string()
    }

    pub fn data(&self) -> &[u8] {
        &self.data[..self.len as usize]
    }

    fn pretty_string(&self) -> String {
        let info_str = self.info();
        let info_toks = info_str.trim().split(" ").collect::<Vec<_>>();
        let mut s = String::new();
        let data = self
            .data
            .iter()
            .take(self.len as usize)
            .copied()
            .collect::<Vec<_>>();

        let dss: Vec<String> = match info_toks[0] {
            "32:x" => data
                .chunks(4)
                .map(|c| u32::from_le_bytes(c.try_into().unwrap()))
                .map(|x| format!("{:08x}", x))
                .collect::<Vec<_>>(),
            "64:x" => data
                .chunks(8)
                .map(|c| u64::from_le_bytes(c.try_into().unwrap()))
                .map(|x| format!("{:016x}", x))
                .collect::<Vec<_>>(),
            "32:u" => data
                .chunks(4)
                .map(|c| u32::from_le_bytes(c.try_into().unwrap()))
                .map(|x| format!("{:3}", x))
                .collect::<Vec<_>>(),
            "64:u" => data
                .chunks(8)
                .map(|c| u64::from_le_bytes(c.try_into().unwrap()))
                .map(|x| format!("{:3}", x))
                .collect::<Vec<_>>(),
            "32:i" => data
                .chunks(4)
                .map(|c| u32::from_le_bytes(c.try_into().unwrap()))
                .map(|x| format!("{:3}", x as i32))
                .collect::<Vec<_>>(),
            "64:i" => data
                .chunks(8)
                .map(|c| u64::from_le_bytes(c.try_into().unwrap()))
                .map(|x| format!("{:3}", x as i64))
                .collect::<Vec<_>>(),
            _ => data
                .iter()
                .take(self.len as usize)
                .map(|x| format!("{:02x}", x))
                .collect::<Vec<_>>(),
        };

        s.push_str(&format!("{}\n > {}", info_str, dss.join(" ")));
        s
    }
}

impl Display for LogItem {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        use std::ffi::CStr;

        let info_str = unsafe { CStr::from_ptr(self.info as *const i8) };

        let s = format!(
            "{}: {}",
            info_str.to_string_lossy(),
            self.data
                .iter()
                .take(self.len as usize)
                .map(|x| format!("{:02x} ", x))
                .collect::<Vec<_>>()
                .join("")
        );
        write!(f, "{}", s)
    }
}

impl Default for LogItem {
    fn default() -> Self {
        Self {
            info: "-".as_ptr(),
            data: [0; 64],
            len: 0,
        }
    }
}

pub struct AsmLogger {
    idx: u32,

    logs: [LogItem; 1024],
    _tmp1: u64,
    _tmp2: u64,

    cstr_pool: Vec<CString>,
}

impl AsmLogger {
    pub fn new() -> Self {
        let logs = [LogItem::default(); 1024];

        Self {
            idx: 0,
            logs,
            _tmp1: 0,
            _tmp2: 0,
            cstr_pool: vec![],
        }
    }

    pub fn log_strings(&self) -> Vec<String> {
        self.logs
            .iter()
            .take(self.idx as usize)
            .map(|log| log.to_string())
            .collect::<Vec<_>>()
    }

    pub fn logs(&self) -> &[LogItem] {
        &self.logs[..self.idx as usize]
    }

    pub fn pretty_logs(&self) -> String {
        self.logs()
            .iter()
            .map(|log| log.pretty_string())
            .collect::<Vec<_>>()
            .join("\n")
    }
}

impl Default for AsmLogger {
    fn default() -> Self {
        Self::new()
    }
}

impl LoggerCompilerExt for Compiler {}

pub trait LoggerCompilerExt: CompilerTraits {
    fn log_reg512(&self, log: &mut AsmLogger, info: String, val: &Reg512) -> Result<()> {
        let r_idx = self.ralloc()?;
        let r_ptr = self.ralloc()?;
        let r_tmp = self.ralloc()?;

        let info_cstr = CString::new(info)?;

        self.asm(|a| unsafe {
            a.mov(r_ptr.q, addr!(log.idx))?;
            a.mov(r_idx.q, qword_ptr(r_ptr.q))?;

            // &logs[i]
            a.mov(r_ptr.q, addr!(log.logs))?;
            a.mov(r_tmp.q, r_idx.q)?;
            a.shl(r_tmp.q, 7)?;
            a.add(r_ptr.q, r_tmp.q)?;

            // info
            a.mov(r_tmp.q, info_cstr.as_ptr() as u64)?;
            log.cstr_pool.push(info_cstr);
            a.mov(qword_ptr(r_ptr.q + offset_of!(LogItem, info)), r_tmp.q)?;

            // data
            // a.mov(r_tmp.q, val.q)?;
            a.vmovdqu64(qword_ptr(r_ptr.q + offset_of!(LogItem, data)), val.z)?;

            // len
            a.mov(r_tmp.q, 64_u64)?;
            a.mov(qword_ptr(r_ptr.q + offset_of!(LogItem, len)), r_tmp.q)?;

            a.inc(r_idx.q)?;
            a.mov(r_ptr.q, addr!(log.idx))?;
            a.mov(qword_ptr(r_ptr.q), r_idx.q)
        })?;
        Ok(())
    }
    fn log_reg64(&self, log: &mut AsmLogger, info: String, val: &Reg64) -> Result<()> {
        let r_idx = self.ralloc()?;
        let r_ptr = self.ralloc()?;
        let r_tmp = self.ralloc()?;

        let info_cstr = CString::new(info)?;

        self.asm(|a| unsafe {
            a.mov(r_ptr.q, addr!(log.idx))?;
            a.mov(r_idx.q, qword_ptr(r_ptr.q))?;

            // &logs[i]
            a.mov(r_ptr.q, addr!(log.logs))?;
            a.mov(r_tmp.q, r_idx.q)?;
            a.shl(r_tmp.q, 7)?;
            a.add(r_ptr.q, r_tmp.q)?;

            // info
            a.mov(r_tmp.q, info_cstr.as_ptr() as u64)?;
            log.cstr_pool.push(info_cstr);
            a.mov(qword_ptr(r_ptr.q + offset_of!(LogItem, info)), r_tmp.q)?;

            // data
            a.mov(r_tmp.q, val.q)?;
            a.mov(qword_ptr(r_ptr.q + offset_of!(LogItem, data)), r_tmp.q)?;

            // len
            a.mov(r_tmp.q, 8_u64)?;
            a.mov(qword_ptr(r_ptr.q + offset_of!(LogItem, len)), r_tmp.q)?;

            a.inc(r_idx.q)?;
            a.mov(r_ptr.q, addr!(log.idx))?;
            a.mov(qword_ptr(r_ptr.q), r_idx.q)
        })?;
        Ok(())
    }
}

#[test]
fn test_logger() -> Result<()> {
    let mut logger = AsmLogger::new();

    let c = Compiler::new_dbg();
    let r1 = c.ralloc()?;

    for i in 0..10 {
        c.mov_u32(r1.d, i as u32)?;
        c.log_reg64(&mut logger, format!("32:x   Test {}", i), &r1)?;
        c.r512_broadcast_d(Reg512::zmm(0), &r1)?;
        c.log_reg512(&mut logger, format!("32:i   Test {}", i), &Reg512::zmm(0))?;
    }
    c.ret()?;

    let em = c.create_exec_mem()?;
    let ret = em.obv_call0(0);

    println!("{}", ret);

    println!("{:?}", logger.idx);

    // for i in 0..logger.idx {
    //     println!("len: {}", logger.logs[i as usize].len);
    //     println!("&len: {}", &logger.logs[i as usize].len as *const _ as u64);
    // }

    println!("{}", logger.pretty_logs());
    // println!("{}", logger.log_strings().join("\n"));

    // assert_eq!(logger.log_strings(), vec!["test: 00"]);
    Ok(())
}
