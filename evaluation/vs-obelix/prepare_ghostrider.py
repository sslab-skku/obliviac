#!/usr/bin/env python3
"""Generate and build GhostRider targets for the vs-Obelix evaluation."""

from __future__ import annotations

import shutil
import subprocess
import sys
from pathlib import Path

from eval_ghostrider import PROJ_DIR, TEMPLATE_DIR, render_template, target_name, target_rows

SCRIPT_DIR = Path(__file__).resolve().parent
OBV_SRC_DIR = SCRIPT_DIR / "generated" / "obv_src"
BENCH_TARGET_DIR = PROJ_DIR / "bench_target"
OBV_GROUP_DIR = BENCH_TARGET_DIR / "crypto" / "ghostrider"
OBELIX_SMALL_DIR = SCRIPT_DIR / "obelix-repo" / "examples" / "small"
OBELIX_BIN_DIR = OBELIX_SMALL_DIR / "bin"
OBELIX_LIB = OBELIX_SMALL_DIR / "ghostrider_lib.c"
OBELIX_EVAL_PREFIX = "eval-ghostrider"


def run(cmd: list[str], cwd: Path | None = None) -> None:
    print("+ " + " ".join(str(c) for c in cmd), flush=True)
    subprocess.run(cmd, cwd=cwd, check=True)


def find_wasm_cc() -> str:
    for clang, linker in (("clang-13", "wasm-ld-13"), ("clang-14", "wasm-ld-14"), ("clang", "wasm-ld")):
        found = shutil.which(clang)
        if found and shutil.which(linker):
            return found
    raise SystemExit("missing clang/wasm-ld for generated OBLIVIAC targets")


def generate(profile: str) -> list[tuple[dict, int]]:
    selected = target_rows(profile)
    if OBV_SRC_DIR.exists():
        shutil.rmtree(OBV_SRC_DIR)
    for old_eval in OBELIX_SMALL_DIR.glob(f"{OBELIX_EVAL_PREFIX}-*.c"):
        old_eval.unlink()
    if OBELIX_LIB.exists():
        OBELIX_LIB.unlink()

    OBV_SRC_DIR.mkdir(parents=True, exist_ok=True)
    OBELIX_BIN_DIR.mkdir(parents=True, exist_ok=True)
    for workload, size in selected:
        (OBV_SRC_DIR / f"{target_name(workload, size)}.c").write_text(render_template(workload, size, "obliviac", "obliviac"))
        (OBELIX_SMALL_DIR / f"{OBELIX_EVAL_PREFIX}-{workload['name']}-{size}.c").write_text(render_template(workload, size, "eval", "obelix_eval"))

    lib_parts = [
        "#include <stdint.h>\n",
        "static inline int ghostrider_select_int(int oldv, int newv, unsigned take)\n"
        "{\n"
        "    unsigned mask = 0u - take;\n"
        "    return (int)(((unsigned)oldv & ~mask) | ((unsigned)newv & mask));\n"
        "}\n",
    ]
    for workload, size in selected:
        lib_parts.append(render_template(workload, size, "obelix", "obelix_lib"))
    OBELIX_LIB.write_text("\n".join(lib_parts))
    return selected


def build_obv(selected: list[tuple[dict, int]]) -> None:
    build_script = SCRIPT_DIR / "generated" / "build_obv_ghostrider.sh"
    build_script.write_text(
        f"""#!/usr/bin/env bash
set -euo pipefail
cd "{OBV_SRC_DIR}"
source "{PROJ_DIR / 'apps' / 'crypto' / 'wasm-cc.inc.sh'}"
export PATH="{PROJ_DIR / 'binaryen' / 'build' / 'bin'}:{PROJ_DIR / 'binaryen' / 'bin'}:$PATH"
CC_ARGS=(-I "{PROJ_DIR / 'apps' / 'crypto'}")
WASM_CC="{find_wasm_cc()}"
for src in *.c; do
    wasm_cc "$src" main
done
"""
    )
    build_script.chmod(0o755)
    run([str(build_script)])

    OBV_GROUP_DIR.mkdir(parents=True, exist_ok=True)
    for workload, size in selected:
        target = target_name(workload, size)
        src_dir = OBV_SRC_DIR / "build" / f"{target}.out"
        dst_dir = OBV_GROUP_DIR / f"{target}.out"
        if dst_dir.exists():
            shutil.rmtree(dst_dir)
        dst_dir.mkdir(parents=True)
        shutil.copy2(src_dir / "main.lowered.wasm", dst_dir / "main.lowered.wasm")
        shutil.copy2(src_dir / "main.lowered.wat", dst_dir / "main.lowered.wat")


def build_obelix(selected: list[tuple[dict, int]]) -> None:
    clang = SCRIPT_DIR / "obelix-repo" / "obelix-build" / "bin" / "clang"
    lld = SCRIPT_DIR / "obelix-repo" / "obelix-build" / "bin" / "ld.lld"
    lib = OBELIX_BIN_DIR / "libghostrider.so"
    common = [
        str(clang),
        str(OBELIX_LIB.name),
        "-fPIC",
        "-shared",
        "-fno-semantic-interposition",
        "-fno-builtin",
        f"-fuse-ld={lld}",
        "-o",
        str(lib),
        "-std=c2x",
        "-O2",
        "-fsanitize=obelix",
        "-mllvm",
        "-fobelix-level=10",
        "-mllvm",
    ]
    run(common + ["-fobelix-stage=1"], cwd=OBELIX_SMALL_DIR)
    run(common + ["-fobelix-stage=2"], cwd=OBELIX_SMALL_DIR)

    for workload, size in selected:
        run(
            [
                str(clang),
                f"{OBELIX_EVAL_PREFIX}-{workload['name']}-{size}.c",
                "-o",
                str(OBELIX_BIN_DIR / f"eval-1-{workload['obelix']}-{size}"),
                "-DREPEAT_COUNT=1",
                "-std=c2x",
                "-O2",
                f"-L{OBELIX_BIN_DIR}",
                f"-Wl,-rpath,{OBELIX_BIN_DIR}",
                "-lghostrider",
                "-fsanitize=obelix",
                "-mllvm",
                "-fobelix-stage=1",
            ],
            cwd=OBELIX_SMALL_DIR,
        )


def main() -> None:
    if len(sys.argv) > 2:
        raise SystemExit(f"usage: {sys.argv[0]} [endpoints|paper]")
    profile = sys.argv[1] if len(sys.argv) == 2 else "paper"
    selected = generate(profile)
    print(f"Generated {len(selected)} GhostRider target(s) from {TEMPLATE_DIR}", flush=True)
    build_obv(selected)
    build_obelix(selected)
    print(f"Packaged OBLIVIAC targets under {BENCH_TARGET_DIR}")


if __name__ == "__main__":
    main()
