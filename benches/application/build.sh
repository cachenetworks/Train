#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
T=$(command -v "${TRAINSELF:-trainself}")
R=$(command -v "${RUSTC:-rustc}")
C=$(command -v "${CXX:-g++}")
Z=$(command -v "${ZIG:-zig}")
export TRAIN_CLANG=$(command -v "${TRAIN_CLANG:-clang}")
export ZIG_GLOBAL_CACHE_DIR="${ZIG_GLOBAL_CACHE_DIR:-$PWD/.zig-cache}"
mkdir -p "$ZIG_GLOBAL_CACHE_DIR"
if [[ -n "${TRAINSELF_OLD:-}" ]]; then OLD=$(command -v "$TRAINSELF_OLD"); fi
(
 cd json
 python3 generate.py
 cat input.train scan.train > benchmark.train
 python3 verify.py
 "$T" benchmark.train --backend clang --link -O2 -o train-clang
 "$T" benchmark.train --backend native -o train-native
 "$R" -O -C overflow-checks=on scanner.rs -o rust-json
 "$C" -O2 -std=c++17 scanner.cpp -o cpp-json
 "$Z" build-exe scanner.zig -O ReleaseSafe -lc -femit-bin=zig-json
 if [[ -n "${OLD:-}" ]]; then "$OLD" benchmark.train --backend clang --link -O2 -o train-json-clang; "$OLD" benchmark.train --backend native -o train-json; fi
)
(
 cd sort
 python3 oracle.py
 "$T" sort.train --backend clang --link -O2 -o train-clang
 "$T" sort.train --backend native -o train-native
 "$R" -O -C overflow-checks=on sort.rs -o sort-rust
 "$C" -std=c++17 -O2 -D_GLIBCXX_ASSERTIONS sort.cpp -o sort-cpp
 "$Z" build-exe sort.zig -O ReleaseSafe -lc -femit-bin=sort-zig
 if [[ -n "${OLD:-}" ]]; then "$OLD" sort.train --backend clang --link -O2 -o sort-train-clang; "$OLD" sort.train --backend native -o sort-train-native; fi
)
(
 cd concurrency
 for w in 1 4; do
  "$T" "workers$w.train" --backend clang --link -O2 -o "train-clang$w"
  "$T" "workers$w.train" --backend native -o "train-native$w"
  "$C" -std=c++17 -O2 -pthread -DWORKERS=$w workers.cpp -o "cpp$w"
 done
 "$R" --edition=2021 -O -C overflow-checks=on --cfg workers_one workers.rs -o rust1
 "$R" --edition=2021 -O -C overflow-checks=on workers.rs -o rust4
 "$Z" build-exe -O ReleaseSafe -lc --dep cfg -Mroot=workers.zig -Mcfg=one.zig -femit-bin=zig1
 "$Z" build-exe -O ReleaseSafe -lc --dep cfg -Mroot=workers.zig -Mcfg=four.zig -femit-bin=zig4
)
(
 cd http
 "$T" --backend clang --link -O2 server.train -o train-clang-http
 "$T" --backend native server.train -o train-http
 "$R" --edition=2021 -O -C overflow-checks=on server.rs -o rust-http
 "$C" -O2 -Wall -Wextra server.cpp -o cpp-http
 "$Z" build-exe server.zig -O ReleaseSafe -lc -femit-bin=zig-http
)
