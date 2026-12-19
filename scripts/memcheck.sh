#!/bin/sh
# Run every run-pass and run-fail program under Valgrind memcheck.
# Run-pass programs must exit 0 with their expected output and show no
# invalid accesses, uninitialised reads or leaks of any kind. Run-fail
# programs must panic (exit 101) without invalid accesses; a panic ends the
# process with _Exit by design, so memory live at that moment is not a leak.
# Usage: scripts/memcheck.sh [path/to/trainc]   (Linux, needs valgrind)
set -eu
TRAINC=${1:-target/release/trainc}
OUT=$(mktemp -d)
status=0
checked=0
run() {
    src=$1 expect=$2
    name=$(basename "$src" .train)
    dir=$(dirname "$src")
    "$TRAINC" "$src" -o "$OUT/$name" -g >"$OUT/$name.build" 2>&1 || { echo "$src: build FAILED"; cat "$OUT/$name.build"; status=1; return; }
    leaks=full
    [ "$expect" = 101 ] && leaks=no
    set +e
    (cd "$dir" && valgrind --tool=memcheck --leak-check=$leaks --errors-for-leak-kinds=all \
        --track-origins=yes --error-exitcode=99 -q "$OUT/$name") >"$OUT/$name.out" 2>"$OUT/$name.vg"
    code=$?
    set -e
    checked=$((checked + 1))
    if [ "$code" = 99 ] || grep -q "^==[0-9]*== [A-Z]" "$OUT/$name.vg"; then
        echo "$src: memcheck FAILED"
        cat "$OUT/$name.vg"
        status=1
    elif [ "$code" != "$expect" ]; then
        echo "$src: exit $code, expected $expect"
        status=1
    elif [ "$expect" = 0 ] && [ -f "${src%.train}.out" ] && ! cmp -s "$OUT/$name.out" "${src%.train}.out"; then
        echo "$src: output differs"
        status=1
    fi
}
for f in tests/run-pass/*.train tests/run-pass/*/main.train; do run "$f" 0; done
for f in tests/run-fail/*.train; do run "$f" 101; done
echo "memcheck: $checked programs checked"
rm -rf "$OUT"
exit $status
