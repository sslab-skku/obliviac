#!/usr/bin/env python3
"""Benchmark OBLIVIAC for the crypto targets."""

import concurrent.futures as cf
import json
import shutil
import statistics
import sys
import tempfile
import threading
import time
from collections import defaultdict
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
BENCH_SCRIPTS_DIR = SCRIPT_DIR.parent
sys.path.insert(0, str(BENCH_SCRIPTS_DIR))

from bench_utils import bench_obv, cargo_build_all, proj_dir

PROJ = proj_dir()
INDIV_DIR = SCRIPT_DIR / "mparams" / "indiv"
GROUP_DIR = SCRIPT_DIR / "mparams" / "groups"
OUT_TXT = SCRIPT_DIR / "obv.txt"
OUT_NORM_TXT = SCRIPT_DIR / "obv_wasmi.txt"
OUT_CSV = SCRIPT_DIR / "data.csv"
WASM_RT_TXT = SCRIPT_DIR / "wasm_rt.txt"

CONFIGS = ["idv", "grp", "grp-o", "grp-ot", "univ"]
CONFIG_SHORT = {"idv": "i", "grp": "g", "grp-o": "uo", "grp-ot": "uop", "univ": "uopm"}

TARGETS = [
    ["crypto/appliedCryp", "3way"],
    ["crypto/appliedCryp", "des"],
    ["crypto/appliedCryp", "loki91"],
    ["crypto/botan", "aes"],
    ["crypto/botan", "cast128"],
    ["crypto/botan", "des"],
    ["crypto/botan", "seed"],
    ["crypto/botan", "twofish"],
    ["crypto/chronos", "aes"],
    ["crypto/chronos", "anubis"],
    ["crypto/chronos", "cast5"],
    ["crypto/chronos", "cast6"],
    ["crypto/chronos", "des"],
    ["crypto/chronos", "des3"],
    ["crypto/chronos", "fcrypt"],
    ["crypto/chronos", "khazad"],
    ["crypto/chronos", "twofish"],
    ["crypto/Felics", "LBlock"],
    ["crypto/Felics", "LED"],
    ["crypto/Felics", "PRESENT"],
    ["crypto/Felics", "TWINE_encrypt"],
    ["crypto/ghostrider", "binsearch"],
    ["crypto/ghostrider", "dijkstra"],
    ["crypto/ghostrider", "findmax"],
    ["crypto/ghostrider", "histogram"],
    ["crypto/ghostrider", "matmul_16"],
    ["crypto/ghostrider", "matmul_32"],
    ["crypto/ghostrider", "rsort"],
    ["crypto/libg", "camellia"],
    ["crypto/libg", "des"],
    ["crypto/libg", "seed"],
    ["crypto/libg", "twofish"],
    ["crypto/supercop", "aes_core"],
    ["crypto/supercop", "cast-ssl"],
]

PRINT_LOCK = threading.Lock()
TEMP_DIR: Path = None


def log(msg: str):
    with PRINT_LOCK:
        print(msg, flush=True)


def indiv_path(group: str, target: str) -> Path:
    return INDIV_DIR / f"{group.replace('/', '.')}.{target}.json"


def group_path(group: str) -> Path:
    return GROUP_DIR / f"{group.split('/')[-1]}.json"


def write_ocycle_file(ocycle: list, name: str) -> Path:
    p = TEMP_DIR / f"{name}.ocycle.json"
    p.write_text(json.dumps(ocycle))
    return p


def parse_int_list(s: str, n: int = 4):
    parts = [int(x) for x in s.split(",")]
    if len(parts) != n:
        raise ValueError(f"expected {n} comma-separated ints, got {parts}")
    return parts



def run_one(group, target, kind, ocycle_arg, t_dcsf, s_dcsf, repeat):
    label = f"{group}/{target}/{kind}"
    t0 = time.time()
    log(f"[start] {label}")
    ns = bench_obv(
        group, target,
        ocycle=ocycle_arg,
        fo_periods=t_dcsf,
        memsz_dcsf=s_dcsf,
        repeat=repeat,
    )
    log(f"[end  ] {label}  {int(ns):>15} ns  ({time.time()-t0:.1f}s)")
    return int(ns)



def parse_aligned_table(path: Path) -> list[dict]:
    """Parse a table written by render_aligned: header line, separator of '-',
    then rows. Whitespace-separated; values must not contain whitespace.
    Lines made entirely of '-' (mid-table separators) are skipped."""
    text = path.read_text().splitlines()
    if len(text) < 2:
        return []
    headers = text[0].split()
    rows = []
    for line in text[2:]:
        parts = line.split()
        if not parts:
            continue
        if all(set(p) == {"-"} for p in parts):
            continue
        if len(parts) != len(headers):
            raise ValueError(
                f"{path}: row has {len(parts)} cols, expected {len(headers)}: {line!r}"
            )
        rows.append(dict(zip(headers, parts)))
    return rows


