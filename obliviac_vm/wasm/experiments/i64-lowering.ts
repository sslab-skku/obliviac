import { $ } from "bun";
import { wasm_stat_opcnt } from "../wasm-opcodecnt";
// import { exec_wasm_opt } from "../wasm-opt";

async function main() {
  const TMP_DIR = "/tmp/";
  const f_name = "blake3.wasm";
  const f_orig = __dirname + "/../external/" + f_name;
  const f_opt_0 = TMP_DIR + f_name + ".opt.0.wasm";
  const f_opt_1 = TMP_DIR + f_name + ".opt.1.wasm";

  await exec_wasm_opt(f_orig, f_opt_0, ["--remove-non-js-ops", "--flatten", "--i64-to-i32-lowering"]);
  // await exec_wasm_opt(f_orig, f_opt_0, ["--flatten", "--memory64-lowering"]);

  const optcnt_orig = await wasm_stat_opcnt(f_orig);
  const optcnt_opt_0 = await wasm_stat_opcnt(f_opt_0);
  const records = ['dtype', 'op', 'n_op', 'n_imm', 'n_uniq_imm'];

  console.log("Before:")
  console.table(optcnt_orig, records);
  console.log("After:")
  console.table(optcnt_opt_0, records);

}

async function exec_wasm_opt(wasm_file: string, out_file: string, args: string[] = []) {
  const WASM_OPT = "wasm-opt";
  const WASM_OPT_ARGS_ALWAYS = ["-mvp"];
  args = [...WASM_OPT_ARGS_ALWAYS, ...args];
  try {
    const res = await $`${WASM_OPT} ${args} ${wasm_file} -o ${out_file}`.quiet();
  } catch (e: any) {
    console.error(e.stderr.toString());
    throw e;
  }
}

await main();