use anyhow::Result;
use log::info;
use obv::omachine::emulator::Emulator;
use wasm_to_obv::transpiler::WasmToObvTranspiler;

pub fn init_logger() {
    env_logger::Builder::from_default_env()
        .filter_level(log::LevelFilter::Debug)
        .try_init()
        .ok();
}

#[test]
fn t_findmax_with_start_fn() -> Result<()> {
    // We need to setup logger to see the trace
    init_logger();

    let mut transpiler = WasmToObvTranspiler::new()?;

    // TODO: move the file into data/, isolate the test
    let findmax_wat = include_str!("../testcases/findmax/findmax.wat");

    // We can also use the wasm file
    // let findmax_wasm = include_bytes!("../testcases/findmax/findmax.wasm");

    transpiler.parse_wat(findmax_wat)?;

    println!("{}", transpiler.output_string());

    let obv_program = transpiler.into_obv_program()?;

    println!("{}", obv_program.info());

    let mut emu = Emulator::new(&obv_program);

    emu.config().set_trace_op(true).set_delay_ms(10);

    // emu.call0("@func_1")?;
    emu.call0("@_start")?;

    let ret = emu.stack_all()[0];

    println!("ret: {}", ret);

    assert_eq!(ret, 25);

    Ok(())
}

#[test]
fn t_findmax_direct_call() -> Result<()> {
    init_logger();

    let findmax_fn_sym = "@findmax";

    let mut transpiler = WasmToObvTranspiler::new()?;
    let findmax_wat = include_str!("../testcases/findmax/findmax.wat");

    transpiler.parse_wat(findmax_wat)?;

    println!("{}", transpiler.output_string());

    let prg = transpiler.into_obv_program()?;

    println!("{}", prg.info());

    let mut emu = Emulator::new(&prg);

    emu.config().set_trace_op(true).set_delay_ms(10);

    let res = emu.call(
        findmax_fn_sym,
        &[
            prg.data_sym("@data_0")? as u32,
            5, // len
        ],
    );

    match res {
        Ok(ret) => {
            println!("OK");
        }
        Err(e) => {
            println!("error: {}", e);
            println!("{}", emu.info_registers());
            println!("stack: {:?}", emu.stack_all());
            return Err(e);
        }
    }

    let ret = emu.stack_all()[0];

    println!("ret: {}", ret);

    assert_eq!(ret, 25);

    Ok(())
}

// #[test]
fn t_i32_extend8s() -> Result<()> {
    let wat_str = r#"
  (func $_start (result i32)
    i32.const 255
    i32.extend8_s
    )
  (export "_start" (func $_start))
"#;
    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wat(wat_str)?;

    println!("{}", transpiler.output_string());

    let prg = transpiler.into_obv_program()?;

    println!("{}", prg.info());

    let mut emu = Emulator::new(&prg);
    emu.config().set_trace_op(true).set_delay_ms(10);

    emu.call0("@_start")?;

    println!("Stack:");
    println!("{:#?}", emu.stack_all());

    let ret = emu.stack_all()[0];

    println!("ret: {}", ret);

    assert_eq!(ret, -1_i32 as u32);

    Ok(())
}

#[test]
fn t_fill_arr() -> Result<()> {
    init_logger();

    let wasm_bytes = include_bytes!("../testcases/basic/fill_arr.wasm");

    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wasm(wasm_bytes)?;

    // println!("{}", transpiler.output_string());

    info!("{}", transpiler.output_string());

    let prg = transpiler.into_obv_program()?;

    println!("{}", prg.info());

    let mut emu = Emulator::new(&prg);

    emu.config().set_trace_op(true).set_delay_ms(1);

    emu.call0("@_start")?;

    let res_arr: Vec<u32> = emu.read("@data_0", 5)?;
    println!("res_arr: {:?}", res_arr);

    println!("Stack:");
    println!("{:#?}", emu.stack_all());

    let ret = emu.stack_all()[0];

    println!("ret: {}", ret);

    Ok(())
}

#[test]

fn t_store() -> Result<()> {
    let wat_str = r#"
  (func $_start (result i32)
    i32.const 1024
    i32.const 9
    i32.store

    i32.const 1111
    i32.const 1111
    i32.const 1111
    i32.const 1111

    i32.const 1024
    i32.load
    )
  (memory $memory 2)
  (data $d0 (i32.const 1024) "\0a\00\00\00\04\00\00\00\19\00\00\00\12\00\00\00\02\00\00\00\05")

"#;

    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wat(wat_str)?;

    println!("{}", transpiler.output_string());

    let prg = transpiler.into_obv_program()?;

    println!("{}", prg.info());

    let mut emu = Emulator::new(&prg);
    emu.call0("@func_0")?;

    println!("Stack:");
    println!("{:#?}", emu.stack_all());

    let ret = emu.stack_all()[emu.sp()];

    let res_arr: Vec<u32> = emu.read("@data_0", 5)?;

    println!("ret: {}", ret);
    println!("data: {:?}", res_arr);

    assert_eq!(ret, 9);

    Ok(())
}

