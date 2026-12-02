use crate::{
    exec_mem::{ExecMem, ObvCall, ToExecMem},
    oarch::codec::Program,
    // omachine::machine_v0::{exec::ObvInstance, mem::ObvMem},
    utils::IntoVec32,
};
use anyhow::Result;
use rand::{
    distr::uniform::{SampleRange, SampleUniform},
    rngs::ThreadRng,
    Rng,
};

pub fn gen_rand_array<T: SampleUniform>(
    len: usize,
    range: impl SampleRange<T> + Clone,
    rng: Option<&mut ThreadRng>,
) -> Vec<T> {
    let rng = match rng {
        Some(rng) => rng,
        None => &mut rand::rng(),
    };

    let mut arr = vec![];
    for _ in 0..len {
        arr.push(rng.random_range(range.clone()));
    }

    arr
}

pub struct GenProg;

impl GenProg {
    pub fn idle(cycle: u32) -> Result<(Program, u32)> {
        let prog_tmpl = include_str!("programs/idle.tmpl.asm");
        let prog_str = prog_tmpl
            .to_string()
            .replace("{{idle_cycles}}", &cycle.to_string());

        let prog = Program::from_asm_str(prog_str)?;
        Ok((prog, 0))
    }

    pub fn findmax(len: usize) -> Result<(Program, (u32, Vec<u32>))> {
        let arr = gen_rand_array::<u32>(len, 0..100000, None);
        let max = *arr.iter().max().unwrap();

        let prog_tmpl = include_str!("programs/findmax.tmpl.asm");
        let prog_str = prog_tmpl
            .to_string()
            .replace("{{arr_len}}", &len.to_string())
            .replace(
                "{{arr_u32}}",
                &arr.iter()
                    .map(|x| x.to_string())
                    .collect::<Vec<_>>()
                    .join(" "),
            );

        let prog = Program::from_asm_str(prog_str)?;
        Ok((prog, (max, arr)))
    }

    pub fn bubble_sort(len: usize) -> Result<(Program, Vec<u32>)> {
        let arr = gen_rand_array::<u32>(len, 0..100000, None);
        let mut sorted_arr = arr.clone();
        sorted_arr.sort();

        let prog_tmpl = include_str!("programs/bubble_sort.tmpl.asm");
        let prog_str = prog_tmpl
            .to_string()
            .replace("{{arr_len}}", &len.to_string())
            .replace(
                "{{arr_u32}}",
                &arr.iter()
                    .map(|x| x.to_string())
                    .collect::<Vec<_>>()
                    .join(" "),
            );

        let prog = Program::from_asm_str(prog_str)?;
        Ok((prog, sorted_arr))
    }
}

#[cfg(test)]
mod tests {
    use crate::omachine::emulator::Emulator;

    use super::*;

    #[test]
    fn t_genprg_findmax() -> Result<()> {
        let (prog, (max, arr)) = GenProg::findmax(1000)?;
        let mut emu = Emulator::new(&prog);
        let ret = emu.call0("@entry")?;
        assert_eq!(ret, max);
        Ok(())
    }

    #[test]
    fn t_genprg_bubble_sort() -> Result<()> {
        let (prog, sorted_arr) = GenProg::bubble_sort(400)?;
        let mut emu = Emulator::new(&prog);
        let _ret = emu.call0("@entry")?;
        let res_arr = emu.read::<u32>("@g_arr_u32", sorted_arr.len())?;
        println!("res_arr: {:?}", res_arr);
        assert_eq!(res_arr, sorted_arr);
        Ok(())
    }
}
