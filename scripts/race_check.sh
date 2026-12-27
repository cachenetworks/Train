#!/bin/sh
# Run Train's concurrency programs under Valgrind's race detectors.
#
# ThreadSanitizer cannot instrument Cranelift output, but Helgrind and DRD
# instrument the whole binary at run time, generated code included.
# Usage: scripts/race_check.sh [path/to/trainc]   (Linux, needs valgrind)
set -eu
TRAINC=${1:-target/release/trainc}
OUT=$(mktemp -d)
status=0
SUPP="$(dirname "$0")/valgrind-glibc.supp"
# glibc gives the stack and thread-local storage of a finished thread to the next,
# which the detectors take for a race. As in trainself_suite.py.
export GLIBC_TUNABLES=glibc.pthread.stack_cache_size=0

# Positive control: both tools must flag a deliberately racy program.
cat >"$OUT/race.c" <<'EOF'
#include <pthread.h>
long n;
void *f(void *a) { for (int i = 0; i < 1000; i++) n++; return a; }
int main(void) { pthread_t t; pthread_create(&t, 0, f, 0); f(0); pthread_join(t, 0); return 0; }
EOF
cc -g -pthread "$OUT/race.c" -o "$OUT/race"
for tool in helgrind drd; do
    if valgrind --tool=$tool --suppressions="$SUPP" --error-exitcode=9 -q "$OUT/race" >/dev/null 2>&1; then
        echo "control: $tool missed a known race"
        exit 1
    fi
    echo "control: $tool detects races"
done

for t in tasks tasks_wide futures; do
    "$TRAINC" "tests/run-pass/$t.train" -o "$OUT/$t" -g
    for tool in helgrind drd; do
        if valgrind --tool=$tool --suppressions="$SUPP" --error-exitcode=9 -q "$OUT/$t" >"$OUT/$t.out" 2>"$OUT/$t.$tool.log" \
            && cmp -s "$OUT/$t.out" "tests/run-pass/$t.out"; then
            echo "$t: $tool clean"
        else
            echo "$t: $tool FAILED"
            cat "$OUT/$t.$tool.log"
            status=1
        fi
    done
done
rm -rf "$OUT"
exit $status
