#!/usr/bin/env python3
"""Benchmark OBLIVIAC for the legacy vs-Obelix targets."""

import json
import re
import sys
import tempfile
import time
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
BENCH_SCRIPTS_DIR = SCRIPT_DIR.parent
sys.path.insert(0, str(BENCH_SCRIPTS_DIR))

from bench_utils import bench_obv, bench_obv_oram_count, cargo_build_all

INDIV_DIR = SCRIPT_DIR / "mparams" / "indiv"
OUT_TXT = SCRIPT_DIR / "obv.txt"
RESULT_TXT = SCRIPT_DIR / "result.txt"

TARGETS = [
    ["crypto/obelix", "findmax_4000"],
    ["crypto/obelix", "findmax_8000"],
    ["crypto/obelix", "findmax_10000"],
    ["crypto/obelix", "findmax_20000"],
    ["crypto/obelix", "findmax_40000"],
    ["crypto/obelix", "findmax_80000"],
    ["crypto/obelix", "findmax_100000"],
    ["crypto/obelix", "findmax_200000"],

    ["crypto/obelix", "histogram_4000"],
    ["crypto/obelix", "histogram_8000"],
    ["crypto/obelix", "histogram_10000"],
    ["crypto/obelix", "histogram_20000"],
    ["crypto/obelix", "histogram_40000"],
    ["crypto/obelix", "histogram_80000"],
    ["crypto/obelix", "histogram_100000"],
    ["crypto/obelix", "histogram_200000"],

    ["crypto/obelix", "matmul_40"],
    ["crypto/obelix", "matmul_50"],
    ["crypto/obelix", "matmul_60"],
    ["crypto/obelix", "matmul_70"],
    ["crypto/obelix", "matmul_80"],
    ["crypto/obelix", "matmul_90"],
    ["crypto/obelix", "matmul_100"],
    ["crypto/obelix", "matmul_110"],
    ["crypto/obelix", "matmul_120"],
]


def log(msg: str):
    print(msg, flush=True)


def indiv_path(group: str, target: str) -> Path:
    return INDIV_DIR / f"{group.replace('/', '.')}.{target}.json"


def target_family(target: str) -> str:
    m = re.fullmatch(r"(.+)_([0-9]+)", target)
    return m.group(1) if m else target


def target_size(target: str) -> int:
    m = re.fullmatch(r".+_([0-9]+)", target)
    return int(m.group(1)) if m else 0


def shared_mparam_targets() -> dict[tuple[str, str], str]:
    smallest = {}
    for group, target in TARGETS:
        key = (group, target_family(target))
        if key not in smallest or target_size(target) < target_size(smallest[key]):
            smallest[key] = target

    return {
        (group, target): smallest[(group, target_family(target))]
        for group, target in TARGETS
    }


def measure_repeat_for_target(target: str) -> int:
    family = target_family(target)
    return 1


def write_ocycle_file(ocycle, name, temp_dir: Path) -> Path:
    p = temp_dir / f"{name}.ocycle.json"
    p.write_text(json.dumps(ocycle))
    return p



def run_one(group, target, mparam_target, ocycle_path, t_dcsf, repeat):
    label = f"{group}/{target}/idv"
    t0 = time.time()
    measure_repeat = measure_repeat_for_target(target)
    log(f"[start] {label}  mparam={mparam_target}  measure_repeat={measure_repeat}")
    ns = bench_obv(
        group, target,
        ocycle=ocycle_path,
        fo_periods=t_dcsf,
        memsz_dcsf=None,
        repeat=repeat,
        measure_repeat=measure_repeat,
    )
    data_oram_cnt, _code_oram_cnt, _stack_oram_cnt, _frame_oram_cnt = bench_obv_oram_count(
        group,
        target,
        ocycle=ocycle_path,
        fo_periods=t_dcsf,
        memsz_dcsf=None,
    )
    log(
        f"[end  ] {label}  {int(ns):>15} ns  "
        f"data_oram_cnt={data_oram_cnt}  ({time.time()-t0:.1f}s)"
    )
    return {"idv": int(ns), "data_oram_cnt": data_oram_cnt}



def render_aligned(rows, headers, aligns, fmts):
    cells = [[fmt(r[h]) for h, fmt in zip(headers, fmts)] for r in rows]
    widths = [
        max(len(h), max((len(c[i]) for c in cells), default=0))
        for i, h in enumerate(headers)
    ]

    def fmt_row(values):
        parts = []
        for v, w, a in zip(values, widths, aligns):
            parts.append(v.ljust(w) if a == "<" else v.rjust(w))
        return "  ".join(parts).rstrip()

    lines = [fmt_row(headers), "  ".join("-" * w for w in widths)]
    lines.extend(fmt_row(c) for c in cells)
    return "\n".join(lines) + "\n"


