import re
import subprocess
from pathlib import Path
import sys

def proj_dir():
    cur = Path(__file__).resolve()
    while not (cur / ".git").exists():
        cur = cur.parent
    return cur

def cargo_run_bin(bin, args: list[str]):
    return subprocess.run(
        ["cargo", "run", "--release", "--quiet", "--bin", bin, "--"] + args,
        capture_output=True,
        text=True,
    )


def cargo_build_bin(bin):
    res = subprocess.run(["cargo", "build", "--release", "--bin", bin], capture_output=True)
    if res.returncode != 0:
        print("Build Error: \n")
        print(res.stderr)
        sys.exit(1)

def cargo_build_all():
    res = subprocess.run(["cargo", "build", "--release"], capture_output=True, text=True)
    if res.returncode != 0:
        print(f"Build Error:")
        print(res.stderr)
        sys.exit(1)


def run_release_bin(bin, args: list[str], cwd = None, capture_output=True):
    if cwd is None:
        cwd = proj_dir()
    bin_path = proj_dir() / "target/release" / bin
    res = subprocess.run(
        [bin_path.as_posix()] + args, capture_output=capture_output, text=True, cwd=cwd
    )
    if res.returncode != 0:
        print("Process Error: \n", end="")
        if capture_output:
            print("stderr:\n", res.stderr)
            print("stdout:\n", res.stdout)
        sys.exit(1)
    return res


def bench_wasmtime(group, target):
    return bench_wasm_runtime("wasmtime", group, target)


def bench_wasmi(group, target):
    return bench_wasm_runtime("wasmi", group, target)


def bench_wasm_runtime(runtime, group, target):
    result = run_release_bin(
        f"bench_{runtime}", [f"--group={group}", f"--target={target}"]
    )

    out = result.stdout.strip()
    time_ns = int(re.search(r"elapsed_ns=(\d+)", out).group(1))
    return time_ns


def bench_obv_args(
    group,
    target,
    ocycle,
    fo_periods,
    memsz_dcsf=None,
    measure_repeat=None,
    invoke_repeat=None,
):
    args = [
        f"--group={group}",
        f"--target={target}",
        f"--ocycle={ocycle}",
        f"--fo-periods={','.join([str(p) for p in fo_periods])}",
    ]
    if memsz_dcsf is not None:
        args.append(f"--memsz-dcsf={','.join([str(m) for m in memsz_dcsf])}")
    if measure_repeat is not None:
        args.append(f"--measure-repeat={measure_repeat}")
    if invoke_repeat is not None:
        args.append(f"--invoke-repeat={invoke_repeat}")
    return args


def bench_obv(
    group,
    target,
    ocycle,
    fo_periods,
    memsz_dcsf=None,
    repeat=10,
    measure_repeat=None,
    invoke_repeat=None,
    capture_output=True,
):
    times = []
    for _ in range(repeat):
        result = run_release_bin(
            "bench_obv",
            bench_obv_args(
                group,
                target,
                ocycle,
                fo_periods,
                memsz_dcsf,
                measure_repeat,
                invoke_repeat,
            ),
            capture_output=capture_output,
        )

        if result.returncode != 0:
            print("Process Error stderr: \n", result.stderr)
            print("Process Error stdout: \n", result.stdout)
            exit(1)

        out = result.stdout.strip()
        time_ns = int(re.search(r"elapsed_ns=(\d+)", out).group(1))
        times.append(time_ns)

    return sum(times) / len(times)


def bench_obv_oram_count(group, target, ocycle, fo_periods, memsz_dcsf=None, capture_output=True):
    result = run_release_bin(
        "bench_obv",
        bench_obv_args(group, target, ocycle, fo_periods, memsz_dcsf) + ["--count-oram"],
        capture_output=capture_output,
    )
    out = result.stdout.strip()
    m = re.search(r"oram_cnt_dcfs=\[(\d+),(\d+),(\d+),(\d+)\]", out)
    if not m:
        print("Could not parse ORAM count stdout:\n", result.stdout)
        exit(1)
    return tuple(int(x) for x in m.groups())

def opt_obv_ocycle(group, target, opt_kind, output, stagnation=20, memctl_interval=5, capture_output=True):
    res = run_release_bin(
        "opt_obv_ocycle",
        [
            f"--group={group}",
            f"--target={target}",
            f"--opt-kind={opt_kind}",
            f"--output={output}",
            f"--stagnation={stagnation}",
            f"--memctl-interval={memctl_interval}",
        ],
        capture_output=capture_output,
    )
    return res

def opt_obv_oram(group, target, ocycle, output, sd=0.01, max_iter=100, timeout=600, capture_output=True):
    res = run_release_bin(
        "opt_obv_oram",
        [
            f"--group={group}",
            f"--target={target}",
            f"--ocycle={ocycle}",
            f"--output={output}",
            f"--max-iter={max_iter}",
            f"--timeout={timeout}",
            f"--sd={sd}",
        ],
        capture_output=capture_output,
    )
    return res
