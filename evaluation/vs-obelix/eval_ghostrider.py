#!/usr/bin/env python3
"""Run the GhostRider OBLIVIAC-vs-Obelix evaluation."""

from __future__ import annotations

import csv
import json
import re
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path
from string import Template

SCRIPT_DIR = Path(__file__).resolve().parent
PROJ_DIR = SCRIPT_DIR.parents[1]
TEMPLATE_DIR = SCRIPT_DIR / "ghostrider"
OBELIX_BIN_DIR = SCRIPT_DIR / "obelix-repo" / "examples" / "small" / "bin"
INDIV_DIR = SCRIPT_DIR / "mparams" / "indiv"
OBV_GROUP = "crypto/ghostrider"
OBELIX_ORAM_SYM = "data_oram_linear_query"
NATIVE_CFLAGS = ["-std=c2x", "-O2", "-fno-builtin", "-nostdlib"]

sys.path.insert(0, str(SCRIPT_DIR.parent))
from bench_utils import bench_obv, bench_obv_oram_count


WORKLOADS = [
    {
        "name": "binsearch",
        "obv": "ghostrider_binsearch",
        "obelix": "ghostrider-binsearch",
        "sizes": [10000, 20000, 40000, 80000, 100000],
        "extra": [200000],
        "source": "apps/crypto/ghostrider/binsearch.c",
        "shared_t": 10000,
    },
    {
        "name": "dijkstra",
        "obv": "ghostrider_dijkstra",
        "obelix": "ghostrider-dijkstra",
        "sizes": [80, 90, 100, 110, 120],
        "source": "apps/crypto/ghostrider/dijkstra.c",
        "opt": "single",
    },
    {
        "name": "findmax",
        "obv": "ghostrider_findmax",
        "obelix": "ghostrider-findmax",
        "sizes": [10000, 20000, 40000, 80000, 100000],
        "extra": [200000],
        "source": "apps/crypto/ghostrider/findmax.c",
    },
    {
        "name": "histogram",
        "obv": "ghostrider_histogram",
        "obelix": "ghostrider-histogram",
        "sizes": [10000, 20000, 40000, 80000, 100000],
        "extra": [200000],
        "source": "apps/crypto/ghostrider/histogram.c",
    },
    {
        "name": "rsort",
        "obv": "ghostrider_rsort",
        "obelix": "ghostrider-rsort",
        "sizes": [10000, 20000, 40000, 80000, 100000],
        "extra": [200000],
        "source": "apps/crypto/ghostrider/rsort.c",
    },
    {
        "name": "matmul",
        "obv": "ghostrider_matmul",
        "obelix": "ghostrider-matmul",
        "sizes": [80, 90, 100, 110, 120],
        "source": "apps/crypto/ghostrider/matmul.c",
        "opt": "single",
    },
]

RAW_FIELDS = [
    "workload",
    "size",
    "obv_target",
    "obelix_target",
    "t_mparam_target",
    "ocycle_opt_kind",
    "mem_mparam_target",
    "memsz_d",
    "memsz_c",
    "memsz_s",
    "memsz_f",
    "obelix_rounds",
    "native_ns",
    "obelix_ns",
    "obliviac_ns",
    "obelix_over_native_x",
    "obliviac_over_native_x",
    "speedup_x",
    "obelix_oram_cnt",
    "obliviac_oram_cnt",
    "oram_reduction_x",
]


def target_name(workload: dict, size: int) -> str:
    return f"{workload['obv']}_{size}"


def target_rows(profile: str) -> list[tuple[dict, int]]:
    if profile not in ("endpoints", "paper"):
        raise SystemExit(f"usage: {sys.argv[0]} [endpoints|paper] [out_dir]")
    rows = []
    for workload in WORKLOADS:
        sizes = (
            workload["sizes"] + workload.get("extra", [])
            if profile == "paper"
            else [workload["sizes"][0], workload["sizes"][-1]]
        )
        rows.extend((workload, size) for size in sizes)
    return rows


def data_mem_size(workload: dict, size: int) -> int:
    name = workload["name"]
    if name == "binsearch":
        return 4 * size + 261
    if name == "findmax":
        return 4 * size + 257
    if name == "histogram":
        return 8 * size + 257
    if name == "rsort":
        return 12 * size + 333
    if name == "dijkstra":
        return 4 * size * size + 8 * size + 269
    if name == "matmul":
        return 12 * size * size + 257
    raise ValueError(name)


