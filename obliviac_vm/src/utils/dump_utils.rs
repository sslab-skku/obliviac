use crate::utils::vec_utils::*;

pub trait DumpString {
    fn to_dump_string(&self) -> String;
}

impl DumpString for Vec<u8> {
    fn to_dump_string(&self) -> String {
        let mut idx = 0;
        let mut s = Vec::new();
        let u32_vec: Vec<u32> = self
            .chunks_exact(4)
            .map(|c| u32::from_le_bytes(c.try_into().unwrap()))
            .collect();
        let grp = u32_vec.group_consecutive();

        fn dump_line(idx: usize, val: u32) -> String {
            let bytes = val.to_le_bytes();

            let bytes_str = bytes
                .iter()
                .map(|b| format!("{:02x}", b))
                .collect::<Vec<String>>()
                .join(" ");

            format!(
                "{:5} {:16} | {:08x}{:15} ",
                format!("[{:>3}]", idx * 4),
                bytes_str,
                val,
                val
            )
        }

        for (val, cnt) in grp.iter() {
            if *cnt < 5 {
                for i in idx..idx + *cnt {
                    s.push(dump_line(i, *val));
                }
            } else {
                s.push(dump_line(idx, *val));
                s.push(format!("{:5} {:16} ", "...", format!("... x{}", *cnt - 1)));
            }
            idx += *cnt;
        }
        s.join("\n")
    }
}

impl DumpString for Vec<u64> {
    fn to_dump_string(&self) -> String {
        let mut idx = 0;
        let mut s = Vec::new();
        let grp = self.group_consecutive();

        fn dump_line(idx: usize, val: u64) -> String {
            let bytes = val.to_le_bytes();
            let u32_vals = bytes
                .chunks_exact(4)
                .map(|c| u32::from_le_bytes(c.try_into().unwrap()))
                .collect::<Vec<u32>>();

            format!(
                "{:5} {:016x} {:20} | {:08x} {:08x} {:15} {:15} ",
                format!("[{:>3}]", idx * 8),
                val,
                val,
                u32_vals[0],
                u32_vals[1],
                u32_vals[0],
                u32_vals[1],
            )
        }

        for (val, cnt) in grp.iter() {
            if *cnt < 5 {
                for i in idx..idx + *cnt {
                    s.push(dump_line(i, *val));
                }
            } else {
                s.push(dump_line(idx, *val));
                s.push(format!("{:5} {:16} ", "...", format!("... x{}", *cnt - 1)));
            }
            idx += *cnt;
        }
        s.join("\n")
    }
}
