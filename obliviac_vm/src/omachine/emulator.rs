use std::{cell::RefCell, collections::HashMap, ops::Range, rc::Rc, time::Duration};

use crate::oarch::{
    codec::{ObvFromBytes, ObvToBytes, Program},
    opcode::OpCode,
};
use anyhow::{anyhow, bail, Context, Result};
use log::info;
use num_traits::{FromPrimitive, PrimInt};

#[derive(Default)]
pub struct Config {
    limit_exec_cycles: Option<usize>,
    delay: Option<Duration>,
    trace_op: bool,
}

impl Config {
    pub fn set_limit_exec_cycles(&mut self, limit_exec_cycles: usize) -> &mut Self {
        self.limit_exec_cycles = Some(limit_exec_cycles);
        self
    }
    pub fn set_delay_ms(&mut self, delay_ms: u64) -> &mut Self {
        self.delay = Some(Duration::from_millis(delay_ms));
        self
    }
    pub fn set_trace_op(&mut self, trace_op: bool) -> &mut Self {
        self.trace_op = trace_op;
        self
    }
}

pub type TraceFn = Box<dyn Fn(&Emulator) -> Result<Option<EmulatorSnapshot>>>;
// pub type TraceFn = Box<dyn Fn(&Emulator) -> Result<()>>;

#[derive(Clone)]
pub struct EmulatorSnapshot {
    pub info: HashMap<String, String>,
    pub stack: Rc<Vec<u32>>,
    pub frame_stack: Rc<Vec<u32>>,
    pub data: Rc<Vec<u8>>,
    pub data_range: Range<usize>,
    pub ip: usize,
    pub bp: usize,
    pub sp: usize,
}

impl EmulatorSnapshot {
    pub fn set_info(&mut self, key: &str, msg: &str) {
        self.info.insert(key.to_string(), msg.to_string());
    }

    pub fn get_info(&self, key: &str) -> Option<&String> {
        self.info.get(key)
    }

    pub fn read_data(&self, addr: usize, len: usize) -> Result<&[u8]> {
        let base = self.data_range.start;
        let end = self.data_range.end;
        if addr < base || addr + len > end {
            bail!("Data out of bounds: {}..{}", addr, addr + len);
        }
        Ok(&self.data[addr - base..addr + len - base])
    }
}

#[derive(Default)]
pub struct EmulatorTrace {
    pub max_fp: usize,
    pub max_sp: usize,
    pub max_data_addr: usize,
    pub trace_fn: Option<TraceFn>,
    snapshots: RefCell<Vec<EmulatorSnapshot>>,
}

impl EmulatorTrace {
    pub fn trace_data_access(&mut self, addr: usize) {
        self.max_data_addr = self.max_data_addr.max(addr);
    }
    pub fn trace_frame_access(&mut self, fp: usize) {
        self.max_fp = self.max_fp.max(fp);
    }

    pub fn trace_stack_access(&mut self, sp: usize) {
        self.max_sp = self.max_sp.max(sp);
    }

    pub fn max_data_addr(&self) -> usize {
        self.max_data_addr
    }

    pub fn calc_required_data_size(&self) -> usize {
        self.max_data_addr + 1
    }

    pub fn max_fp(&self) -> usize {
        self.max_fp
    }

    pub fn set_trace_fn(&mut self, trace_fn: TraceFn) {
        self.trace_fn = Some(trace_fn);
    }

    pub fn run_trace_fn(&self, emu: &Emulator) -> Result<()> {
        if let Some(trace_fn) = &self.trace_fn {
            let snapshot = trace_fn(emu)?;
            if let Some(snapshot) = snapshot {
                self.snapshots.borrow_mut().push(snapshot);
            }
        }
        Ok(())
    }

    pub fn read_snapshots(&self) -> Vec<EmulatorSnapshot> {
        self.snapshots.borrow().clone()
    }
}

pub struct Emulator {
    stack: Vec<u32>,
    pub frame_stack: Vec<u32>,
    pub code: Vec<u8>,
    pub data: Vec<u8>,
    prog: Program,
    bp: usize,
    sp: usize,
    ip: usize,
    config: Config,

    pub trace: Box<EmulatorTrace>,
}

