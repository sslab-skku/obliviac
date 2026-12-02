#!/usr/bin/env python3
"""Generate OBLIVIAC parameters for GhostRider vs-Obelix targets."""

from __future__ import annotations

import json
import sys
import tempfile
import time
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(SCRIPT_DIR.parent))

import bench_utils as bu
from bench_utils import cargo_build_all
from eval_ghostrider import OBV_GROUP, data_mem_size, target_name, target_rows

INDIV_DIR = SCRIPT_DIR / "mparams" / "indiv"


def indiv_path(target: str) -> Path:
    return INDIV_DIR / f"{OBV_GROUP.replace('/', '.')}.{target}.json"


def opt_kind(workload: dict) -> str:
    return workload.get("opt", "minimal")


def generate_config(workload: dict, size: int, temp_dir: Path) -> dict:
    target = target_name(workload, size)
    out = indiv_path(target)
    if out.exists():
        cfg = json.loads(out.read_text())
        if cfg.get("ocycle_opt_kind") == opt_kind(workload):
            cfg["s_dcsf"][0] = data_mem_size(workload, size)
            cfg["t_mparam_target"] = cfg.get("t_mparam_target", target)
            cfg["mem_mparam_target"] = target
            cfg["data_mem_target"] = target
            cfg["data_mem_size"] = size
            cfg["per_input_t_dcsf"] = cfg.get("shared_t_dcsf") is not True
            out.write_text(json.dumps(cfg, indent=2) + "\n")
            print(f"[skip] {OBV_GROUP}/{target}", flush=True)
            return cfg

    subdir = temp_dir / target
    subdir.mkdir(parents=True, exist_ok=True)
    ocycle_path = subdir / "ocycle.json"
    oram_path = subdir / "oram.json"
    print(f"[gen ] {OBV_GROUP}/{target} opt={opt_kind(workload)}", flush=True)
    bu.opt_obv_ocycle(OBV_GROUP, target, opt_kind=opt_kind(workload), output=str(ocycle_path))
    bu.opt_obv_oram(OBV_GROUP, target, ocycle=str(ocycle_path), output=str(oram_path), sd=0.00001, max_iter=1_000_000, timeout=120)
    oram = json.loads(oram_path.read_text())
    cfg = {
        "t_dcsf": oram["fo_periods"],
        "s_dcsf": [data_mem_size(workload, size), *oram["memsz_dcsf"][1:]],
        "ocycle": json.loads(ocycle_path.read_text()),
        "ocycle_opt_kind": opt_kind(workload),
        "t_mparam_target": target,
        "mem_mparam_target": target,
        "data_mem_target": target,
        "data_mem_size": size,
        "per_input_t_dcsf": True,
        "shared_t_dcsf": False,
    }
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(cfg, indent=2) + "\n")
    return cfg


def apply_shared_periods(rows: list[tuple[dict, int]], configs: dict[str, dict]) -> None:
    for workload, size in rows:
        if "shared_t" not in workload:
            continue
        target = target_name(workload, size)
        source = target_name(workload, workload["shared_t"])
        cfg = dict(configs[target])
        cfg["t_dcsf"] = configs[source]["t_dcsf"]
        cfg["t_mparam_target"] = source
        cfg["shared_t_dcsf"] = True
        cfg["shared_t_dcsf_source"] = source
        cfg["per_input_t_dcsf"] = target == source
        indiv_path(target).write_text(json.dumps(cfg, indent=2) + "\n")
        configs[target] = cfg


def print_table(rows: list[tuple[dict, int]], configs: dict[str, dict], elapsed: float) -> None:
    print(f"\nGenerated parameters for {len(rows)} target(s) in {elapsed:.1f}s")
    print("target                         opt      t_dcsf              s_dcsf")
    print("-----------------------------  -------  ------------------  ------------------")
    for workload, size in rows:
        target = target_name(workload, size)
        cfg = configs[target]
        print(f"{target:<29}  {cfg['ocycle_opt_kind']:<7}  {str(cfg['t_dcsf']):<18}  {cfg['s_dcsf']}")


def main() -> None:
    if len(sys.argv) > 2:
        raise SystemExit(f"usage: {sys.argv[0]} [endpoints|paper]")
    profile = sys.argv[1] if len(sys.argv) == 2 else "paper"
    rows = target_rows(profile)
    INDIV_DIR.mkdir(parents=True, exist_ok=True)
    cargo_build_all()
    start = time.time()
    with tempfile.TemporaryDirectory(prefix="gen_params_") as temp_name:
        configs = {target_name(workload, size): generate_config(workload, size, Path(temp_name)) for workload, size in rows}
    apply_shared_periods(rows, configs)
    print_table(rows, configs, time.time() - start)


if __name__ == "__main__":
    main()
