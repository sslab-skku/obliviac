import { $ } from "bun";
// import _ from "lodash";

const WASM_OPT = "wasm-opt";
const WASM_OPT_ARGS_ALWAYS = ["-mvp"];

export async function exec_wasm_opt(wasm_file: string, out_file: string, known_args: string[] = []) {
  const args = [...WASM_OPT_ARGS_ALWAYS, ...known_args];
  try {
    const res = await $`${WASM_OPT} ${args} ${wasm_file} -o ${out_file}`.quiet();
  } catch (e: any) {
    console.error(e.stderr.toString());
    throw e;
  }
  // if (res.exitCode !== 0) {
  //   throw new Error(`${WASM_OPT} ${WASM_OPT_ARGS_ALWAYS.join(" ")} ${wasm_file} failed: ${res.stderr.toString()}`);
  // }
}
