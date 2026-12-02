import gdb
import json
import re
import struct
import sys


def gdb_string(name: str, default: str) -> str:
    clean = name.removeprefix("$")
    try:
        value = gdb.convenience_variable(clean)
        return value.string() if value is not None else default
    except gdb.error:
        return default


def gdb_int(name: str, default: int) -> int:
    clean = name.removeprefix("$")
    try:
        value = gdb.convenience_variable(clean)
        return int(value) if value is not None else default
    except gdb.error:
        return default


OUT_PATH = gdb_string("$obv_trace_out", "obv_trace.jsonl")
MAX_STEPS = gdb_int("$obv_trace_max_steps", 20000)

X86_REGS = {
    "rax", "rbx", "rcx", "rdx", "rsi", "rdi", "rsp", "rbp",
    "eax", "ebx", "ecx", "edx", "esi", "edi", "esp", "ebp",
    "ax",  "bx",  "cx",  "dx",  "si",  "di",  "sp",  "bp",
    "ah",  "bh",  "ch",  "dh",
    "al",  "bl",  "cl",  "dl",  "sil", "dil", "spl", "bpl",
    "rip", "eip", "ip",
}
for _i in range(8, 16):
    X86_REGS.update({f"r{_i}", f"r{_i}d", f"r{_i}w", f"r{_i}b"})

SEGMENT_REGS = {"fs", "gs", "cs", "ds", "es", "ss"}

MEM_OPERAND_RE = re.compile(r"\[([^\[\]]+)\]")
TOKEN_RE = re.compile(r"\b([a-z][a-z0-9]*)\b")


def prefix_registers(expr: str) -> str:
    """Turn 'rbx+rax*4+0x10' into '$rbx+$rax*4+0x10' for gdb.parse_and_eval."""
    return TOKEN_RE.sub(
        lambda m: f"${m.group(1)}" if m.group(1) in X86_REGS else m.group(1),
        expr,
    )


def memory_operand_addresses(asm: str) -> list:
    addrs = []
    for m in MEM_OPERAND_RE.finditer(asm):
        operand = m.group(1).strip()
        head = operand.split(":", 1)[0].strip().lower()
        if head in SEGMENT_REGS:
            continue
        try:
            addrs.append(int(gdb.parse_and_eval(prefix_registers(operand))) & 0xFFFFFFFFFFFFFFFF)
        except gdb.error:
            pass
    return addrs


def read_oram_regions() -> list:
    """Read fixed_oram{1..4}_{base,end} globals.

    Returns a list of (lo, hi, "M1"..."M4") for each populated slot. Rust
    `static mut` symbols don't evaluate to their stored value in gdb, so we
    explicitly deref `&name` as an unsigned long pointer.
    """
    inf = gdb.selected_inferior()
    out = []

    def sym_addr(name: str) -> int | None:
        try:
            line = gdb.execute(f"info address {name}", to_string=True)
        except gdb.error:
            return None
        m = re.search(r"0x[0-9a-fA-F]+", line)
        return int(m.group(0), 16) if m else None

    for i in (1, 2, 3, 4):
        base_sym = sym_addr(f"fixed_oram{i}_base")
        end_sym = sym_addr(f"fixed_oram{i}_end")
        if base_sym is None or end_sym is None:
            print(f"[gdb_trace] fixed_oram{i}: symbol missing", file=sys.stderr)
            continue
        base = struct.unpack("<Q", inf.read_memory(base_sym, 8).tobytes())[0]
        end = struct.unpack("<Q", inf.read_memory(end_sym, 8).tobytes())[0]
        print(f"[gdb_trace] fixed_oram{i}: base=0x{base:x} end=0x{end:x}",
              file=sys.stderr)
        if base != 0 and end > base:
            out.append((base, end, f"M{i}"))
    return out


def label_addr(addr: int, regions: list) -> str | None:
    for lo, hi, oid in regions:
        if lo <= addr < hi:
            return oid
    return None


def trace_loop(out_path: str, max_steps: int) -> int:
    arch = gdb.selected_frame().architecture()
    regions = read_oram_regions()
    for lo, hi, oid in regions:
        print(f"[gdb_trace] {oid}: [0x{lo:x}, 0x{hi:x})", file=sys.stderr)
    written = 0
    with open(out_path, "w") as out:
        for k in range(max_steps):
            try:
                pc = int(gdb.selected_frame().pc())
                disas = arch.disassemble(pc, count=1)[0]
            except gdb.error as e:
                print(f"[gdb_trace] stopped: {e}", file=sys.stderr)
                break

            try:
                rbx = int(gdb.parse_and_eval("$rbx")) & 0xFFFFFFFFFFFFFFFF
            except gdb.error:
                rbx = None

            mem_addrs = memory_operand_addresses(disas["asm"])
            mem_addr = mem_addrs[0] if mem_addrs else None

            oram_addr = None
            oram_type = None
            for a in mem_addrs:
                oid = label_addr(a, regions)
                if oid is not None:
                    oram_addr = a
                    oram_type = oid
                    break

            record = {
                "k": k,
                "pc": pc,
                "inst": disas["asm"],
                "rbx": rbx,
                "mem_addr": mem_addr,
                "oram_addr": oram_addr,
                "oram_type": oram_type,
            }
            out.write(json.dumps(record) + "\n")
            written += 1

            try:
                gdb.execute("stepi", to_string=True)
            except gdb.error as e:
                print(f"[gdb_trace] stepi failed at k={k}: {e}", file=sys.stderr)
                break
    return written


def main():
    gdb.execute("set pagination off")
    gdb.execute("set disassembly-flavor intel")
    gdb.execute("set step-mode on")
    gdb.execute("set confirm off")

    bp = gdb.Breakpoint("single_step_entry")
    bp.silent = True

    gdb.execute("run")

    gdb.execute("finish", to_string=True)
    for _ in range(32):
        line = gdb.execute("info symbol $rip", to_string=True)
        if "No symbol matches" in line:
            break
        gdb.execute("stepi", to_string=True)
    else:
        print("[gdb_trace] warning: never left Rust trampoline", file=sys.stderr)

    n = trace_loop(OUT_PATH, MAX_STEPS)
    print(f"[gdb_trace] wrote {n} records to {OUT_PATH}", file=sys.stderr)

    gdb.execute("quit")


main()
