#!/usr/bin/env python3
"""Benchmark OBLIVIAC for the real-world targets."""

import concurrent.futures as cf
import json
import math
import shutil
import sys
import tempfile
import threading
import time
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
BENCH_SCRIPTS_DIR = SCRIPT_DIR.parent
sys.path.insert(0, str(BENCH_SCRIPTS_DIR))

from bench_utils import bench_obv, cargo_build_all

INDIV_DIR = SCRIPT_DIR / "mparams" / "indiv"
OUT_TXT = SCRIPT_DIR / "obv.txt"
RESULT_TXT = SCRIPT_DIR / "result.txt"
WASM_RT_TXT = SCRIPT_DIR / "wasm_rt.txt"

TARGETS = [
    ["real_world/libsodium", "aead_chacha20poly1305"],
    ["real_world/libsodium", "base64"],
    ["real_world/libsodium", "chacha20"],
    ["real_world/libsodium", "hmacsha256"],
    ["real_world/libsodium", "hsalsa20"],
    ["real_world/libsodium", "sha512"],
    ["real_world/libsodium", "siphashx24"],
    ["real_world/libsodium", "generichash"],
    ["real_world/libsodium", "bin2hex"],
    ["real_world/libsodium", "kdf"],
    ["real_world/libsodium", "onetimeauth"],
    ["real_world/mbedtls", "eval_aes"],
    ["real_world/mbedtls", "eval_base64"],
    ["real_world/mbedtls", "eval_chacha20"],
    ["real_world/mbedtls", "eval_md5"],
]

PRINT_LOCK = threading.Lock()
TEMP_DIR: Path = None


def log(msg: str):
    with PRINT_LOCK:
        print(msg, flush=True)


def indiv_path(group: str, target: str) -> Path:
    return INDIV_DIR / f"{group.replace('/', '.')}.{target}.json"


def write_ocycle_file(ocycle, name) -> Path:
    p = TEMP_DIR / f"{name}.ocycle.json"
    p.write_text(json.dumps(ocycle))
    return p



def run_one(group, target, ocycle_path, t_dcsf, s_dcsf, repeat):
    label = f"{group}/{target}/idv"
    t0 = time.time()
    log(f"[start] {label}")
    ns = bench_obv(
        group, target,
        ocycle=ocycle_path,
        fo_periods=t_dcsf,
        memsz_dcsf=s_dcsf,
        repeat=repeat,
    )
    log(f"[end  ] {label}  {int(ns):>15} ns  ({time.time()-t0:.1f}s)")
    return int(ns)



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
        out[(r["group"], r["target"])] = int(r["idv"])
    return out


def load_wasm_rt(path: Path):
    out = {}
    for r in parse_aligned_table(path):
        out[(r["group"], r["target"])] = {
            "wasmi": int(r["wasmi_ns"]),
            "wasmtime": int(r["wasmtime_ns"]),
        }
    return out


def main():
    if len(sys.argv) > 2:
        raise SystemExit(f"usage: {sys.argv[0]} [repeat]")

    args = type("Args", (), {})()
    args.workers = 1
    args.repeat = int(sys.argv[1]) if len(sys.argv) == 2 else 1
    args.out = OUT_TXT
    args.result = RESULT_TXT
    args.out_json = SCRIPT_DIR / "data.json"
    args.wasm_rt = WASM_RT_TXT
    args.force = True

    if args.out.exists() and not args.force:
        log(f"Found existing {args.out}; skipping bench evaluation. "
            "Remove it to re-run.")
        obv = load_obv_results(args.out)
    else:
        obv = run_benches(args)

    if not args.wasm_rt.exists():
        print(f"Missing {args.wasm_rt} (run eval_wasm_rts.py first)", file=sys.stderr)
        sys.exit(2)
    wasm_rt = load_wasm_rt(args.wasm_rt)
    rows = write_result_table(obv, wasm_rt, args.result)
    if args.out_json is not None:
        args.out_json.write_text(json.dumps(rows, indent=2) + "\n")
        print(f"\nWrote {len(rows)} rows to {args.out_json}")


