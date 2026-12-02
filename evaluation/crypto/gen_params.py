#!/usr/bin/env python3
"""Generate OBLIVIAC parameters for the crypto targets."""

import concurrent.futures as cf
import json
import shutil
import sys
import tempfile
import threading
import time
from collections import defaultdict
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
BENCH_SCRIPTS_DIR = SCRIPT_DIR.parent
sys.path.insert(0, str(BENCH_SCRIPTS_DIR))

import bench_utils as bu
from bench_utils import cargo_build_all, proj_dir

PROJ = proj_dir()
INDIV_DIR = SCRIPT_DIR / "mparams" / "indiv"
GROUP_DIR = SCRIPT_DIR / "mparams" / "groups"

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


def group_name(group: str) -> str:
    return group.split("/")[-1]


def group_path(group: str) -> Path:
    return GROUP_DIR / f"{group_name(group)}.json"



def gen_indiv_one(group, target, force, sd, max_iter, timeout):
    out = indiv_path(group, target)
    if not force and out.exists():
        log(f"[indiv  skip] {group}/{target}")
        return json.loads(out.read_text())

    sub = TEMP_DIR / "indiv" / group / target
    sub.mkdir(parents=True, exist_ok=True)
    ocycle_p = sub / "ocycle.json"
    oram_p = sub / "oram.json"

    label = f"{group}/{target}"
    t0 = time.time()
    log(f"[indiv start] {label}")
    bu.opt_obv_ocycle(group, target, opt_kind="genetic-single", output=str(ocycle_p))
    bu.opt_obv_oram(
        group, target,
        ocycle=str(ocycle_p), output=str(oram_p),
        sd=sd, max_iter=max_iter, timeout=timeout,
    )

    oram = json.loads(oram_p.read_text())
    ocycle = json.loads(ocycle_p.read_text())
    cfg = {
        "t_dcsf": oram["fo_periods"],
        "s_dcsf": oram["memsz_dcsf"],
        "ocycle": ocycle,
    }
    out.write_text(json.dumps(cfg, indent=2) + "\n")
    log(f"[indiv   end] {label}  ({time.time()-t0:.1f}s)")
    return cfg


def gen_group_ocycle(group, representative_target):
    sub = TEMP_DIR / "group" / group
    sub.mkdir(parents=True, exist_ok=True)
    ocycle_p = sub / "ocycle.json"

    t0 = time.time()
    log(f"[gocyl start] {group}  (via {representative_target})")
    bu.opt_obv_ocycle(
        group, representative_target,
        opt_kind="genetic-group", output=str(ocycle_p),
    )
    log(f"[gocyl   end] {group}  ({time.time()-t0:.1f}s)")
    return ocycle_p, json.loads(ocycle_p.read_text())


def gen_group_oram(group, target, ocycle_path, sd, max_iter, timeout):
    sub = TEMP_DIR / "group" / group
    sub.mkdir(parents=True, exist_ok=True)
    oram_p = sub / f"oram_{target}.json"

    label = f"{group}/{target}"
    t0 = time.time()
    log(f"[goram start] {label}")
    bu.opt_obv_oram(
        group, target,
        ocycle=str(ocycle_path), output=str(oram_p),
        sd=sd, max_iter=max_iter, timeout=timeout,
    )
    log(f"[goram   end] {label}  ({time.time()-t0:.1f}s)")
    return json.loads(oram_p.read_text())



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


def cfg_to_row(label_cols: dict, cfg: dict) -> dict:
    t = cfg["t_dcsf"]
    s = cfg["s_dcsf"]
    return {
        **label_cols,
        "t_d": t[0], "t_c": t[1], "t_s": t[2], "t_f": t[3],
        "s_d": s[0], "s_c": s[1], "s_s": s[2], "s_f": s[3],
        "ocycle_len": len(cfg["ocycle"]),
    }


def aggregate_group(ocycle, per_target_oram: dict) -> dict:
    n = len(per_target_oram)
    fo_avg = [
        int(sum(r["fo_periods"][i] for r in per_target_oram.values()) / n)
        for i in range(4)
    ]
    sz_max = [
        max(r["memsz_dcsf"][i] for r in per_target_oram.values())
        for i in range(4)
    ]
    return {"t_dcsf": fo_avg, "s_dcsf": sz_max, "ocycle": ocycle}