def load_obv_results(path: Path) -> dict:
    """Read obv.txt and return {(group, target): {kind: ns_int}}."""
    out: dict = {}
    for r in parse_aligned_table(path):
        if r["group"] == "geo_mean":
            continue
        key = (r["group"], r["target"])
        d = {}
        for k in CONFIGS:
            v = r.get(k, "-")
            d[k] = int(v) if v != "-" else None
        out[key] = d
    return out


def load_wasmi(path: Path) -> dict:
    """Read wasm_rt.txt and return {(group, target): wasmi_ns_int}."""
    out: dict = {}
    for r in parse_aligned_table(path):
        if r["group"] == "geo_mean":
            continue
        out[(r["group"], r["target"])] = int(r["wasmi_ns"])
    return out


def load_wasm_rts(path: Path) -> dict:
    """Read wasm_rt.txt and return {(group, target): {'wi': ns, 'wt': ns}}."""
    out: dict = {}
    for r in parse_aligned_table(path):
        if r["group"] == "geo_mean":
            continue
        out[(r["group"], r["target"])] = {
            "wi": int(r["wasmi_ns"]),
            "wt": int(r["wasmtime_ns"]),
        }
    return out


def render_aligned(rows, headers, aligns, fmts, separator_before=None):
    separator_before = set(separator_before or ())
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

    sep = "  ".join("-" * w for w in widths)
    lines = [fmt_row(headers), sep]
    for i, c in enumerate(cells):
        if i in separator_before:
            lines.append(sep)
        lines.append(fmt_row(c))
    return "\n".join(lines) + "\n"


def geo_mean(values):
    nums = [v for v in values if isinstance(v, (int, float)) and v > 0]
    if not nums:
        return None
    return statistics.geometric_mean(nums)


def main():
    if len(sys.argv) > 2:
        raise SystemExit(f"usage: {sys.argv[0]} [repeat]")

    args = type("Args", (), {})()
    args.workers = 1
    args.repeat = int(sys.argv[1]) if len(sys.argv) == 2 else 1
    args.univ_periods = parse_int_list("4000,4000,4000,4000")
    args.univ_memsz = parse_int_list("100000,100000,20000,1000")
    args.out = OUT_TXT
    args.out_norm = OUT_NORM_TXT
    args.out_csv = OUT_CSV
    args.wasm_rt = WASM_RT_TXT
    args.force = True

    results: dict
    if args.out.exists() and not args.force:
        log(f"Found existing {args.out}; skipping bench evaluation. "
            "Remove it to re-run.")
        results = load_obv_results(args.out)
    else:
        results = run_benches(args)

    write_raw_table(results, args.out)

    if not args.wasm_rt.exists():
        print(f"Missing {args.wasm_rt} (run eval_wasm_rts.py first)", file=sys.stderr)
        sys.exit(2)
    wasmi = load_wasmi(args.wasm_rt)
    wasm_rts = load_wasm_rts(args.wasm_rt)

    write_normalized_table(results, wasmi, args.out_norm)
    write_data_csv(results, wasm_rts, args.out_csv)


