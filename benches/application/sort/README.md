# Stable transaction record sort

250,000 deterministic synthetic records, 32 bytes of logical data each (four u64 fields), generated with bounded Park–Miller-like recurrence. Sort lexicographically by timestamp and customer ID, preserving order of original sequence among ties. Timestamp/customer cardinality deliberately produces ties. Amount and sequence represent payload. Each version uses the same bottom-up, stable merge sort and fresh growable output container per pass, including identical comparator and branch ordering. No reserve call, so container-specific growth policies and allocator behavior affect results. This is a synthetic application-shaped workload, not a comparison of each language's fastest built-in sort or universal runtime performance.

The output is a row count, order-sensitive rolling checksum over all four fields, and number of violations of key order or tie stability. A separate Python reference sorts by key using Python's built-in stable sort. Expected output of all variants: 250000 458994699 0.

## Build and test
From this directory, with the release archive extracted under ../toolchain:

    ../toolchain/train-2.5.3-linux-x86_64/bin/trainself sort.train --backend native -o sort-train-native
    ../toolchain/train-2.5.3-linux-x86_64/bin/trainself sort.train --backend clang --link -O2 -o sort-train-clang
    rustc -O -C overflow-checks=on sort.rs -o sort-rust
    g++ -std=c++17 -O2 -D_GLIBCXX_ASSERTIONS sort.cpp -o sort-cpp
    ZIG_GLOBAL_CACHE_DIR="$PWD/zig-cache" zig build-exe sort.zig -O ReleaseSafe -lc -femit-bin=sort-zig
    python3 oracle.py

All five binaries were built successfully and returned the independent Python oracle result (Train native, Train clang at -O2, GCC 14.2, Rust 1.101.0 with overflow checks, Zig 0.17.1 ReleaseSafe). C++ uses std::vector::at for all reads; all arithmetic is unsigned and bounded by fixed problem size. PRNG products are below 2^47; checksum products below 2^38; run/index arithmetic below approximately 1 million. Rust checked overflow and Zig ReleaseSafe provide runtime arithmetic checks. C++ unsigned arithmetic is well-defined and does not overflow given these fixed inputs; don't claim identical runtime overflow instrumentation. Report Train native and clang separately, do not conflate profiles.

Time complete processes including generation, sorting, validation, printing and process startup. Run correctness before timing, pin processors, warm up, and rotate language order for repeats under no competing compilation load.