def render_template(workload: dict, size: int, suffix: str, role: str) -> str:
    def value(seed: int, index: int, mod: int = 65521) -> int:
        return ((index * 1103515245 + seed * 12345 + 6789) & 0x7FFFFFFF) % mod

    def c_array(values: list[int], per_line: int = 16) -> str:
        return ",\n".join(
            "    " + ", ".join(str(v) for v in values[i : i + per_line])
            for i in range(0, len(values), per_line)
        )

    def c_matrix(values: list[int]) -> str:
        return ",\n".join(
            "    {" + ", ".join(str(v) for v in values[i * size : (i + 1) * size]) + "}"
            for i in range(size)
        )

    prefix = "extern " if role == "obliviac" else ""
    name = workload["name"]
    if name == "matmul":
        decls = f"""{prefix}int in1[INPUT_SIZE][INPUT_SIZE] = {{
{c_matrix([value(31, i, 17) + 1 for i in range(size * size)])}
}};
{prefix}int in2[INPUT_SIZE][INPUT_SIZE] = {{
{c_matrix([value(73, i, 17) + 1 for i in range(size * size)])}
}};
{prefix}int out[INPUT_SIZE][INPUT_SIZE] = {{0}};
"""
    elif name == "dijkstra":
        graph = [
            0 if i == j else value(107, i * size + j, 97) + 1
            for i in range(size)
            for j in range(size)
        ]
        decls = f"""{prefix}int in[INPUT_SIZE][INPUT_SIZE] = {{
{c_matrix(graph)}
}};
"""
    elif name == "rsort":
        src = f"""{prefix}int in_src[INPUT_SIZE] = {{
{c_array([value(43, i, 1_000_000) for i in range(size)])}
}};"""
        decls = (
            src + "\nint in_base[INPUT_SIZE] = {0};\nint in_inst[INPUT_SIZE] = {0};\n"
            if role == "obelix_eval"
            else src + f"\n{prefix}int in[INPUT_SIZE] = {{0}};\n"
        )
    else:
        values = [i * 2 for i in range(size)] if name == "binsearch" else [value(17, i) for i in range(size)]
        decls = f"{prefix}int in[INPUT_SIZE] = {{\n{c_array(values)}\n}};\n"
        if name == "histogram":
            decls += f"{prefix}int out[INPUT_SIZE] = {{0}};\n"

    return Template((TEMPLATE_DIR / f"{name}_{suffix}.c").read_text()).substitute(
        DATA_DECLS=decls,
        INPUT_SIZE=str(size),
        REPEAT_COUNT="1",
        SECRET=str((size // 2) * 2),
        SOURCE_COMMENT=f"/* {workload['source']} */",
        SYMBOL=target_name(workload, size),
    )


def load_config(workload: dict, size: int, temp_dir: Path) -> dict:
    target = target_name(workload, size)
    cfg = json.loads((INDIV_DIR / f"{OBV_GROUP.replace('/', '.')}.{target}.json").read_text())
    ocycle_path = temp_dir / f"{target}.ocycle.json"
    ocycle_path.write_text(json.dumps(cfg["ocycle"]))
    return {
        **cfg,
        "ocycle": str(ocycle_path),
        "t_mparam_target": cfg.get("t_mparam_target", target),
        "mem_mparam_target": cfg.get("mem_mparam_target", target),
    }


def run_native(workload: dict, size: int, temp_dir: Path) -> float:
    cc = shutil.which("clang") or shutil.which("cc") or shutil.which("gcc")
    src = temp_dir / f"{target_name(workload, size)}.native.c"
    binary = temp_dir / f"{target_name(workload, size)}.native"
    src.write_text(render_template(workload, size, "native", "native"))
    subprocess.run(
        [cc, str(src), "-I", str(TEMPLATE_DIR), "-o", str(binary), *NATIVE_CFLAGS],
        check=True,
    )
    result = subprocess.run([str(binary), "100"], check=True, capture_output=True, text=True)
    return int(result.stdout.strip().splitlines()[-1]) / 100.0


def run_obelix(workload: dict, size: int, oram: bool = False) -> int:
    binary = OBELIX_BIN_DIR / f"eval-1-{workload['obelix']}-{size}"
    if oram:
        result = subprocess.run(
            ["ltrace", "-c", "-x", OBELIX_ORAM_SYM, str(binary)],
            check=True,
            capture_output=True,
            text=True,
        )
        for line in (result.stdout + result.stderr).splitlines():
            fields = line.split()
            if fields and fields[-1] == OBELIX_ORAM_SYM:
                return int(fields[-2])
        return 0

    result = subprocess.run([str(binary)], check=True, capture_output=True, text=True)
    matches = re.findall(r"->\s*([0-9]+(?:\.[0-9]+)?)\s*us\s*/\s*round", result.stdout + result.stderr)
    return int(round(float(matches[-1]) * 1000.0))


def run_obv(workload: dict, size: int, cfg: dict, oram: bool = False) -> int:
    target = target_name(workload, size)
    if oram:
        data_oram, _code_oram, _stack_oram, _frame_oram = bench_obv_oram_count(
            OBV_GROUP, target, cfg["ocycle"], cfg["t_dcsf"], cfg["s_dcsf"]
        )
        return data_oram
    return int(
        bench_obv(
            OBV_GROUP,
            target,
            cfg["ocycle"],
            cfg["t_dcsf"],
            cfg["s_dcsf"],
            repeat=1,
            measure_repeat=1,
            invoke_repeat=1,
        )
    )


def write_outputs(rows: list[dict], out_dir: Path) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    with (out_dir / "scalability_raw.csv").open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=RAW_FIELDS)
        writer.writeheader()
        for row in rows:
            writer.writerow({k: f"{v:.3f}" if isinstance(v, float) else v for k, v in row.items()})

    growth_fields = [
        "workload",
        "small_size",
        "large_size",
        "obelix_time_growth_x",
        "obliviac_time_growth_x",
        "obelix_oram_growth_x",
        "obliviac_oram_growth_x",
        "large_speedup_x",
        "large_oram_reduction_x",
    ]
    with (out_dir / "scalability_growth.csv").open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=growth_fields)
        writer.writeheader()
        for workload in WORKLOADS:
            wr = sorted([r for r in rows if r["workload"] == workload["name"]], key=lambda r: r["size"])
            if len(wr) < 2:
                continue
            first, last = wr[0], wr[-1]
            writer.writerow(
                {
                    "workload": workload["name"],
                    "small_size": first["size"],
                    "large_size": last["size"],
                    "obelix_time_growth_x": f"{last['obelix_ns'] / first['obelix_ns']:.3f}",
                    "obliviac_time_growth_x": f"{last['obliviac_ns'] / first['obliviac_ns']:.3f}",
                    "obelix_oram_growth_x": f"{last['obelix_oram_cnt'] / first['obelix_oram_cnt']:.3f}",
                    "obliviac_oram_growth_x": f"{last['obliviac_oram_cnt'] / first['obliviac_oram_cnt']:.3f}",
                    "large_speedup_x": f"{last['speedup_x']:.3f}",
                    "large_oram_reduction_x": f"{last['oram_reduction_x']:.3f}",
                }
            )

    with (out_dir / "result.txt").open("w") as f:
        f.write("workload size native_ns obelix_ns obliviac_ns speedup_x obelix_oram obliviac_oram oram_reduction_x\n")
        for row in rows:
            f.write(
                f"{row['workload']} {row['size']} {row['native_ns']:.3f} {row['obelix_ns']} "
                f"{row['obliviac_ns']} {row['speedup_x']:.3f} {row['obelix_oram_cnt']} "
                f"{row['obliviac_oram_cnt']} {row['oram_reduction_x']:.3f}\n"
            )


