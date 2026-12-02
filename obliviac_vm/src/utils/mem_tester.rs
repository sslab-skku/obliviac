use anyhow::Result;
use rand::Rng;

enum MemOp {
    Store8(u32, u8),
    Store32(u32, u32),
    Store64(u32, u64),
    LoadStore8(u32, u32),
    LoadStore32(u32, u32),
    LoadStore64(u32, u32),
}
impl MemOp {
    fn random(rng: &mut impl Rng, mem_size: usize) -> MemOp {
        let addr = rng.random_range(0..mem_size as u32);

        match rng.random_range(0..6) {
            0 => MemOp::Store8(addr, rng.random_range(0..=u8::MAX)),
            1 => MemOp::Store32(addr, rng.random_range(0..=u32::MAX)),
            2 => MemOp::Store64(addr, rng.random_range(0..=u64::MAX)),
            3 => MemOp::LoadStore8(addr, rng.random_range(0..=u32::MAX)),
            4 => MemOp::LoadStore32(addr, rng.random_range(0..=u32::MAX)),
            5 => MemOp::LoadStore64(addr, rng.random_range(0..=u32::MAX)),
            _ => unreachable!(),
        }
    }
}

pub struct MemTestCase {
    mem_size: usize,
    mem_ops: Vec<MemOp>,
    // expected_dirty_map: Vec<bool>,
    expected: Vec<u8>,
}

pub struct MemTestCaseGenerator {
    mem_size: usize,
    has_unaligned: bool,
}

impl MemTestCaseGenerator {
    pub fn gen_test_case(&self) -> Result<MemTestCase> {
        // let mut mem_ops = Vec::new();
        let mut expected = vec![0_u8; self.mem_size];
        // let mut expected_dirty_map = vec![false; self.mem_size];

        let mut rng = rand::rng();

        let gen_rand_u8_bytes =
            |n: usize| -> Vec<u8> { (0..n).map(|_| rng.random_range(0..=u8::MAX)).collect() };

        for i in 0..self.mem_size {
            let addr = rng.random_range(0..self.mem_size);

            // mem_ops.push(op);
            // expected[i] = op.expected;
        }
        // Ok(())
        todo!()
    }
}

pub struct MemTesterNative {
    mem_ops: Vec<MemOp>,
}

impl MemTesterNative {
    pub fn new(mem_ops: Vec<MemOp>) -> Self {
        Self { mem_ops }
    }
}
