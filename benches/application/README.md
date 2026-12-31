# Application-shaped benchmark workloads

These are deterministic, synthetic workloads with observable outputs. They are
not a complete JSON parser, a production HTTP server or a universal language
ranking. The JSON scanner aggregates tokens in a generated schema-limited
event batch; sorting performs a stable 250,000-record merge sort; HTTP serves
a fixed localhost JSON endpoint with bytewise correctness checks; sensor
processing exercises one and four real workers. Input generators, equivalent
Train/Rust/C++/Zig sources and raw receipts are present. No external network
service or private workload is used by the HTTP benchmark.

The original eight `benches/run.py` workloads and instruction gate remain
unchanged. Do not compare workload algorithms or safety profiles silently.

## Build

Run from this directory with a real installed `trainself`, `clang`, `rustc`,
`g++`, and Zig. Use absolute executable paths via `TRAINSELF`,
`TRAIN_CLANG`, `RUSTC`, `CXX` and `ZIG`; shells' PATH defaults work for
normal installations. On Linux x86-64 the native back end is also built.

    TRAINSELF=/absolute/path/to/trainself ./build.sh

Run `TRAINSELF_OLD=/absolute/path/to/2.5.3/trainself` as an additional
environment variable to build paired old-platform binaries. Benchmarks include
process startup unless the per-workload README says otherwise. The application
measurements use clang O2, checked Rust (`-O -C overflow-checks=on`), GCC C++
O2 and Zig ReleaseSafe. C++ uses bounded unsigned arithmetic with checked
indexing where applicable, not identical runtime overflow instrumentation.
See each workload's README for scope. The old local compiler paths in those
README examples can be replaced with your installation's paths or the common
build script.

## Measure

After ALL unrelated compiler and test jobs have finished, choose available
CPUs and run repeated checksum-verified rotating measurements. For example:

    python3 run_compute.py json 14460656000 train-clang rust-json cpp-json zig-json train-native --runs 10 --cpus 0 --output results/my-json.json
    python3 run_compute.py sort '250000 458994699 0' train-clang sort-rust sort-cpp sort-zig train-native --runs 10 --cpus 0 --output results/my-sort.json
    python3 run_compute.py concurrency 3911395880114 train-clang4 rust4 cpp4 zig4 train-native4 --runs 7 --cpus 0-3 --output results/my-workers.json
    (cd http && taskset -c 8 python3 client.py ./train-clang-http ./rust-http ./cpp-http ./zig-http ./train-http --requests 3000 --warmup 100 --runs 5 --server-cpu 0 > ../results/my-http.json)

Include old binaries in the rotation rather than comparing separate sessions.
The initial 2.5.3 receipts use names from the initial benchmark harness; the
2.5.4 targeted receipt names `release254-clang` and `release254-native` identify
the new compiler. No timings have been normalized or edited. Shared-runner
outliers are retained in the raw JSON.

The local HTTP client checks identical response bytes, handles split requests
and invalid endpoint requests, and times 3,000 connections, including TCP and
client overhead but excluding server startup; it is not a framework ranking.