def run_benches(args) -> dict:
    missing = [str(indiv_path(g, t)) for g, t in TARGETS if not indiv_path(g, t).exists()]
    if missing:
        print("Missing config files (run gen_params.py first):", file=sys.stderr)
        for m in missing:
            print(f"  - {m}", file=sys.stderr)
        sys.exit(2)

    cargo_build_all()

    global TEMP_DIR
    TEMP_DIR = Path(tempfile.mkdtemp(prefix="eval_obv_rw_"))
    log(f"Using temp dir: {TEMP_DIR}")
    log(f"workers={args.workers}  repeat={args.repeat}")

    cfgs = {}
    for g, t in TARGETS:
        cfg = json.loads(indiv_path(g, t).read_text())
        op = write_ocycle_file(cfg["ocycle"], f"{g.replace('/','_')}__{t}")
        cfgs[(g, t)] = {
            "t_dcsf": cfg["t_dcsf"], "s_dcsf": cfg["s_dcsf"], "ocycle_path": op,
        }

    log(f"Dispatching {len(TARGETS)} bench runs (idv only)")

    results = {}
    failures = []
    t_total = time.time()

    try:
        with cf.ThreadPoolExecutor(max_workers=args.workers) as ex:
            futs = {
                ex.submit(run_one, g, t, str(cfgs[(g, t)]["ocycle_path"]),
                          cfgs[(g, t)]["t_dcsf"], cfgs[(g, t)]["s_dcsf"], args.repeat):
                    (g, t)
                for g, t in TARGETS
            }
            for fut in cf.as_completed(futs):
                g, t = futs[fut]
                try:
                    results[(g, t)] = fut.result()
                except SystemExit as e:
                    failures.append((g, t, f"SystemExit({e.code})"))
                    log(f"[FAIL ] {g}/{t}: SystemExit({e.code})")
                except Exception as e:
                    failures.append((g, t, repr(e)))
                    log(f"[FAIL ] {g}/{t}: {e!r}")
    finally:
        shutil.rmtree(TEMP_DIR, ignore_errors=True)

    log(f"Bench done in {time.time()-t_total:.1f}s "
        f"({len(results)}/{len(TARGETS)} ok)")

    rows = []
    for g, t in TARGETS:
        rows.append({
            "group": g, "target": t,
            "idv": results.get((g, t), "-"),
        })
    headers = ["group", "target", "idv"]
    aligns = ["<", "<", ">"]
    def num_fmt(v):
        return f"{v}" if isinstance(v, int) else str(v)
    fmts = [str, str, num_fmt]

    table = render_aligned(rows, headers, aligns, fmts)
    args.out.write_text(table)
    print()
    print(table, end="")
    print(f"\nWrote {len(rows)} rows to {args.out}")

    if failures:
        print(f"\n{len(failures)} run(s) failed:")
        for g, t, why in failures:
            print(f"  - {g}/{t}: {why}")

    return results


def write_result_table(obv: dict, wasm_rt: dict, path: Path):
    """Combine obv timings, wasm_rt timings, and per-target oram config into
    the final summary table mirroring image.png:

        group target  obv/wi  obv/wt  s_d s_c s_s s_f  t_d t_c t_s t_f

    Plus a `geo_mean` row that uses the geometric mean of the ratios across all
    targets (memory/period columns are blanked with '-' on that row).
    """
    rows = []
    ratios_wi = []
    ratios_wt = []

    for g, t in TARGETS:
        v = obv.get((g, t))
        rt = wasm_rt.get((g, t))
        if v is None or rt is None:
            row = {
                "group": g, "target": t,
                "obv/wi": "-", "obv/wt": "-",
                "s_d": "-", "s_c": "-", "s_s": "-", "s_f": "-",
                "t_d": "-", "t_c": "-", "t_s": "-", "t_f": "-",
            }
        else:
            wi, wt = rt["wasmi"], rt["wasmtime"]
            rwi = v / wi
            rwt = v / wt
            ratios_wi.append(rwi)
            ratios_wt.append(rwt)

            cfg_path = indiv_path(g, t)
            cfg = json.loads(cfg_path.read_text()) if cfg_path.exists() else {}
            td = cfg.get("t_dcsf", [None] * 4)
            sd = cfg.get("s_dcsf", [None] * 4)

            row = {
                "group": g, "target": t,
                "obv/wi": rwi, "obv/wt": rwt,
                "s_d": sd[0], "s_c": sd[1], "s_s": sd[2], "s_f": sd[3],
                "t_d": td[0], "t_c": td[1], "t_s": td[2], "t_f": td[3],
            }
        rows.append(row)

    if ratios_wi and ratios_wt:
        geo_wi = math.exp(sum(math.log(r) for r in ratios_wi) / len(ratios_wi))
        geo_wt = math.exp(sum(math.log(r) for r in ratios_wt) / len(ratios_wt))
    else:
        geo_wi = geo_wt = "-"

    rows.append({
        "group": "geo_mean", "target": "-",
        "obv/wi": geo_wi, "obv/wt": geo_wt,
        "s_d": "-", "s_c": "-", "s_s": "-", "s_f": "-",
        "t_d": "-", "t_c": "-", "t_s": "-", "t_f": "-",
    })

    headers = [
        "group", "target",
        "obv/wi", "obv/wt",
        "s_d", "s_c", "s_s", "s_f",
        "t_d", "t_c", "t_s", "t_f",
    ]
    aligns = ["<", "<"] + [">"] * 10

    def ratio_fmt(v):
        return f"{v:.0f}x" if isinstance(v, (int, float)) and not isinstance(v, bool) else str(v)

    def int_fmt(v):
        return f"{v}" if isinstance(v, int) else str(v)

    fmts = [str, str, ratio_fmt, ratio_fmt] + [int_fmt] * 8

    table = render_aligned(rows, headers, aligns, fmts)
    path.write_text(table)
    print()
    print(table, end="")
    print(f"\nWrote {len(rows)-1} target rows + 1 geo_mean to {path}")
    return rows


if __name__ == "__main__":
    main()
