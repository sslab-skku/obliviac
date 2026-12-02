use std::{
    collections::HashMap,
    fs,
    hint::black_box,
    path::{Path, PathBuf},
    time::{Duration, Instant},
};

use anyhow::Result;
use clap::ValueEnum;
use serde::{de::DeserializeOwned, Deserialize, Serialize};

pub fn extract_targets_in_group(group: &str) -> Vec<String> {
    let group_dir = format!("{}/{group}", bench_target_dir());
    let mut targets = vec![];
    if let Ok(entries) = std::fs::read_dir(group_dir) {
        for entry in entries.flatten() {
            if let Ok(file_type) = entry.file_type() {
                if file_type.is_dir() {
                    if let Some(name) = entry.file_name().to_str() {
                        targets.push(name.strip_suffix(".out").unwrap().to_string());
                    }
                }
            }
        }
    }
    targets
}

pub fn bench_repeat_env() -> Result<u32> {
    Ok(std::env::var("OBV_BENCH_REPEAT")
        .unwrap_or("1".to_string())
        .parse()?)
}

pub fn bench_target_dir() -> String {
    std::env::var("OBV_BENCH_TARGET_DIR").unwrap_or("./bench_target".to_string())
}

pub fn wasm_bench_target_path(group: &str, target: &str) -> String {
    format!(
        "{}/{}/{}.out/main.lowered.wasm",
        bench_target_dir(),
        group,
        target
    )
}

#[derive(Serialize, Deserialize, Debug)]
pub struct BenchResult {
    pub group: String,
    pub target: String,
    pub runtime: String,
    pub avg_ns: u128,
}

pub type BenchDB = VecDB<BenchResult>;

#[derive(ValueEnum, Serialize, Deserialize, Debug, Clone, PartialEq, Eq)]
pub enum OptKind {
    Unique,
    Grouped,
    Universal,
}

#[derive(Serialize, Deserialize, Debug, Clone)]
pub struct ObvOptResult {
    pub opt_kind: OptKind,
    pub group: String,
    pub target: String,
    pub fo_periods: [u32; 4],
    pub memsz_dsfc: [usize; 4],
}

pub type ObvOptDB = VecDB<ObvOptResult>;

#[derive(Serialize, Deserialize, Debug)]
pub struct VecDB<V> {
    path: PathBuf,
    pub data: Vec<V>,
}

impl<V> VecDB<V>
where
    V: Serialize + for<'de> Deserialize<'de>,
{
    pub fn clean_load<P: AsRef<Path>>(path: P) -> Result<Self> {
        let path = path.as_ref().to_path_buf();
        Ok(Self { path, data: vec![] })
    }

    pub fn load(path: &str) -> Result<Self> {
        let path = PathBuf::from(path);
        let data: Vec<V> = if path.exists() {
            let s = fs::read_to_string(&path)?;
            serde_json::from_str(&s)?
        } else {
            vec![]
        };
        Ok(Self { path, data })
    }

    pub fn save(&mut self) -> Result<()> {
        let s = serde_json::to_string_pretty(&self.data)?;
        fs::write(&self.path, s)?;
        Ok(())
    }

    pub fn data(&mut self) -> &mut Vec<V> {
        &mut self.data
    }

    pub fn push(&mut self, v: V) {
        self.data.push(v);
        self.save().unwrap();
    }

    // pub fn find<P>(&self, predicate: P) -> Option<&V>
    // where
    //     P: Fn(&V) -> bool,
    // {
    //     self.data.iter().rev().find(|v| predicate(v))
    // }
}

pub fn warm_up(duration: Duration) {
    let start = Instant::now();
    let size = 10 * 1024 * 1024;
    let mut v = vec![0u8; size];

    for i in 0..size {
        black_box(|| v[i] = (i % 256) as u8);
        if start.elapsed() > duration {
            break;
        }
    }
}