impl Emulator {
    pub fn new(prog: &Program) -> Self {
        Self {
            stack: vec![],
            frame_stack: vec![],
            code: prog.code_bytes().clone(),
            data: prog.data_bytes().clone(),
            bp: 0,
            sp: 0,
            ip: 0,
            trace: Box::new(EmulatorTrace::default()),
            config: Config::default(),
            prog: prog.clone(),
        }
    }

    pub fn snapshot(&self, data_range: Range<usize>) -> EmulatorSnapshot {
        EmulatorSnapshot {
            info: HashMap::new(),
            stack: Rc::new(self.stack[0..self.sp].to_vec()),
            frame_stack: Rc::new(self.frame_stack.to_vec()),
            data: Rc::new(self.data[data_range.start..data_range.end].to_vec()),
            data_range,
            ip: self.ip,
            bp: self.bp,
            sp: self.sp,
        }
    }

    pub fn set_config(&mut self, config: Config) {
        self.config = config;
    }

    pub fn config(&mut self) -> &mut Config {
        &mut self.config
    }

    pub fn call0(&mut self, label: &str) -> Result<u32> {
        let addr = self.prog.code_sym(label)?;
        self.ip = addr;
        self.bp = self.sp;
        let ret = self.exec()?;
        Ok(ret.unwrap_or(0))
    }

    pub fn call(&mut self, label: &str, args: &[u32]) -> Result<u32> {
        let label = if !label.starts_with("@") {
            format!("@{}", label)
        } else {
            label.to_string()
        };
        let addr = self.prog.code_sym(&label)?;
        self.ip = addr;
        self.sp = 0;
        for arg in args {
            self.stack_push(*arg);
        }
        self.bp = self.sp;
        let ret = self.exec()?;
        Ok(ret.unwrap_or(0))
    }

    pub fn info_registers(&self) -> String {
        format!("i/b/s: {:?}", (self.ip, self.bp, self.sp))
    }

    pub fn report_max_stack_size(&self) -> usize {
        self.stack.len() * std::mem::size_of::<u32>()
    }
    pub fn report_max_frame_size(&self) -> usize {
        if (self.trace.max_fp > 0) {
            self.trace.max_fp * std::mem::size_of::<u32>()
        } else {
            std::mem::size_of::<u32>()
        }
    }
    pub fn report_max_data_size(&self) -> usize {
        self.trace.max_data_addr + 1
    }

    pub fn stack_all(&self) -> Vec<u32> {
        self.stack.clone()
        // self.stack[0..self.sp].to_vec()
    }

    pub fn stack_bottom(&self, n: usize) -> Vec<u32> {
        self.stack.iter().take(n).copied().collect()
    }

    pub fn read_top(&self, n: usize) -> Vec<u32> {
        let top = self.sp.min(self.stack.len());
        let bottom = top.saturating_sub(n);
        self.stack[bottom..top]
            .to_vec()
            .iter()
            .rev()
            .copied()
            .collect()
    }

    pub fn read_op(&self) -> OpCode {
        OpCode::from_u8(self.code[self.ip]).unwrap()
    }
    pub fn ip(&self) -> usize {
        self.ip
    }

    fn info_stack(&self, _smsg_len: usize) -> String {
        let sp = self.sp;
        let bp = self.bp;
        // let mut st_msg = format!("{:?}", self.stack[0..sp].to_vec());
        let base = bp.saturating_sub(4);

        fn fmt_stack_slice(st: &[u32], base: usize, len: usize) -> String {
            let base = base.min(st.len());
            st[base..(base + len).min(st.len())]
                .iter()
                .map(|x| format!("{:02x}", x))
                .collect::<Vec<_>>()
                .join(" ")
        }

        let args_str = fmt_stack_slice(&self.stack, base, bp - base);
        let locals_str = fmt_stack_slice(&self.stack, bp, 7);
        let top_str = fmt_stack_slice(&self.stack, sp.saturating_sub(2), 2);
        format!(
            "args: {:<10} locals: {:<50} top: {:<10}",
            args_str, locals_str, top_str
        )
    }

