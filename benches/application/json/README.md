# Event JSON token aggregation
This is an application-style schema-limited processing workload, not a general-purpose JSON validator or a benchmark of arbitrary JSON libraries. The input is a deterministic JSON array of 256 event records with id, name, region, active, value, tags, latency, and error fields. Nested arrays, escaped quotes, strings, nonnegative integers, Boolean and null appear. Each scanner visits all 34,901 input bytes 500 times (17,450,500 bytes) and prints an aggregate: the sum of parsed integers plus decoded ASCII bytes of keys and string values. Boolean/null contribute zero. Escape handling is limited to the generated quote escapes (no general Unicode escapes, floats, signed numbers, or syntax validation). The same checked algorithm and corpus run in all implementations; a separate Python full JSON parser walks the decoded tree to independently check the answer. No file I/O is timed beyond process startup/output: all four use an embedded immutable corpus; Train copies the literal into a String once.

## Reproduce
From this directory:
```sh
python3 generate.py
cat input.train scan.train > benchmark.train
python3 verify.py
../toolchain/train-2.5.3-linux-x86_64/bin/trainself benchmark.train --backend native -o train-json
g++ -O2 -std=c++17 scanner.cpp -o cpp-json
rustc -O -C overflow-checks=on scanner.rs -o rust-json
zig build-exe -O ReleaseSafe -lc scanner.zig -femit-bin=zig-json
```
For LLVM, use the exact installed Train 2.5.3 compiler with `--backend clang --clang /path/to/clang --link -O2` and record its selected optimization level. Each program must print 14460656000. Rust black_box, Zig doNotOptimizeAway and the C++ memory clobber prevent the compiler trivially hoisting the repeated scan of the invariant corpus. C++ uses at() and explicit overflow checks for data arithmetic; counters are bounded by known corpus size. Train's safe byte accessor checks bounds. No new optimization or source changes to Train itself.

Timing should use serial rotating-order runs on identical hardware/environment, checksum every run and report compiler versions, flags, median/min/max, raw process wall time and limitations. Do not claim a win for general JSON parsing based on these results.
