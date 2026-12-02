use anyhow::Result;
use clap::{command, Arg, Parser};
use fastrand::{shuffle, Rng};
use num::range;
use obv::omachine::machine::OUnit;
use obv::storage;
use wasm_to_obv::evaluator::eval::Evaluator;

use obv::omachine::machine::strategy::Strategy;
use std::cmp::Reverse;
use std::collections::{HashMap, HashSet};
use std::hash::Hash;
use std::{fs, path::PathBuf};
use wasm_to_obv::bench_utils::extract_targets_in_group;
use wasm_to_obv::bench_utils::wasm_bench_target_path;

#[derive(Parser, Debug)]
#[command(author, version, about, long_about = None)]
struct Args {
    #[clap(long)]
    group: String,

    #[clap(long)]
    target: String,

    #[clap(long)]
    opt_kind: String,

    #[clap(long)]
    output: PathBuf,
    // #[clap(long, default_value_t = 100)]
    // ocycle_len: usize,

    // #[clap(long, default_value_t = 3)]
    // tok_len: usize,
    #[clap(long, default_value_t = 10)]
    stagnation: usize,

    #[clap(long, default_value_t = 5)]
    memctl_interval: usize,

    #[clap(long, default_value_t = 30)]
    ocycle_len: usize,
}

fn main() -> Result<()> {
    let a = Args::parse();

    let group = &a.group;
    let target = &a.target;

    let e = Evaluator::from_wasm_path(&wasm_bench_target_path(group, target))?;

    let s = match a.opt_kind.as_str() {
        "single" => generate_strategy_default(),
        "group" => generate_strategy_with_anonymization(group),
        "genetic-single" => generate_strategy_with_genetic(group, vec![target.to_string()])?,
        "genetic-group" => generate_strategy_with_genetic(group, extract_targets_in_group(group))?,
        "universal" => Strategy::Pipe(vec![
            Strategy::Universal,
            Strategy::Universal,
            Strategy::Universal,
        ]),
        "minimal" => Strategy::Pipe(vec![
            Strategy::OnlyUsedInsts,
            Strategy::InsertPeriodicSwap(1000),
        ]),
        _ => panic!("Unknown opt_kind"),
    };

    let ocycle = s.emit_ocycle(e.obv_prog())?;
    let ocycle = ocycle.units();

    fs::write(&a.output, serde_json::to_string_pretty(&ocycle)?)?;

    Ok(())
}

fn generate_strategy_default() -> Strategy {
    let a = Args::parse();

    Strategy::Pipe(vec![
        Strategy::MuxBitwise,
        Strategy::MuxCompare,
        Strategy::Proportional(40),
        Strategy::InsertPeriodicSwap(5),
        // Strategy::OnlyUsedInsts,
        // Strategy::MuxAddSubMul,
        // Strategy::MuxBitwise,
        // Strategy::MuxDivRem,
        // Strategy::MuxCompare,
        // // Strategy::OnlyUsedInsts,
        // Strategy::RepeatUntil(a.ocycle_len),
        // Strategy::InsertPeriodicSwap(a.memctl_interval),
        // Strategy::InsertPeriodicSwap(15),
    ])
}

fn generate_strategy_with_anonymization(group: &str) -> Strategy {
    let targets = extract_targets_in_group(group);
    let target_programs = targets
        .iter()
        .map(|target| {
            let e = Evaluator::from_wasm_path(&wasm_bench_target_path(group, target)).unwrap();
            e.obv_prog().clone()
        })
        .collect::<Vec<_>>();

    Strategy::Pipe(vec![
        Strategy::Anonymize(target_programs),
        generate_strategy_default(),
    ])
}

