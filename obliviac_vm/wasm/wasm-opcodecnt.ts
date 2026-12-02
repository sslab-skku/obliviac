import { $ } from "bun";
import _ from "lodash";


type ParsedOpCntLine = {
  dtype: string,
  op: string;
  immediates: number[];
  count: number;
}

export type OpCount = {
  dtype: string;
  op: string;
  n_op: number;
  n_imm: number;
  n_uniq_imm: number;
  uniq_imms: number[][];
}

// await main(__dirname + '/mbedtls/eval_aes.wasm');
await main(__dirname + '/mbedtls/eval_rsa.wasm');
// await main(__dirname + '/external/blake3.wasm');

async function main(wasm_file: string) {
  const parsed = await parseWasmOpcodeCount(wasm_file);

  // console.log(parsed);
  console.log("All:")
  console.table(parsed, ['count', 'dtype', 'op', 'immediates']);

  let processed = processParsed(parsed);

  console.log("Processed (grouped and sorted):")
  console.table(processed, ['n_op', 'dtype', 'op']);

  let info = new OpCntInfo(wasm_file, processed);
  console.table(info.count_tricky_ops());

  return processed;
}

export async function wasm_stat_opcnt(wasm_file: string) {
  const parsed = await parseWasmOpcodeCount(wasm_file);
  return processParsed(parsed);
}

function processParsed(parsed: ParsedOpCntLine[]) {
  // Group by dtype and op
  const grouped: OpCount[] = _(parsed).groupBy(i => [i.dtype, i.op]).map((v, k) => ({
    dtype: v[0].dtype,
    op: v[0].op,
    n_op: _.sumBy(v, 'count'),
    n_imm: _.filter(v, i => i.immediates.length > 0).length,
    uniq_imms: _.uniq(v.map((op) => op.immediates)),
  }))
    .map((v) => ({
      ...v,
      n_uniq_imm: v.uniq_imms.length,
    })).value();

  // console.log("Grouped:")
  // console.table(grouped, ['count', 'dtype', 'op']);


  // Sorted
  const sorted = _(grouped).sortBy('n_op').reverse().sortBy('dtype').sortBy(v => {
    switch (v.dtype) {
      case 'i64':
        return 0;
      case 'i32':
        return 1;
      default:
        return 2;
    }
  }).value()

  return sorted;
}

async function parseWasmOpcodeCount(wasm_file: string) {
  const result: ParsedOpCntLine[] = [];


  let res = await $`wasm-opcodecnt --separator=':=' ${wasm_file}`.quiet();
  if (res.exitCode !== 0) {
    throw new Error(`wasm-opcodecnt ${wasm_file} failed: ${res.stderr}`);
  }
  let content = res.text();

  // Split content into lines
  const lines = content.trim().split('\n');

  let currentSection = null;

  // Process each line
  for (let line of lines) {
    // Skip empty lines
    line = line.trim();
    if (line === '') continue;

    // Skip unused info
    if (line.match(/Total.*: \d+$/)) {
      continue;
    }

    // Detect section headers
    if (line.match(/Opcode counts:$/)) {
      currentSection = 'basic';
      continue;
    } else if (line.match(/Opcode.*immediates:$/)) {
      currentSection = 'immediate';
      continue;
    }

    // Parse count lines
    const [opcnt_key, count] = line.split(':=');
    const [opcode, imm_str = null] = opcnt_key.split(' ');

    let immediates: number[];
    if (imm_str === null) {
      immediates = [];
    } else {
      immediates = imm_str.split(/,\s*/).filter((s) => s.match(/^\d+$/)).map(s => parseInt(s));
    }

    let dtype: string;
    let op: string;

    if (opcode.includes('.')) {
      let s = opcode.split('.');
      dtype = s[0];
      op = s[1];
    } else {
      dtype = 'none';
      op = opcode;
    }


    result.push({
      dtype,
      op,
      immediates,
      count: parseInt(count),
    });
  }

  return result;
}


export class OpCntInfo {
  constructor(public file_name: string, public opcnts: OpCount[]) {
  }

  count_tricky_ops() {
    let call_ind = this.opcnts.filter(i => i.op === 'call_indirect')[0].n_op;
    let br_table = this.opcnts.filter(i => i.op === 'br_table')[0].n_op;
    let i64_ops = this.opcnts.filter(i => i.dtype === 'i64').map(i => i.n_op).reduce((a, b) => a + b, 0);
    let unreach = this.opcnts.filter(i => i.op === 'unreachable')[0].n_op;
    return {
      file_name: this.file_name,
      call_ind,
      br_table,
      i64_ops,
      unreach,
    }
  }
}