    pub fn exec(&mut self) -> Result<Option<u32>> {
        let mut cycles = 0;
        while self.ip < self.code.len() {
            cycles += 1;
            if let Some(limit) = self.config.limit_exec_cycles {
                if cycles > limit {
                    bail!("Execution limit reached: {}", self.info_registers());
                }
            }

            if self.config.trace_op {
                if let Some(delay) = self.config.delay {
                    std::thread::sleep(delay);
                }
            }

            if let Err(e) = self.trace.run_trace_fn(self) {
                bail!("Error running trace fn: {}", e);
            };

            let op_raw = self.code[self.ip];
            let op = match OpCode::from_u8(op_raw) {
                Some(op) => op,
                None => {
                    bail!(
                        "Failed to parse opcode '{}': \n {}",
                        op_raw,
                        self.info_registers()
                    );
                }
            };
            self.ip += 1;
            let should_exit = match op {
                OpCode::EXIT => break,
                _ => self.handle_opcode(op)?,
            };
            if should_exit {
                break;
            }
        }
        Ok(self.stack_top())
    }

    pub fn op_unary(&mut self, op_fn: impl Fn(u32) -> u32) -> Result<()> {
        let s0 = self.stack_pop();
        let res = op_fn(s0);
        self.stack_push(res);
        Ok(())
    }

    pub fn op_binary_u<I: Into<u32>>(&mut self, op_fn: impl Fn(u32, u32) -> I) -> Result<()> {
        let s0 = self.stack_pop();
        let s1 = self.stack_pop();
        let res = op_fn(s1, s0);
        self.stack_push(res.into());
        Ok(())
    }

    pub fn op_binary_s<I: Into<i32>>(&mut self, op_fn: impl Fn(i32, i32) -> I) -> Result<()> {
        let s0 = self.stack_pop();
        let s1 = self.stack_pop();
        let res: i32 = op_fn(s1 as i32, s0 as i32).into();
        self.stack_push(res as u32);
        Ok(())
    }

    pub fn fetch_imm<T: ObvFromBytes>(&mut self) -> T {
        let size = std::mem::size_of::<T>();
        let bytes = self.code[self.ip..self.ip + size].to_vec();
        let imm = T::from_bytes(&bytes);
        self.ip += size;
        imm
    }

    pub fn fetch_imm32(&mut self) -> u32 {
        self.fetch_imm::<u32>()
    }

    pub fn fetch_imm16(&mut self) -> u16 {
        self.fetch_imm::<u16>()
    }

    pub fn fetch_imm8(&mut self) -> u8 {
        self.fetch_imm::<u8>()
    }

    pub fn mem_write(&mut self, addr: usize, data: &[u8]) {
        self.data[addr..addr + data.len()].copy_from_slice(data);
    }

    pub fn mem_read(&self, addr: usize, size: usize) -> &[u8] {
        &self.data[addr..addr + size]
    }

    pub fn sym(&self, sym: &str) -> Option<usize> {
        self.prog.sym(sym).ok()
    }

    pub fn write<T: ObvToBytes>(&mut self, sym: &str, val: &[T]) -> Result<()> {
        let addr = self.sym(sym).ok_or(anyhow!("Symbol not found: {}", sym))?;
        self.mem_write(
            addr,
            &val.iter().flat_map(|x| x.to_bytes()).collect::<Vec<_>>(),
        );
        Ok(())
    }

    pub fn read<T: ObvFromBytes>(&mut self, sym: &str, len: usize) -> Result<Vec<T>> {
        let addr = self.sym(sym).ok_or(anyhow!("Symbol not found: {}", sym))?;
        let size = std::mem::size_of::<T>();
        info!(
            "Reading {} bytes from symbol '{}' at addr 0x{:x}",
            len * size,
            sym,
            addr
        );
        let data = self.mem_read(addr, len * size);
        Ok(data.chunks_exact(size).map(T::from_bytes).collect())
    }

    pub fn stack_pop(&mut self) -> u32 {
        if self.sp == 0 {
            panic!("Stack underflow");
        }
        self.sp -= 1;
        self.stack[self.sp]
    }

    pub fn stack_push(&mut self, val: u32) {
        if self.sp == self.stack.len() {
            self.stack.push(val);
            self.sp += 1;
        } else {
            self.stack[self.sp] = val;
            self.sp += 1;
        }
        self.trace.trace_stack_access(self.sp);
    }