def main():
    if len(sys.argv) > 2 or (len(sys.argv) == 2 and sys.argv[1] != "force"):
        raise SystemExit(f"usage: {sys.argv[0]} [force]")

    args = type("Args", (), {})()
    args.workers = 8
    args.force = len(sys.argv) == 2
    args.sd = 0.001
    args.max_iter = 10_000
    args.timeout = 60
    args.skip_indiv = False
    args.skip_group = False

    INDIV_DIR.mkdir(parents=True, exist_ok=True)
    GROUP_DIR.mkdir(parents=True, exist_ok=True)
    cargo_build_all()

    global TEMP_DIR
    TEMP_DIR = Path(tempfile.mkdtemp(prefix="gen_params_"))
    log(f"Using temp dir: {TEMP_DIR}")

    group_to_targets: dict = defaultdict(list)
    for g, t in TARGETS:
        group_to_targets[g].append(t)

    indiv_results: dict = {}
    group_results: dict = {}
    failures: list = []

    log(f"Optimizing {len(TARGETS)} targets across {len(group_to_targets)} groups "
        f"({args.workers} workers, force={args.force}, sd={args.sd}, "
        f"max_iter={args.max_iter}, timeout={args.timeout}s)")

    t_total = time.time()
    try:
        with cf.ThreadPoolExecutor(max_workers=args.workers) as ex:
            indiv_futs = {}
            if not args.skip_indiv:
                indiv_futs = {
                    ex.submit(gen_indiv_one, g, t, args.force,
                              args.sd, args.max_iter, args.timeout): (g, t)
                    for g, t in TARGETS
                }

            gocyc_futs = {}
            need_group_ocycle = {}
            if not args.skip_group:
                for g, ts in group_to_targets.items():
                    if not args.force and group_path(g).exists():
                        need_group_ocycle[g] = False
                    else:
                        need_group_ocycle[g] = True
                        gocyc_futs[ex.submit(gen_group_ocycle, g, ts[0])] = g

            for fut in cf.as_completed(indiv_futs):
                g, t = indiv_futs[fut]
                try:
                    indiv_results[(g, t)] = fut.result()
                except SystemExit as e:
                    failures.append(("indiv", g, t, f"SystemExit({e.code})"))
                    log(f"[FAIL ] indiv {g}/{t}: SystemExit({e.code})")
                except Exception as e:
                    failures.append(("indiv", g, t, repr(e)))
                    log(f"[FAIL ] indiv {g}/{t}: {e!r}")

            group_ocycles: dict = {}
            for fut in cf.as_completed(gocyc_futs):
                g = gocyc_futs[fut]
                try:
                    group_ocycles[g] = fut.result()
                except SystemExit as e:
                    failures.append(("group-ocycle", g, "-", f"SystemExit({e.code})"))
                    log(f"[FAIL ] gocyl {g}: SystemExit({e.code})")
                except Exception as e:
                    failures.append(("group-ocycle", g, "-", repr(e)))
                    log(f"[FAIL ] gocyl {g}: {e!r}")

            goram_futs: dict = {}
            for g, (ocycle_p, _) in group_ocycles.items():
                for t in group_to_targets[g]:
                    goram_futs[ex.submit(
                        gen_group_oram, g, t, ocycle_p,
                        args.sd, args.max_iter, args.timeout,
                    )] = (g, t)

            per_group_orams: dict = defaultdict(dict)
            for fut in cf.as_completed(goram_futs):
                g, t = goram_futs[fut]
                try:
                    per_group_orams[g][t] = fut.result()
                except SystemExit as e:
                    failures.append(("group-oram", g, t, f"SystemExit({e.code})"))
                    log(f"[FAIL ] goram {g}/{t}: SystemExit({e.code})")
                except Exception as e:
                    failures.append(("group-oram", g, t, repr(e)))
                    log(f"[FAIL ] goram {g}/{t}: {e!r}")

            for g, (_, ocycle) in group_ocycles.items():
                target_orams = per_group_orams.get(g, {})
                if not target_orams:
                    log(f"[skip ] group {g}: no successful oram results")
                    continue
                cfg = aggregate_group(ocycle, target_orams)
                group_path(g).write_text(json.dumps(cfg, indent=2) + "\n")
                group_results[g] = cfg

            if not args.skip_group:
                for g, fresh_needed in need_group_ocycle.items():
                    if not fresh_needed and g not in group_results:
                        try:
                            group_results[g] = json.loads(group_path(g).read_text())
                            log(f"[group  skip] {g}")
                        except Exception as e:
                            failures.append(("group-load", g, "-", repr(e)))

            if args.skip_indiv:
                for g, t in TARGETS:
                    p = indiv_path(g, t)
                    if p.exists():
                        try:
                            indiv_results[(g, t)] = json.loads(p.read_text())
                        except Exception:
                            pass
    finally:
        shutil.rmtree(TEMP_DIR, ignore_errors=True)

    log(f"Optimization done in {time.time()-t_total:.1f}s "
        f"(indiv: {len(indiv_results)}/{len(TARGETS)}, "
        f"group: {len(group_results)}/{len(group_to_targets)})")

    indiv_rows = []
    for g, t in TARGETS:
        cfg = indiv_results.get((g, t))
        if cfg is None:
            continue
        indiv_rows.append(cfg_to_row({"group": g, "target": t}, cfg))

    headers_i = [
        "group", "target",
        "t_d", "t_c", "t_s", "t_f",
        "s_d", "s_c", "s_s", "s_f",
        "ocycle_len",
    ]
    aligns_i = ["<", "<"] + [">"] * 9
    fmts_i = [str, str] + [lambda v: f"{v}"] * 9

    print()
    print("== individual configs ==")
    print(render_aligned(indiv_rows, headers_i, aligns_i, fmts_i), end="")
    print(f"  -> {len(indiv_rows)} files in {INDIV_DIR}")

    group_rows = []
    for g in group_to_targets:
        cfg = group_results.get(g)
        if cfg is None:
            continue
        group_rows.append(cfg_to_row({"group": g, "name": group_name(g)}, cfg))

    headers_g = [
        "group", "name",
        "t_d", "t_c", "t_s", "t_f",
        "s_d", "s_c", "s_s", "s_f",
        "ocycle_len",
    ]
    aligns_g = ["<", "<"] + [">"] * 9
    fmts_g = [str, str] + [lambda v: f"{v}"] * 9

    print()
    print("== group configs ==")
    print(render_aligned(group_rows, headers_g, aligns_g, fmts_g), end="")
    print(f"  -> {len(group_rows)} files in {GROUP_DIR}")

    if failures:
        print(f"\n{len(failures)} step(s) failed:")
        for kind, g, t, why in failures:
            print(f"  - [{kind}] {g}/{t}: {why}")
        sys.exit(1)


if __name__ == "__main__":
    main()