def run_benches(args) -> dict:
    """Run all jobs, write the raw table to args.out, return results dict."""
    missing = []
    for g, t in TARGETS:
        if not indiv_path(g, t).exists():
            missing.append(f"indiv: {indiv_path(g, t)}")
    groups_seen = []
    for g, _ in TARGETS:
        if g not in groups_seen:
            groups_seen.append(g)
            if not group_path(g).exists():
                missing.append(f"group: {group_path(g)}")
    if missing:
        print("Missing config files (run gen_params.py first):", file=sys.stderr)
        for m in missing:
            print(f"  - {m}", file=sys.stderr)
        sys.exit(2)

    cargo_build_all()

    global TEMP_DIR
    TEMP_DIR = Path(tempfile.mkdtemp(prefix="eval_obv_"))
    log(f"Using temp dir: {TEMP_DIR}")
    log(f"univ_periods={args.univ_periods}  univ_memsz={args.univ_memsz}  "
        f"workers={args.workers}  repeat={args.repeat}")

    indiv_cfg: dict = {}
    group_cfg: dict = {}
    for g, t in TARGETS:
        cfg = json.loads(indiv_path(g, t).read_text())
        op = write_ocycle_file(cfg["ocycle"], f"indiv__{g.replace('/','_')}__{t}")
        indiv_cfg[(g, t)] = {
            "t_dcsf": cfg["t_dcsf"], "s_dcsf": cfg["s_dcsf"], "ocycle_path": op,
        }
    for g in groups_seen:
        cfg = json.loads(group_path(g).read_text())
        op = write_ocycle_file(cfg["ocycle"], f"group__{g.replace('/','_')}")
        group_cfg[g] = {
            "t_dcsf": cfg["t_dcsf"], "s_dcsf": cfg["s_dcsf"], "ocycle_path": op,
        }

    jobs = []
    for g, t in TARGETS:
        ic = indiv_cfg[(g, t)]
        gc = group_cfg[g]
        jobs.append((g, t, "idv",    str(ic["ocycle_path"]), ic["t_dcsf"],   ic["s_dcsf"]))
        jobs.append((g, t, "grp",    str(gc["ocycle_path"]), gc["t_dcsf"],   gc["s_dcsf"]))
        jobs.append((g, t, "grp-o",  "universal",            gc["t_dcsf"],   gc["s_dcsf"]))
        jobs.append((g, t, "grp-ot", "universal",            args.univ_periods, gc["s_dcsf"]))
        jobs.append((g, t, "univ",   "universal",            args.univ_periods, args.univ_memsz))

    log(f"Dispatching {len(jobs)} bench runs ({len(TARGETS)} targets x {len(CONFIGS)} configs)")

    results: dict = defaultdict(dict)
    failures = []
    t_total = time.time()

    try:
        with cf.ThreadPoolExecutor(max_workers=args.workers) as ex:
            futs = {
                ex.submit(run_one, g, t, kind, oc, td, sd, args.repeat):
                    (g, t, kind)
                for g, t, kind, oc, td, sd in jobs
            }
            for fut in cf.as_completed(futs):
                g, t, kind = futs[fut]
                try:
                    results[(g, t)][kind] = fut.result()
                except SystemExit as e:
                    failures.append((g, t, kind, f"SystemExit({e.code})"))
                    log(f"[FAIL ] {g}/{t}/{kind}: SystemExit({e.code})")
                except Exception as e:
                    failures.append((g, t, kind, repr(e)))
                    log(f"[FAIL ] {g}/{t}/{kind}: {e!r}")
    finally:
        shutil.rmtree(TEMP_DIR, ignore_errors=True)

    log(f"Bench done in {time.time()-t_total:.1f}s "
        f"({sum(len(v) for v in results.values())}/{len(jobs)} ok)")

    if failures:
        print(f"\n{len(failures)} run(s) failed:")
        for g, t, kind, why in failures:
            print(f"  - {g}/{t}/{kind}: {why}")

    return {k: dict(v) for k, v in results.items()}


def load_indiv_memsz() -> dict:
    """Load per-target s_dcsf (memsz [d, c, s, f]) from indiv configs."""
    out = {}
    for g, t in TARGETS:
        p = indiv_path(g, t)
        if not p.exists():
            out[(g, t)] = [None] * 4
            continue
        cfg = json.loads(p.read_text())
        out[(g, t)] = cfg.get("s_dcsf", [None] * 4)
    return out


def write_raw_table(results: dict, path: Path):
    """Write obv.txt with per-config ns and memsz (data,code,stack,frame) on right."""
    memsz = load_indiv_memsz()
    rows = []
    for g, t in TARGETS:
        d = results.get((g, t), {})
        m = memsz.get((g, t), [None] * 4)
        rows.append({
            "group": g,
            "target": t,
            **{k: d.get(k, "-") for k in CONFIGS},
            "data":  m[0] if m[0] is not None else "-",
            "code":  m[1] if m[1] is not None else "-",
            "stack": m[2] if m[2] is not None else "-",
            "frame": m[3] if m[3] is not None else "-",
        })

    geo_row = {"group": "geo_mean", "target": "-"}
    for col in (*CONFIGS, "data", "code", "stack", "frame"):
        gm = geo_mean(r[col] for r in rows)
        geo_row[col] = gm if gm is not None else "-"
    rows.append(geo_row)

    headers = ["group", "target"] + CONFIGS + ["data", "code", "stack", "frame"]
    aligns = ["<", "<"] + [">"] * (len(CONFIGS) + 4)

    def num_fmt(v):
        if isinstance(v, int):
            return f"{v}"
        if isinstance(v, float):
            return f"{v:.0f}"
        return str(v)

    fmts = [str, str] + [num_fmt] * (len(CONFIGS) + 4)

    table = render_aligned(rows, headers, aligns, fmts,
                           separator_before={len(rows) - 1})
    path.write_text(table)
    print()
    print(table, end="")
    print(f"\nWrote {len(rows)} rows to {path}")


