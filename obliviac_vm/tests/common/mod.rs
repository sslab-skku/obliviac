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