fn generate_strategy_with_genetic(group: &str, targets: Vec<String>) -> Result<Strategy> {
    let a = Args::parse();
    let target_programs = targets
        .iter()
        .map(|target| {
            let e = Evaluator::from_wasm_path(&wasm_bench_target_path(group, target)).unwrap();
            e.obv_prog().clone()
        })
        .collect::<Vec<_>>();

    let orig_units = Strategy::Pipe(vec![
        Strategy::Anonymize(target_programs),
        Strategy::MuxAddSubMul,
        Strategy::MuxDivRem,
        Strategy::MuxCompare,
        Strategy::MuxBitwise,
    ])
    .emit_ounits(vec![])?;

    // First perform BPE to reduce the number of tokens
    // let orig_units

    // let tok_sz = 2;
    let tok_sz = 1;
    let bpe_seq = bpe_process(
        orig_units.chunks(1).map(|chunk| chunk.to_vec()).collect(),
        50,
        tok_sz,
    );

    let mut tok_counts = HashMap::<Token, usize>::new();
    for t in &bpe_seq {
        *tok_counts.entry(t.clone()).or_insert(0) += 1;
    }

    // Get top-k tokens
    let k = a.ocycle_len / tok_sz;
    let mut tok_counts_vec: Vec<(Token, usize)> = tok_counts.into_iter().collect();
    tok_counts_vec.sort_by_key(|(_, count)| Reverse(*count));

    let k = k.min(tok_counts_vec.len());
    let toks: Vec<Token> = tok_counts_vec.into_iter().map(|(tok, _)| tok).collect();
    let top_k_toks: Vec<Token> = toks.into_iter().take(k).collect();

    println!("Top-k tokens: {:?}", top_k_toks);

    let pat = genetic_process(&orig_units, &top_k_toks, 10_000, 50, k, a.stagnation);

    let mut res_units: Vec<OUnit> = pat.concat();

    println!("Final strategy length: {}", res_units.len());

    // Ensure all opcodes are included
    for op in orig_units.iter() {
        if !res_units.contains(op) {
            res_units.push(*op);
            // panic!("Missing opcode: {:?}", op);
        }
    }

    Ok(Strategy::Pipe(vec![
        Strategy::Raw(res_units),
        Strategy::InsertPeriodicSwap(a.memctl_interval),
    ]))
}

#[test]
fn t_genetic() -> Result<()> {
    // let seq

    Ok(())
}

fn genetic_process(
    seq: &[OUnit],
    toks: &[Token],
    max_iter: usize,
    population_num: usize,
    pattern_token_num: usize,
    stagnation_limit: usize,
) -> Vec<Token> {
    // let toks = toks.to_vec();
    let mut rng = fastrand::Rng::with_seed(7003);
    let mut population = vec![];
    let mut best_cost = u32::MAX;

    let stagnation_limit = 100.max(max_iter / 100);
    // let stagnation_limit = max_iter;
    let mut generation_since_improvement = 0;

    // let plen = 100;

    for _ in 0..population_num {
        let mut p = toks.to_vec();
        rng.shuffle(&mut p);
        p.truncate(pattern_token_num);
        let cost = compute_cost(seq, &p.concat());
        population.push((p, cost));
    }

    population.sort_by_key(|(_, cost)| *cost);
    println!("Initial best cost: {}", population[0].1);

    let mut it = 0;
    while it < max_iter {
        it += 1;
        let mut new_population = vec![];

        rng.shuffle(&mut population);

        for pi in 0..population_num / 2 {
            let p1 = population[pi * 2].0.clone();
            let p2 = population[pi * 2 + 1].0.clone();

            let (mut c1, mut c2) = cross_over(&mut rng, &p1, &p2);
            mutate(&mut rng, &mut c1, toks);
            mutate(&mut rng, &mut c2, toks);

            let cost1 = compute_cost(seq, &c1.concat());
            let cost2 = compute_cost(seq, &c2.concat());

            new_population.push((c1, cost1));
            new_population.push((c2, cost2));
        }

        let nplen: usize = ((population_num as f32) * 0.8) as usize;

        new_population.sort_by_key(|(_, cost)| *cost);
        new_population.truncate(nplen);

        population.truncate(population_num - nplen);

        population.extend(new_population);
        population.sort_by_key(|(_, cost)| *cost);

        if population[0].1 < best_cost {
            best_cost = population[0].1;
            generation_since_improvement = 0;
        } else {
            generation_since_improvement += 1;
        }

        if generation_since_improvement >= stagnation_limit {
            break;
        }
        // println!("Genetic iters: {}/{} : {best_cost}", it, max_iter);
    }

    let single_cost = {
        let mut pat = vec![];
        for o in seq {
            if !pat.contains(o) {
                pat.push(*o);
            }
        }
        compute_cost(seq, &pat)
    };

    println!(
        "Genetic iters: {}/{} best_cost: {}, baseline single cost: {}, ratio: {:.3}",
        it,
        max_iter,
        population[0].1,
        single_cost,
        population[0].1 as f64 / single_cost as f64
    );
    population[0].0.clone()
}

