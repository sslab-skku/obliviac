use anyhow::{Context, Result};
use log::info;
use obv::{
    oarch::{codec::Program, OpCode},
    omachine::emulator::Emulator,
};

mod common;

fn init() {
    env_logger::Builder::from_default_env()
        .filter_level(log::LevelFilter::Debug)
        .try_init()
        .ok();
}

#[test]
fn t_findmax() -> Result<()> {
    init();
    let exe = Program::from_asm_str(include_str!("data/findmax.asm"))?;
    let mut emu = Emulator::new(&exe);

    // emu.config().set_trace_op(true).set_delay_ms(50);

    let ret = emu.call0("@entry")?;
    assert_eq!(ret, 5);

    emu.config().set_trace_op(false);
    let arr = common::gen_rand_array::<u32>(1000, 0..100000, None);

    let max = *arr.iter().max().unwrap();

    emu.write::<u32>("@g_arr_len", &[arr.len() as u32])?;
    emu.write::<u32>("@g_arr_u32", &arr)?;

    let ret = emu.call0("@entry")?;
    dbg!(ret, max);
    assert_eq!(ret, max as u32);

    Ok(())
}

#[test]
fn t_add_two_locals() -> Result<()> {
    init();
    let exe = Program::from_asm_str(
        r#"
    !CODE:
    @entry:
        seek_sp 5
        local_set $0 4
        local_set $1 5
        local_set $2 11
        local_set $3 12
        local_set $4 13
        local_get $0
        local_get $1
        add
        exit
    "#,
    )?;
    let mut emu = Emulator::new(&exe);
    // emu.config().set_trace_op(true).set_delay_ms(100);
    let ret = emu.call0("@entry")?;
    assert_eq!(ret, 9);

    Ok(())
}

#[test]
fn t_sort_bubble() -> Result<()> {
    init();
    let exe = Program::from_asm_str(include_str!("data/sort_bubble.asm"))?;
    let mut emu = Emulator::new(&exe);

    // emu.config().set_trace_op(true).set_delay_ms(50);

    let ret = emu.call0("@entry")?;
    dbg!(ret);

    // assert_eq!(ret, 5);

    let arr = emu.read::<u32>("@g_arr_u32", 5)?;
    for i in 0..arr.len() - 1 {
        assert!(arr[i] <= arr[i + 1]);
    }

    emu.config().set_trace_op(false);
    let arr = common::gen_rand_array::<u32>(1000, 0..100000, None);

    // let max = *arr.iter().max().unwrap();

    emu.write::<u32>("@g_arr_len", &[arr.len() as u32])?;
    emu.write::<u32>("@g_arr_u32", &arr)?;

    let ret = emu.call0("@entry")?;
    dbg!(ret);

    // Check if the array is sorted
    let arr = emu.read::<u32>("@g_arr_u32", arr.len())?;
    for i in 0..arr.len() - 1 {
        assert!(arr[i] <= arr[i + 1]);
    }

    Ok(())
}

#[test]
fn t_arith() -> Result<()> {
    let exe = Program::from_asm_str(
        r#"!CODE:
                @add_u32:
                    const 1
                    const 2
                    add
                    exit
                ; !DATA:
            "#,
    )?;
    let mut emu = Emulator::new(&exe);
    let ret = emu.call0("@add_u32")?;
    assert_eq!(ret, 3);

    {
        fn exec_single_alu(op: &str, var1: u32, var2: u32) -> Result<u32> {
            let exe = Program::from_asm_str(format!(
                r#"!CODE:
                    @test_entry:
                        const {var1}
                        const {var2}
                        {op}
                        exit
                "#
            ))?;
            let mut emu = Emulator::new(&exe);
            emu.call0("@test_entry")?;
            let ret = emu.stack_top().context("stack is empty")?;
            Ok(ret)
        }

        assert_eq!(exec_single_alu("add", 1, 2)?, 3);
        assert_eq!(exec_single_alu("sub", 1, 2)? as i32, -1);
        assert_eq!(exec_single_alu("mul", 1, 2)?, 2);
        assert_eq!(exec_single_alu("div", 1, 2)?, 0);
        assert_eq!(exec_single_alu("rem", 1, 2)?, 1);
    }

    Ok(())
}

