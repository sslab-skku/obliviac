use anyhow::Result;
use obv::omachine::emulator::Emulator;
use wasm_to_obv::transpiler::WasmToObvTranspiler;

pub fn init_logger() {
    env_logger::Builder::from_default_env()
        .filter_level(log::LevelFilter::Debug)
        .try_init()
        .ok();
}

#[test]
fn t_bubble_sort() -> Result<()> {
    init_logger();

    let wat_str = include_str!("../testcases/sort/bubble_sort.wat");
    // let wat_str = include_str!("../testcases/bubble_sort/bublesort.lowered.wat");

    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wat(wat_str)?;

    println!("{}", transpiler.output_string());
    // transpiler.save_results_into_file("bubble_sort")?;

    let prg = transpiler.into_obv_program()?;

    println!("{}", prg.info());

    let mut emu = Emulator::new(&prg);
    emu.config().set_trace_op(true).set_delay_ms(1);

    emu.call0("@_start")?;

    println!("Stack:");
    println!("{:#?}", emu.stack_all());

    let res_arr: Vec<u32> = emu.read("@data_0", 5)?;

    println!("res_arr: {:?}", res_arr);
    assert_eq!(res_arr, vec![2, 4, 10, 18, 25]);

    // assert...

    Ok(())
}

#[test]
fn t_bubble_sort_lowered() -> Result<()> {
    init_logger();

    let wat_str = include_str!("../testcases/bubble_sort/bublesort.lowered.wat");

    let mut transpiler = WasmToObvTranspiler::new()?;
    transpiler.parse_wat(wat_str)?;

    println!("{}", transpiler.output_string());
    transpiler.save_results_into_file("bubble_sort_lowered")?;

    let prg = transpiler.into_obv_program()?;

    println!("{}", prg.info());

    let mut emu = Emulator::new(&prg);
    emu.config().set_trace_op(true).set_delay_ms(1);

    emu.call0("@_start")?;

    println!("Stack:");
    println!("{:#?}", emu.stack_all());

    let res_arr: Vec<u32> = emu.read("@data_0", 7)?;

    println!("res_arr: {:?}", res_arr);
    assert_eq!(res_arr, vec![11, 12, 22, 25, 34, 64, 90]);

    // assert...

    Ok(())
}
