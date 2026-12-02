# OBLIVIAC: A Principled Virtual Architecture for Oblivious Computation
This repository contains the implementation for [OBLIVIAC: A Principled Virtual Architecture for Oblivious Computation (SP '26)](https://www.computer.org/csdl/proceedings-article/sp/2027/553600a436/2lvCUsKb3J6).


## Quickstart & Playground
*AVX-512 support.* OBLIVIAC requires AVX-512 support. Check your CPU with `cat /proc/cpuinfo | grep avx512`.

**Quickstart.** The playground script enters the Docker environment automatically. On the first run, it builds the `obliviac` Docker image, compiles `obliviac_playground.c` to WASM, builds OBLIVIAC, and prints the `output` symbol.

```sh
./obliviac_playground.sh
```


The output should look like:

```plaintext
420  6f 62 ...  65  |obliviac-plainte|
430  78 74 ...  00  |xt..............|
```

- This hexdump shows the output of `vigenere_decode(output, "cuP\\*^Uvpc V]\"XX,i", "s3cr3t");`.
- You can change `obliviac_playground.c` to test other functions, or write your own C code.

## Project structure
The core OBLIVIAC directories are:
- `obliviac_vm/src`: Core OBLIVIAC VM implementation built with the metaprogramming framework.
    - `compiler/`: *Metaprogramming framework.* Machine compiler and code generation support.
    - `register/`: *Metaprogramming framework.* Virtual register definitions and register-generation utilities.
    - `oarch/`: OBLIVIAC architecture definitions and instruction-level abstractions.
        - e.g., [obliviac_vm/src/oarch/opcode.rs:86](./obliviac_vm/src/oarch/opcode.rs#L86) defines the OBLIVIAC ISA and its binary encodings.
    - `storage/`: *Cache and memory controller* implementations.
        - e.g., [obliviac_vm/src/storage/mmu.rs:393](./obliviac_vm/src/storage/mmu.rs#L393) replaces the AVX-512 cache line with a linear ORAM block.
    - `omachine/`: Machine execution logic and VM state management.
    - `omachine/machine/units`: Execution units *(IXUs)* for arithmetic, control flow, data movement, and stack operations.
        - e.g., [obliviac_vm/src/omachine/machine/units/control.rs](./obliviac_vm/src/omachine/machine/units/control.rs) implements the control-flow instructions.
- `evaluation/`: Evaluation scripts, configs, machine parameters, and analysis helpers.
- `src/`: WASM-to-OBLIVIAC transpiler, evaluator support code, and CLI binaries.
- `apps/`: Benchmark application sources and build inputs for crypto, Mbed TLS, and libsodium workloads.


## Environment Setup

**AVX-512 support.** OBLIVIAC repurposes AVX-512 instructions to create a large unobservable execution space. You can check whether your CPU supports AVX-512 by running `cat /proc/cpuinfo | grep avx512`.

**Rust toolchain.** OBLIVIAC is implemented in Rust, so the latest Rust toolchain is enough to build and test it. You can install Rust from https://www.rust-lang.org/tools/install, or run the following command:

```sh
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```


**Dockerfile (Recommended).** We provide a Dockerfile that sets up the environment used for the OBLIVIAC evaluation. The following command builds our Docker image `obliviac`:
```sh
$ docker/build.sh
```

After the build finishes, you can enter the container with:
```sh
$ docker/run -- bash # or docker/run -- echo "hello"
```

After entering the container, you can build and test OBLIVIAC:
```sh
# After $ docker/run -- bash
$ cargo build
$ cargo test --test fast_test_machine_crypto
```

**Native/LXD package dependencies.** If you reproduce the environment without Docker, install the same Ubuntu 22.04 packages used for the evaluation container:

```sh
sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  autoconf automake build-essential ca-certificates ccache \
  clang clang-13 clang-14 cmake git libssl-dev libtool \
  libxml2-dev lld lld-14 ltrace make ninja-build nodejs \
  pkg-config python3 python3-pip python3.10-venv rsync \
  wabt wget xz-utils zlib1g-dev
```

The OBLIVIAC WASM lowering path also needs the vendored Binaryen `wasm-opt`:

```sh
./scripts/build_binaryen.sh
export PATH="$PWD/binaryen/build/bin:$PATH"
```


## Correctness

We validate OBLIVIAC's correctness by comparing memory outputs from OBLIVIAC and Wasmtime across the 50 programs used for evaluation: 34 cryptographic and algorithmic benchmarks from prior work, 4 algorithms from Mbed TLS, and 12 cryptographic algorithms from libsodium.

**Testing OBLIVIAC VM (~6 minutes).**
The following commands run machine-parameter optimization, run both the OBLIVIAC and Wasmtime tests, and compare their memory outputs. They take about 5 to 6 minutes.

```sh
cargo test --test fast_test_machine_crypto # ~1 minute
cargo test --test fast_test_machine_realworld # ~5 minutes
```


**Quick testing with emulator (~3 seconds).** For development, we also implemented a simple OBLIVIAC emulator to validate our ISA. The following commands run the same tests with the emulator for faster feedback:

```sh
cargo test --test fast_test_emulator_crypto
cargo test --test fast_test_emulator_realworld
```



## Evaluations

The four root scripts reproduce the experiments in Section 9.

```bash
docker/run -- ./eval-1__trace_uniformity.sh 
docker/run -- ./eval-2__vs-obelix.sh # --full
docker/run -- ./eval-3__crypto.sh # --full
docker/run -- ./eval-4__realworld.sh # --full
```

Outputs go under `eval_reporduce/`.

## Compile the target programs
The repository ships pre-built WASM binaries for the benchmarks in the `bench_target/` directory. You can also compile the WASM binaries by running `scripts/build_targets.sh`, which writes the outputs to `bench_build/`. After the build finishes, validate the outputs with the following commands:

```sh
docker/run -e BENCH_TARGET_DIR=./bench_build -- cargo test --test fast_test_emulator_crypto
docker/run -e BENCH_TARGET_DIR=./bench_build -- cargo test --test fast_test_emulator_realworld
```
