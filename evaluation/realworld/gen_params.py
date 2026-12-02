#!/usr/bin/env python3
"""Generate OBLIVIAC parameters for the real-world targets."""

import concurrent.futures as cf
import json
import shutil
import sys
import tempfile
import threading
import time
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
BENCH_SCRIPTS_DIR = SCRIPT_DIR.parent
sys.path.insert(0, str(BENCH_SCRIPTS_DIR))

import bench_utils as bu
from bench_utils import cargo_build_all, proj_dir

PROJ = proj_dir()
INDIV_DIR = SCRIPT_DIR / "mparams" / "indiv"
OPT_KIND = "single"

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
    bu.opt_obv_ocycle(group, target, opt_kind=OPT_KIND, output=str(ocycle_p))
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


def main():
    if len(sys.argv) > 2 or (len(sys.argv) == 2 and sys.argv[1] != "force"):
        raise SystemExit(f"usage: {sys.argv[0]} [force]")

    args = type("Args", (), {})()
    args.workers = 8
    args.force = len(sys.argv) == 2
    args.sd = 0.0001
    args.max_iter = 10_000
    args.timeout = 60

    INDIV_DIR.mkdir(parents=True, exist_ok=True)
    cargo_build_all()

    global TEMP_DIR
    TEMP_DIR = Path(tempfile.mkdtemp(prefix="gen_params_rw_"))
    log(f"Using temp dir: {TEMP_DIR}")
    log(f"Optimizing {len(TARGETS)} targets across {args.workers} workers "
        f"(force={args.force}, sd={args.sd}, max_iter={args.max_iter}, "
        f"timeout={args.timeout}s)")

    results: dict = {}
    failures = []
    t_total = time.time()

    try:
        with cf.ThreadPoolExecutor(max_workers=args.workers) as ex:
            futs = {
                ex.submit(gen_indiv_one, g, t, args.force,
                          args.sd, args.max_iter, args.timeout): (g, t)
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

    log(f"Optimization done in {time.time()-t_total:.1f}s "
        f"({len(results)}/{len(TARGETS)} ok)")

    rows = []
    for g, t in TARGETS:
        cfg = results.get((g, t))
        if cfg is None:
            continue
        td = cfg["t_dcsf"]
        sd = cfg["s_dcsf"]
        rows.append({
            "group": g,
            "target": t,
            "t_d": td[0], "t_c": td[1], "t_s": td[2], "t_f": td[3],
            "s_d": sd[0], "s_c": sd[1], "s_s": sd[2], "s_f": sd[3],
            "ocycle_len": len(cfg["ocycle"]),
        })

    headers = [
        "group", "target",
        "t_d", "t_c", "t_s", "t_f",
        "s_d", "s_c", "s_s", "s_f",
        "ocycle_len",
    ]
    aligns = ["<", "<"] + [">"] * 9
    fmts = [str, str] + [lambda v: f"{v}"] * 9

    print()
    print(render_aligned(rows, headers, aligns, fmts), end="")
    print(f"\n  -> {len(rows)} files in {INDIV_DIR}")

    if failures:
        print(f"\n{len(failures)} target(s) failed:")
        for g, t, why in failures:
            print(f"  - {g}/{t}: {why}")
        sys.exit(1)


if __name__ == "__main__":
    main()
