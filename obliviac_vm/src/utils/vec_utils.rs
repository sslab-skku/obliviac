pub trait VecExt<T: PartialEq + Copy> {
    fn to_vec(&self) -> &Vec<T>;
}
impl<T: PartialEq + Copy> VecExt<T> for Vec<T> {
    fn to_vec(&self) -> &Vec<T> {
        self
    }
}

impl<T: PartialEq + Copy> VecUtils<T> for Vec<T> {}

pub trait VecUtils<T: PartialEq + Copy>: VecExt<T> {
    fn group_consecutive(&self) -> Vec<(T, usize)> {
        let mut result = Vec::new();

        if let Some((&first, rest)) = self.to_vec().split_first() {
            let mut current = first;
            let mut count = 1;

            for &x in rest {
                if x == current {
                    count += 1;
                } else {
                    result.push((current, count));
                    current = x;
                    count = 1;
                }
            }
            // Push the last group
            result.push((current, count));
        }

        result
    }
}

pub trait VecConvert<T: PartialEq + Copy> {
    fn to_vec32(&self) -> Vec<u32>;
    fn to_vec8(&self) -> Vec<u8>;
}

impl VecConvert<u8> for Vec<u8> {
    fn to_vec32(&self) -> Vec<u32> {
        self.chunks_exact(4)
            .map(|c| u32::from_le_bytes(c.try_into().unwrap()))
            .collect()
    }

    fn to_vec8(&self) -> Vec<u8> {
        self.clone()
    }
}