fn mutate(rng: &mut Rng, pat: &mut [Token], toks: &[Token]) {
    for pi in 0..pat.len() {
        if rng.u32(0..100) < 10 {
            let rand_tok = toks[rng.usize(0..toks.len())].clone();
            pat[pi] = rand_tok;
        }
    }
}

fn cross_over(rng: &mut Rng, p1: &[Token], p2: &[Token]) -> (Vec<Token>, Vec<Token>) {
    assert!(p1.len() == p2.len());
    let len = p1.len(); // .min(p2.len());
    let cross_pt = rng.usize(0..len);
    let mut c1 = vec![];
    let mut c2 = vec![];
    c1.extend_from_slice(&p1[..cross_pt]);
    c1.extend_from_slice(&p2[cross_pt..]);
    c2.extend_from_slice(&p2[..cross_pt]);
    c2.extend_from_slice(&p1[cross_pt..]);
    (c1, c2)
}

fn compute_cost(seq: &[OUnit], pat: &[OUnit]) -> u32 {
    let mut cost = 0;
    let mut si = 0;
    let mut pi = 0;
    let mut pat = pat.to_vec();

    for s in seq {
        if !pat.contains(s) {
            pat.push(*s);
        }
    }

    // for s in seq {
    //     if !pat.contains(s) {
    //         return u32::MAX;
    //     }
    // }

    while si < seq.len() {
        if seq[si] == pat[pi] {
            si += 1;
        }
        pi = (pi + 1) % pat.len();
        cost += 1;
    }
    cost
}

type Token = Vec<OUnit>;

// BPE: Byte Pair Encoding
fn bpe_process(seq: Vec<Token>, outlen_bound: usize, toklen_bound: usize) -> Vec<Token> {
    let mut seq = seq;
    while seq.len() > outlen_bound {
        let new_seq = bpe_step(&seq, toklen_bound);
        seq = match new_seq {
            Some(s) => s,
            None => break,
        }
    }

    seq
}

fn bpe_step(seq: &[Token], toklen_bound: usize) -> Option<Vec<Token>> {
    // let mut toks = toks.clone();

    // Find the most frequent pair
    let mut pair_counts: HashMap<(Token, Token), usize> = HashMap::new();
    for s in seq.windows(2) {
        let pair = (s[0].clone(), s[1].clone());
        *pair_counts.entry(pair).or_insert(0) += 1;
    }

    let (most_frequent_pair, most_freq_count) = {
        let mut max_p = (vec![], vec![]);
        let mut max_count = 0;
        for (p, count) in pair_counts.iter() {
            if p.0.len() + p.1.len() > toklen_bound {
                continue;
            }
            if *count > max_count {
                max_p = p.clone();
                max_count = *count;
            }
            // println!("{:?} : {}", p, count);
        }
        (max_p, max_count)
    };

    pair_counts
        .iter()
        .max_by_key(|(p, count)| {
            if (p.0.len() + p.1.len()) <= toklen_bound {
                **count
            } else {
                0
            }
        })
        .unwrap();

    if most_freq_count == 0 {
        return None;
    }

    // Create a new token for the most frequent pair
    let new_token = [most_frequent_pair.0.clone(), most_frequent_pair.1.clone()].concat();

    println!(
        "{:?} -> new token {:?}, count={most_freq_count}",
        most_frequent_pair, new_token
    );

    assert!(new_token.len() <= toklen_bound);

    // toks.insert(new_token.clone());

    // Replace occurrences of the most frequent pair in the sequence
    let mut new_seq: Vec<Token> = Vec::new();
    let mut i = 0;
    while i < seq.len() {
        if i < seq.len() - 1 && seq[i] == most_frequent_pair.0 && seq[i + 1] == most_frequent_pair.1
        {
            new_seq.push(new_token.clone());
            i += 2;
        } else {
            new_seq.push(seq[i].clone());
            i += 1;
        }
    }

    Some(new_seq)
}