#[test]
fn t02_simple_progs() -> Result<()> {
    init();
    let exe = Program::from_asm_str(include_str!("data/simple.obv.asm"))?;

    info!("symbols: {:?}", exe.code_syms);

    let mut emu = Emulator::new(&exe);
    // emu.config().set_limit_exec_cycles(1000).set_delay_ms(400);

    let ret = emu.call0("@entry__seek_cmp_jif_ret_0xaa")?;
    assert_eq!(ret, 0xaa);

    let ret = emu.call0("@entry__sum_1_to_10")?;
    // emu.config().set_limit_exec_cycles(1000).set_delay_ms(0);
    assert_eq!(ret, 55);

    Ok(())
}

#[test]
fn t_call() -> Result<()> {
    let exe = Program::from_asm_str(
        r#"!CODE:
            @add:
                ; local_get -1
                ; local_get -2
                add
                ret

            @call_add:
                const 1
                const 2
                call @add
                seek_sp -1
                exit
            "#,
    )?;

    let mut emu = Emulator::new(&exe);
    let ret = emu.call0("@call_add")?;
    assert_eq!(ret, 3);

    Ok(())
}

#[test]
fn t_recursive() -> Result<()> {
    init();
    let sum_exe = Program::from_asm_str(
        r#"!CODE:
            @sum: ; sum(n) = n + sum(n-1)
                local_get -1 ; arg0
                const 0
                eq
                jif 'base
                    local_get -1 ; arg0
                    const 1
                    sub
                    call @sum
                    local_get -1 ; arg0
                    add
                    local_set -1
                    ret
                'base:
                ret 0
            @sum_entry:
                const 10000
                call @sum
                exit
            "#,
    )?;

    let mut emu = Emulator::new(&sum_exe);
    // emu.config().set_trace_op(true).set_delay_ms(100);
    // emu.config().set_limit_exec_cycles(1000);

    let ret = emu.call0("@sum_entry")?;

    // dbg!(emu.sp)?;
    // dbg!(emu.stack_all());

    assert_eq!(ret, 50005000);

    Ok(())
}

#[test]
fn t_dup() -> Result<()> {
    init();
    let sum_exe = Program::from_asm_str(
        r#"!CODE:
        @entry:
            const 7
            dup
            add
            .exit:
            exit
        "#,
    )?;

    let mut emu = Emulator::new(&sum_exe);
    // emu.config().set_limit_exec_cycles(1000);

    let ret = emu.call0("@entry")?;
    assert_eq!(ret, 14);

    Ok(())
}

#[test]
fn t_load_u8_signed() -> Result<()> {
    init();
    let sum_exe = Program::from_asm_str(
        r#"!CODE:
        @entry:
            load8_s @arr_s

            add @arr_s 1
            load8_s

            add

            exit
        !DATA:
        @arr_s:
        s8[]= -10 -20
        "#,
    )?;

    let mut emu = Emulator::new(&sum_exe);

    let ret = emu.call0("@entry")?;
    assert_eq!(ret, -30_i32 as u32);

    Ok(())
}

#[test]
fn t_base64() -> Result<()> {
    init();
    let prg = Program::from_asm_str(include_str!("data/base64.asm"))?;
    let mut emu = Emulator::new(&prg);

    let ret = emu.call0("@func_0")?;

    // println!("stack: {:#?}", emu.stack_all().to_vec());

    assert_eq!(ret, 0);
    Ok(())
}