def parse_aligned_table(path: Path):
    text = path.read_text().splitlines()
    if len(text) < 2:
        return []
    headers = text[0].split()
    rows = []
    for line in text[2:]:
        parts = line.split()
        if not parts:
            continue
        if len(parts) != len(headers):
            raise ValueError(
                f"{path}: row has {len(parts)} cols, expected {len(headers)}: {line!r}"
            )
        rows.append(dict(zip(headers, parts)))
    return rows


def load_obv_results(path: Path):
    out = {}
    for r in parse_aligned_table(path):
        out[(r["group"], r["target"])] = {
            "idv": int(r["idv"]),
            "data_oram_cnt": (
                int(r["data_oram_cnt"]) if r.get("data_oram_cnt", "-") != "-" else "-"
            ),
        }
    return out


def has_data_oram_counts(obv: dict) -> bool:
    return all(isinstance(obv.get((g, t), {}).get("data_oram_cnt"), int) for g, t in TARGETS)


def main():
    if len(sys.argv) > 2:
        raise SystemExit(f"usage: {sys.argv[0]} [repeat]")

    args = type("Args", (), {})()
    args.repeat = int(sys.argv[1]) if len(sys.argv) == 2 else 1
    args.out = OUT_TXT
    args.result = RESULT_TXT
    args.force = True

    if args.out.exists() and not args.force:
        log(f"Found existing {args.out}; skipping bench evaluation. "
            "Remove it to re-run.")
        obv = load_obv_results(args.out)
        if not has_data_oram_counts(obv):
            log(f"{args.out} has no data_oram_cnt column; re-running benchmarks.")
            obv = run_benches(args)
    else:
        obv = run_benches(args)

    write_result_table(obv, args.result)


def run_benches(args) -> dict:
    shared_targets = shared_mparam_targets()
    required_cfgs = sorted({(g, mt) for (g, _), mt in shared_targets.items()})
    missing = [str(indiv_path(g, t)) for g, t in required_cfgs if not indiv_path(g, t).exists()]
    if missing:
        print("Missing config files (run gen_params.py first):", file=sys.stderr)
        for m in missing:
            print(f"  - {m}", file=sys.stderr)
        sys.exit(2)

    cargo_build_all()

    t_total = time.time()

    with tempfile.TemporaryDirectory(prefix="eval_obv_rw_") as temp_dir_name:
        temp_dir = Path(temp_dir_name)
        log(f"Using temp dir: {temp_dir}")
        log(f"repeat={args.repeat}")

        staged_cfgs = {}
        for g, t in required_cfgs:
            cfg = json.loads(indiv_path(g, t).read_text())
            op = write_ocycle_file(cfg["ocycle"], f"{g.replace('/','_')}__{t}", temp_dir)
            staged_cfgs[(g, t)] = {
                "t_dcsf": cfg["t_dcsf"], "ocycle_path": op,
            }

        log(f"Running {len(TARGETS)} bench runs (idv only, shared smallest mparams)")

        results = {}
        for g, t in TARGETS:
            mparam_target = shared_targets[(g, t)]
            cfg = staged_cfgs[(g, mparam_target)]
            results[(g, t)] = run_one(
                g,
                t,
                mparam_target,
                str(cfg["ocycle_path"]),
                cfg["t_dcsf"],
                args.repeat,
            )

    log(f"Bench done in {time.time()-t_total:.1f}s "
        f"({len(results)}/{len(TARGETS)} ok)")

    rows = []
    for g, t in TARGETS:
        rows.append({
            "group": g, "target": t,
            "idv": results.get((g, t), {}).get("idv", "-"),
            "data_oram_cnt": results.get((g, t), {}).get("data_oram_cnt", "-"),
        })
    headers = ["group", "target", "idv", "data_oram_cnt"]
    aligns = ["<", "<", ">", ">"]
    def num_fmt(v):
        return f"{v}" if isinstance(v, int) else str(v)
    fmts = [str, str, num_fmt, num_fmt]

    table = render_aligned(rows, headers, aligns, fmts)
    args.out.write_text(table)
    print()
    print(table, end="")
    print(f"\nWrote {len(rows)} rows to {args.out}")

    return results


def write_result_table(obv: dict, path: Path):
    """Write raw OBV timings and data ORAM counts."""
    rows = []
    for g, t in TARGETS:
        r = obv.get((g, t), {})

        row = {
            "group": g, "target": t,
            "idv_ns": r.get("idv", "-"),
            "data_oram_cnt": r.get("data_oram_cnt", "-"),
        }
        rows.append(row)

    headers = ["group", "target", "idv_ns", "data_oram_cnt"]
    aligns = ["<", "<", ">", ">"]

    def int_fmt(v):
        return f"{v}" if isinstance(v, int) else str(v)

    fmts = [str, str, int_fmt, int_fmt]

    table = render_aligned(rows, headers, aligns, fmts)
    path.write_text(table)
    print()
    print(table, end="")
    print(f"\nWrote {len(rows)} target rows to {path}")


if __name__ == "__main__":
    main()
