#!/bin/sh
# Run every fuzz target for SECONDS each (default 300) with cargo-fuzz.
# Needs nightly Rust and `cargo install cargo-fuzz`; Linux or macOS.
# Corpora are seeded from the test programs. Crashes are saved under
# fuzz/artifacts/<target>/ and make the script fail.
set -eu
SECONDS_PER=${1:-300}
cd "$(dirname "$0")/../fuzz"
status=0
for target in lex parse check compile fmt lint; do
    mkdir -p "corpus/$target"
    cp ../tests/run-pass/*.train ../tests/compile-fail/*.train "corpus/$target/" 2>/dev/null || true
    echo "== $target (${SECONDS_PER}s)"
    if ! cargo +nightly fuzz run "$target" -- -max_total_time="$SECONDS_PER" -rss_limit_mb=4096 -max_len=8192 \
        2>"$target.log"; then
        status=1
        echo "$target: FAILED (see fuzz/$target.log and fuzz/artifacts/$target/)"
    fi
    grep -E "^#[0-9]+[[:space:]]+DONE" "$target.log" | tail -1 || tail -2 "$target.log"
done
exit $status