def write_data_csv(results: dict, wasm_rts: dict, path: Path):
    """Write data.csv mirroring data.example.csv format.

    Columns: group, target, data_sz, code_sz, stack_sz, frame_sz,
             i/wi, i/wt, g/wi, uo/wi, uop/wi, uopm/wi
    All ratio values rounded to integers; final z_avg row carries geo means.
    """
    memsz = load_indiv_memsz()
    headers = [
        "group", "target",
        "data_sz", "code_sz", "stack_sz", "frame_sz",
        "i/wi", "i/wt", "g/wi", "uo/wi", "uop/wi", "uopm/wi",
    ]
    ratio_cols = ["i/wi", "i/wt", "g/wi", "uo/wi", "uop/wi", "uopm/wi"]

    rows = []
    for g, t in TARGETS:
        d = results.get((g, t), {})
        rt = wasm_rts.get((g, t), {})
        wi = rt.get("wi")
        wt = rt.get("wt")
        m = memsz.get((g, t), [None] * 4)

        def ratio(num, den):
            if num is None or den is None or den == 0:
                return None
            return num / den

        row = {
            "group": g,
            "target": t,
            "data_sz":  m[0],
            "code_sz":  m[1],
            "stack_sz": m[2],
            "frame_sz": m[3],
            "i/wi":   ratio(d.get("idv"),    wi),
            "i/wt":   ratio(d.get("idv"),    wt),
            "g/wi":   ratio(d.get("grp"),    wi),
            "uo/wi":  ratio(d.get("grp-o"),  wi),
            "uop/wi": ratio(d.get("grp-ot"), wi),
            "uopm/wi":ratio(d.get("univ"),   wi),
        }
        rows.append(row)

    geo_row = {"group": "z_avg", "target": "\\textbf{Geo. Mean}"}
    for col in ("data_sz", "code_sz", "stack_sz", "frame_sz", *ratio_cols):
        geo_row[col] = geo_mean(r[col] for r in rows)
    rows.append(geo_row)

    def cell(v):
        if v is None:
            return ""
        if isinstance(v, (int, float)):
            return f"{round(v)}"
        return str(v)

    lines = [",".join(headers)]
    for r in rows:
        lines.append(",".join(cell(r[h]) for h in headers))
    path.write_text("\n".join(lines) + "\n")
    print(f"\nWrote {len(rows)} rows to {path}")


def write_normalized_table(results: dict, wasmi: dict, path: Path):
    """Write obv_wasmi.txt: per-target memsz + each config column / wasmi (wi)."""
    memsz = load_indiv_memsz()
    rows = []
    for g, t in TARGETS:
        d = results.get((g, t), {})
        wi = wasmi.get((g, t))
        m = memsz.get((g, t), [None] * 4)
        row = {
            "group": g,
            "target": t,
            "wi": wi if wi is not None else "-",
        }
        for k in CONFIGS:
            v = d.get(k)
            if v is None or wi is None or wi == 0:
                row[k] = "-"
            else:
                row[k] = v / wi
        row["data"]  = m[0] if m[0] is not None else "-"
        row["code"]  = m[1] if m[1] is not None else "-"
        row["stack"] = m[2] if m[2] is not None else "-"
        row["frame"] = m[3] if m[3] is not None else "-"
        rows.append(row)

    geo_row = {"group": "geo_mean", "target": "-"}
    wi_gm = geo_mean(r["wi"] for r in rows)
    geo_row["wi"] = round(wi_gm) if wi_gm is not None else "-"
    for k in CONFIGS:
        gm = geo_mean(r[k] for r in rows)
        geo_row[k] = gm if gm is not None else "-"
    for col in ("data", "code", "stack", "frame"):
        gm = geo_mean(r[col] for r in rows)
        geo_row[col] = round(gm) if gm is not None else "-"
    rows.append(geo_row)

    headers = ["group", "target", "wi"] + CONFIGS + ["data", "code", "stack", "frame"]
    aligns = ["<", "<"] + [">"] * (1 + len(CONFIGS) + 4)

    def int_fmt(v):
        return f"{v}" if isinstance(v, int) else str(v)

    def ratio_fmt(v):
        return f"{v:.2f}" if isinstance(v, float) else str(v)

    fmts = [str, str, int_fmt] + [ratio_fmt] * len(CONFIGS) + [int_fmt] * 4

    table = render_aligned(rows, headers, aligns, fmts, separator_before={len(rows) - 1})
    path.write_text(table)
    print()
    print(table, end="")
    print(f"\nWrote {len(rows)} rows to {path}")


if __name__ == "__main__":
    main()