#[test]
fn t_br() -> Result<()> {
    let wat_str = r#"
  (func $_start (result i32)
    ;; Push some values that should remain unchanged after block
    i32.const 42
    i32.const 123
    
    ;; Start a block
    block
      ;; Push some values inside block
      i32.const 1
      i32.const 2
      
      ;; Unconditional branch to end of block
      br 0
      
      ;; This code should never execute
      i32.const 999
    end
    
    ;; These values should still be on stack from before block
    i32.add  ;; 1 + 2 = 3
  )"#;

    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wat(wat_str)?;

    println!("{}", transpiler.output_string());

    let prg = transpiler.into_obv_program()?;
    println!("{}", prg.info());

    let mut emu = Emulator::new(&prg);
    emu.call0("@func_0")?;

    println!("Stack:");
    println!("{:#?}", emu.stack_all());

    let ret = emu.stack_all()[0];
    println!("ret: {}", ret);

    assert_eq!(ret, 3);

    Ok(())
}

#[test]
fn t_br_table() -> Result<()> {
    let wat_str = r#"
(func (export "multiple") (param i32) (result i32)
(block
  (block
    (block
      (block
        (block
          (br_table 3 2 1 0 4 (local.get 0))
          (return (i32.const 99))
        )
        (return (i32.const 100))
      )
      (return (i32.const 101))
    )
    (return (i32.const 102))
  )
  (return (i32.const 103))
)
(i32.const 104)
)"#;

    // (assert_return (invoke "multiple" (i32.const 0)) (i32.const 103))
    // (assert_return (invoke "multiple" (i32.const 1)) (i32.const 102))
    // (assert_return (invoke "multiple" (i32.const 2)) (i32.const 101))
    // (assert_return (invoke "multiple" (i32.const 3)) (i32.const 100))
    // (assert_return (invoke "multiple" (i32.const 4)) (i32.const 104))
    // (assert_return (invoke "multiple" (i32.const 5)) (i32.const 104))
    // (assert_return (invoke "multiple" (i32.const 6)) (i32.const 104))
    // (assert_return (invoke "multiple" (i32.const 10)) (i32.const 104))
    // (assert_return (invoke "multiple" (i32.const -1)) (i32.const 104))
    // (assert_return (invoke "multiple" (i32.const 0xffffffff)) (i32.const 104))

    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wat(wat_str)?;

    println!("{}", transpiler.output_string());

    let prg = transpiler.into_obv_program()?;
    println!("{}", prg.info());

    let mut emu = Emulator::new(&prg);
    emu.config().set_trace_op(true).set_delay_ms(100);
    emu.call("@multiple", &[2])?;

    println!("Stack:");
    println!("{:#?}", emu.stack_all());

    let ret = emu.stack_all()[0];
    println!("ret: {}", ret);

    // The result should be 165 (42 + 123)
    // This proves that the stack state was preserved correctly
    // assert_eq!(ret, 165);

    Ok(())
}

#[test]
fn t_br_table_value() -> Result<()> {
    let wat_str = r#"
  (func (export "singleton-value") (param i32) (result i32)
    (block (result i32)
      (drop
        (block (result i32)
          (br_table 0 1 (i32.const 33) (local.get 0))
          (return (i32.const 31))
        )
      )
      (i32.const 32)
    )
)"#;

    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wat(wat_str)?;

    println!("{}", transpiler.output_string());

    let prg = transpiler.into_obv_program()?;
    println!("{}", prg.info());

    let mut emu = Emulator::new(&prg);
    emu.config().set_trace_op(true).set_delay_ms(100);
    emu.call("@singleton-value", &[1])?;

    println!("Stack:");
    println!("{:#?}", emu.stack_all());

    let ret = emu.stack_all()[0];
    println!("ret: {}", ret);

    assert_eq!(ret, 33);

    Ok(())
}

#[test]
fn t_no_param_return_func() -> Result<()> {
    let wat_str = r#"
(module
  (func $param-i32 (param i32)(result i32)
    (i32.const 0xabc)
  )
  (func $const-i32 (result i32) (i32.const 0xdef))
  (func $entry (param i32)(result i32)
    (i32.const 0x123)
    (call $param-i32)
    (call $const-i32)
    return
  )
  (export "entry" (func $entry))
)"#;

    init_logger();
    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wat(wat_str)?;

    println!("{}", transpiler.output_string());

    let prg = transpiler.into_obv_program()?;

    println!("{}", prg.info());

    let mut emu = Emulator::new(&prg);
    emu.config().set_trace_op(true).set_delay_ms(1);
    emu.call("@entry", &[1])?;

    println!("Stack:");
    println!("{:#?}", emu.stack_all());

    let ret = emu.stack_all()[0];
    println!("ret: {}", ret);

    // The result should be 165 (42 + 123)
    // This proves that the stack state was preserved correctly
    assert_eq!(ret, 0xdef);

    Ok(())
}