def main() -> None:
    if len(sys.argv) > 3:
        raise SystemExit(f"usage: {sys.argv[0]} [endpoints|paper] [out_dir]")
    profile = sys.argv[1] if len(sys.argv) >= 2 else "paper"
    out_dir = (
        Path(sys.argv[2])
        if len(sys.argv) == 3
        else PROJ_DIR / "eval_reporduce" / ("z_eval-2.combined.out" if profile == "paper" else "z_eval-2.out")
    )
    start = time.time()
    rows = []

    with tempfile.TemporaryDirectory(prefix="vs_obelix_") as temp_name:
        temp_dir = Path(temp_name)
        for workload, size in target_rows(profile):
            cfg = load_config(workload, size, temp_dir)
            print(f"[start] {workload['name']}/{size}", flush=True)
            native_ns = run_native(workload, size, temp_dir)
            obelix_ns = run_obelix(workload, size)
            obliviac_ns = run_obv(workload, size, cfg)
            obelix_oram = run_obelix(workload, size, oram=True)
            obliviac_oram = run_obv(workload, size, cfg, oram=True)
            row = {
                "workload": workload["name"],
                "size": size,
                "obv_target": target_name(workload, size),
                "obelix_target": f"{workload['obelix']}-{size}",
                "t_mparam_target": cfg["t_mparam_target"],
                "ocycle_opt_kind": cfg.get("ocycle_opt_kind", workload.get("opt", "minimal")),
                "mem_mparam_target": cfg["mem_mparam_target"],
                "memsz_d": cfg["s_dcsf"][0],
                "memsz_c": cfg["s_dcsf"][1],
                "memsz_s": cfg["s_dcsf"][2],
                "memsz_f": cfg["s_dcsf"][3],
                "obelix_rounds": 1,
                "native_ns": native_ns,
                "obelix_ns": obelix_ns,
                "obliviac_ns": obliviac_ns,
                "obelix_over_native_x": obelix_ns / native_ns,
                "obliviac_over_native_x": obliviac_ns / native_ns,
                "speedup_x": obelix_ns / obliviac_ns,
                "obelix_oram_cnt": obelix_oram,
                "obliviac_oram_cnt": obliviac_oram,
                "oram_reduction_x": obelix_oram / obliviac_oram,
            }
            rows.append(row)
            write_outputs(rows, out_dir)
            print(f"[end  ] {workload['name']}/{size} speedup={row['speedup_x']:.3f}x oram={row['oram_reduction_x']:.3f}x", flush=True)

    write_outputs(rows, out_dir)
    print(f"Wrote {out_dir / 'scalability_raw.csv'}")
    print(f"Wrote {out_dir / 'scalability_growth.csv'}")
    print(f"Wrote {out_dir / 'result.txt'}")
    print(f"Done in {time.time() - start:.1f}s")


if __name__ == "__main__":
    main()