    pub fn stack_top(&self) -> Option<u32> {
        if self.sp == 0 {
            None
        } else {
            self.stack.get(self.sp - 1).copied()
        }
    }

    pub fn sp(&self) -> usize {
        self.sp
    }



    #[rustfmt::skip]
    pub fn handle_opcode(&mut self, op: OpCode) -> Result<bool> {
        macro_rules! pop {
            () => {
                self.stack_pop()
            };
        }
        macro_rules! push {
            ($val:expr) => {
                self.stack_push($val);
            };
        }

        macro_rules! impl_load {
            ($t:tt) => {{
                let addr = pop!() as usize;
                self.trace.trace_data_access(addr);
                let data =
                    $t::from_le_bytes(self.mem_read(addr, size_of::<$t>()).try_into().unwrap());
                if(addr % size_of::<$t>() != 0) {
                    panic!("Unaligned access on load{} addr 0x{:x}", size_of::<$t>()*8, addr);
                }
                push!(data as u32);
            }};
        }
        macro_rules! impl_load_signed {
            ($t:tt) => {{
                let addr = pop!() as usize;
                self.trace.trace_data_access(addr);
                let data =
                    $t::from_le_bytes(self.mem_read(addr, size_of::<$t>()).try_into().unwrap());
                if(addr % size_of::<$t>() != 0) {
                    panic!("Unaligned access on load_signed{} addr 0x{:x}", size_of::<$t>()*8, addr);
                }
                push!((data as i32) as u32);
            }};
        }
        macro_rules! impl_store {
            ($t:tt) => {{
                let data = pop!() as $t;
                let addr = pop!() as usize;
                self.trace.trace_data_access(addr);
                if(addr % size_of::<$t>() != 0) {
                    panic!("Unaligned access on store{} addr 0x{:x}", size_of::<$t>()*8, addr);
                }
                self.mem_write(addr, data.to_le_bytes().as_ref())
            }};
        }

        // ------------------------------------------------------------
        //                      Implementations
        // ------------------------------------------------------------

        // use core::ops::*;
        use OpCode::*;

        if self.config.trace_op {
            info!("{:<10} {:<35} {:<10}", format!("{:?}", op), self.info_stack(15), self.info_registers());
        }


        match op {
            NULL => {
                        // do nothing
                    },
            NOP => {
                        // do nothing
                    },

            DUP => {
                let val = pop!();
                push!(val);
                push!(val);
            },
            CONST => {
                        let imm: u32 = self.fetch_imm();
                        push!(imm);
                    },
            CONST16 => todo!(),
            CONST8 => todo!(),

            SEEK_SP => {
                let imm = (self.fetch_imm8() as i8) as i32;
                if imm < 0 {
                    for _ in 0..imm.abs() {
                        pop!();
                    }
                } else {
                    for _ in 0..imm {
                        // self.stack_push(0);
                        if self.sp == self.stack.len() {
                            self.stack_push(0);
                        }
                        else{
                            self.sp +=1;
                        }
                    }
                }
            }
            GET_X1 => todo!(),
            SET_X1 => todo!(),

            LOCAL_GET => {
                let imm = (self.fetch_imm8() as i8) as i32;
                let bp = self.bp as i32;
                let pos = (bp + imm) as usize;
                let err_msg = format!("Local variable out of bounds local_get: {} sp: {} {}", pos, self.sp, self.info_registers());
                let val = self.stack.get(pos).context(err_msg)?;
                push!(*val);
            }
            LOCAL_SET => {
                let val = pop!();
                let imm = (self.fetch_imm8() as i8) as i32;
                let bp = self.bp as i32;
                let pos = (bp + imm) as usize;
                let err_msg = format!("Local variable out of bounds local_set: {} sp: {} {}", pos, self.sp, self.info_registers());
                let loc = self.stack.get_mut(pos).context(err_msg)?;
                *loc = val;
            }
            LOCAL_TEE => {
                let val = pop!();
                push!(val);
                let imm = (self.fetch_imm8() as i8) as i32;
                let bp = self.bp as i32;
                let pos = (bp + imm) as usize;
                self.stack[pos] = val;
            }

            JMP => {
                let addr = pop!();
                self.ip = addr as usize;
            }
            JZ=> {
                let addr = pop!();
                let cond = pop!();
                if cond == 0 {
                    self.ip = addr as usize;
                }
            }
            JIF => {
                let addr = pop!();
                let cond = pop!();
                if cond != 0 {
                    self.ip = addr as usize;
                }
            }
            CALL => {
                let addr = pop!();
                let ip = self.ip as u32;
                let sp = self.sp as u32;
                let bp = self.bp as u32;

                // push frame
                // self.frame_stack.push(ip + 1); // return address
                // NOTE: ip is already increased by 1!!!
                // In real implementation, we should push ip+1
                self.frame_stack.push(ip); // return address
                self.frame_stack.push(bp); // current base pointer

                // update bp and ip
                self.ip = addr as usize; // jump to the function
                self.bp = sp as usize; // set the new base pointer, e,g, call fn(1,2): bp[-1] = 2, bp[-2] = 1

                self.trace.trace_frame_access(self.frame_stack.len());
            }
            RET => {
                if self.frame_stack.is_empty() {
                    return Ok(true);
                }

                // restore sp
                self.sp = self.bp;

                let bp = self.frame_stack.pop().unwrap();
                let ret_addr = self.frame_stack.pop().unwrap();

                // update bp and ip
                self.ip = ret_addr as usize;
                self.bp = bp as usize;
            }

            NOT    => self.op_unary(|a| !a)?,
            CLZ    => self.op_unary(|a| a.leading_zeros())?,
            CTZ    => self.op_unary(|a| a.trailing_zeros())?,
            POPCNT => self.op_unary(|a| a.count_ones())?,

            STORE32 => impl_store!(u32),
            STORE16 => impl_store!(u16),
            STORE8  => impl_store!(u8),

            LOAD32   => impl_load!(u32),
            LOAD16   => impl_load!(u16),
            LOAD8    => impl_load!(u8),
            LOAD8_S  => impl_load_signed!(i8),
            LOAD16_S => impl_load_signed!(i16),

            ADD   => self.op_binary_u(|a, b| a.wrapping_add(b))?,
            SUB   => self.op_binary_u(|a, b| a.wrapping_sub(b))?,
            MUL   => self.op_binary_u(|a, b| a.wrapping_mul(b))?,
            DIV   => self.op_binary_u(|a, b| a.checked_div(b).expect("Division by zero (or overflow)"))?,
            DIV_S => self.op_binary_s(|a, b| a.checked_div(b).expect("Division by zero (or overflow)"))?,
            REM   => self.op_binary_u(|a, b| a.wrapping_rem(b))?,
            REM_S => self.op_binary_s(|a, b| a.wrapping_rem(b))?,
            AND   => self.op_binary_u(|a, b| a & b)?,
            OR    => self.op_binary_u(|a, b| a | b)?,
            XOR   => self.op_binary_u(|a, b| a ^ b)?,
            SHL   => self.op_binary_u(|a, b| a.wrapping_shl(b))?,
            SHR_U => self.op_binary_u(|a, b| a.wrapping_shr(b))?,
            SHR_S => self.op_binary_u(|a, b| a.signed_shr(b))?,
            ROTL  => self.op_binary_u(|a, b| a.rotate_left(b))?,
            ROTR  => self.op_binary_u(|a, b| a.rotate_right(b))?,
            EQ   => self.op_binary_u(|a, b| (a == b))?,
            GT_U => self.op_binary_u(|a, b| (a > b) )?,
            LT_U => self.op_binary_u(|a, b| (a < b) )?,
            GT_S => self.op_binary_s(|a, b| (a > b) )?,
            LT_S => self.op_binary_s(|a, b| (a < b) )?,
            NE   => self.op_binary_u(|a, b| (a != b))?,
            LE_U => self.op_binary_u(|a, b| (a <= b))?,
            GE_U => self.op_binary_u(|a, b| (a >= b))?,
            LE_S => self.op_binary_s(|a, b| (a <= b))?,
            GE_S => self.op_binary_s(|a, b| (a >= b))?,
            // EXIT => bail!("Exit should be handled by the caller"),
            EXIT => {
                return Ok(true);
            }
        }
        if self.config.trace_op {
            info!("{:<10} {:<35} {:<10}", "   `-->>", self.info_stack(15), self.info_registers());
        }
        Ok(false)
    }
}