#[test]
fn t_base64_with_trace() -> Result<()> {
    init();
    let prg = Program::from_asm_str(include_str!("data/base64.asm"))?;
    let mut emu = Emulator::new(&prg);

    // ------------ CONFIG TRACER ----------------
    {
        // This prg will be moved to trace fn, so we need to clone it
        let prg = prg.clone();
        emu.trace.set_trace_fn(Box::new(move |emu| {
            // Trace IP
            if emu.ip() == prg.code_sym("@func_0").unwrap() {
                println!("trace func_0!!");
                return Ok(Some(emu.snapshot(0..10)));
            }

            // Return Error if we want to stop emulation
            if emu.ip() == 0x1111111111111 {
                return Err(anyhow::anyhow!("stop emulation"));
            }

            // Return Ok(None) if we don't want to trace this op
            if emu.ip() == prg.code_sym("@func_1").unwrap() {
                return Ok(None);
            }

            // Trace OP
            match emu.read_op() {
                OpCode::STORE8 => {
                    // We can read top values from current stack
                    let [val, addr] = emu.read_top(2).try_into().unwrap();
                    let addr = addr as usize;

                    // Create snapshot of memory range
                    // We will only snapshot partial memory(data) range for efficiency
                    let mut snapshot = emu.snapshot(addr..addr + 10);

                    snapshot.set_info("msg", &format!("store8: {:?} = {:?}", addr, val));
                    snapshot.set_info("data_addr", &format!("{:?}", addr));

                    // Return the snapshot, we can use it after emulation
                    Ok(Some(snapshot))
                }
                _ => Ok(None),
            }
        }));
    }

    // emu.config().set_limit_exec_cycles(1000);

    // ------------ RUN EMULATOR  ----------------
    // Error might be raised by trace fn
    if let Err(e) = emu.call0("@func_0") {
        println!("error: {}, This error might be raised by trace fn", e);
    }

    // ------------ READ SNAPSHOTS ----------------
    let snapshots = emu.trace.read_snapshots();
    for s in snapshots {
        println!("-- snapshot --");
        // println!("msgs =  {:#?}", s.info);
        println!("stack_top =  {:?}", s.stack.last());

        println!("ip =  {:?}", s.ip);

        // We can disasm current ip
        let disasm = prg.disasm(s.ip.saturating_sub(4)..s.ip + 4);

        // println!("disasm =  {:#?}", disasm);
        // OR
        println!("->> disasm");
        println!("{}", disasm.join("\n"));

        if let Some(addr) = s.get_info("data_addr") {
            println!("data =  {:#?}", s.read_data(addr.parse::<usize>()?, 1)?);
        }
    }

    // println!("stack: {:#?}", emu.stack_all().to_vec());
    Ok(())
}

fn t_store8() -> Result<()> {
    init();
    let sum_exe = Program::from_asm_str(
        r#"!CODE:
        @entry:
            const @arr_s
            add 3
            const 100
            store8 

            ret

            exit
        !DATA:
        @arr_s:
        s8[]= -10 -20 10 20 30
        "#,
    )?;

    let mut emu = Emulator::new(&sum_exe);
    // emu.config().set_limit_exec_cycles(1000);

    let ret = emu.call0("@entry")?;
    // assert_eq!(ret, 100_i32 as u32);

    let arr = emu.read::<u8>("@arr_s", 5)?;
    println!("arr: {:#?}", arr);
    // assert_eq!(arr[0], 100);

    Ok(())
}

#[test]
fn t_shl8() -> Result<()> {
    init();
    let sum_exe = Program::from_asm_str(
        r#"!CODE:
        @entry:
            const 0xffffffff
            shr_u 1
            ret

            exit
        !DATA:
        @arr_s:
        s8[]= -10 -20 10 20 30
        "#,
    )?;

    let mut emu = Emulator::new(&sum_exe);
    // emu.config().set_limit_exec_cycles(1000);

    let ret = emu.call0("@entry")?;
    // assert_eq!(ret, 100_i32 as u32);
    println!("ret: {:#x}", ret);

    let arr = emu.read::<u8>("@arr_s", 5)?;
    println!("arr: {:#?}", arr);
    // assert_eq!(arr[0], 100);

    Ok(())
}

#[test]
fn t_ret_only_fn() -> Result<()> {
    init();
    let sum_exe = Program::from_asm_str(
        r#"!CODE:
        @ret_only_fn:
            const 10
            ret
        @entry:
            call @ret_only_fn
            seek_sp 1
            seek_sp 1
            seek_sp 1
            seek_sp 1
            seek_sp 1
            seek_sp 1
            seek_sp 1
            exit
            ret

            exit
        !DATA:
        @arr_s:
        s8[]= -10 -20 10 20 30
        "#,
    )?;

    let mut emu = Emulator::new(&sum_exe);
    // emu.config().set_limit_exec_cycles(1000);

    let ret = emu.call0("@entry")?;
    // println!("top: {:?}", emu.read_top(2));
    println!("bottom: {:?}", emu.stack_bottom(5));
    // emu.read_top(2)?;
    // assert_eq!(ret, 100_i32 as u32);
    println!("ret: {:#x}", ret);

    let arr = emu.read::<u8>("@arr_s", 5)?;
    println!("arr: {:#?}", arr);
    // assert_eq!(arr[0], 100);

    Ok(())
}
