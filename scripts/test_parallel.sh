#!/bin/sh
# Every test `cargo test --workspace` runs, with the independent test
# binaries side by side instead of one after another. The same tests, the
# same options; only the order changes. The work of a binary may itself be
# several compiler builds, so few run at once.
#
#   scripts/test_parallel.sh [JOBS]      (default 3)
#
# Exits 1 if any binary fails and prints the output of those that did.
set -u
cd "$(dirname "$0")/.." || exit 2
jobs=${1:-3}
log=$PWD/target/test-parallel
rm -rf "$log" && mkdir -p "$log" || exit 2
ulimit -s unlimited 2>/dev/null

cargo test --workspace --no-run --message-format=json 2>"$log/build.txt" |
    python3 -c '
import json, os, sys
for line in sys.stdin:
    try: m = json.loads(line)
    except ValueError: continue
    if m.get("reason") == "compiler-artifact" and m.get("executable") and m["profile"]["test"]:
        print(m["executable"], os.path.dirname(m["manifest_path"]))
' >"$log/list.txt"
[ -s "$log/list.txt" ] || { cat "$log/build.txt"; exit 1; }

# A test binary runs in its package directory, as under cargo.
export log
xargs -P "$jobs" -L 1 sh -c '
    name=$(basename "$0")
    if (cd "$1" && exec "$0") >"$log/$name.log" 2>&1; then echo "ok   $name"; else echo "FAIL $name"; fi
' <"$log/list.txt" >"$log/results.txt" 2>&1

cargo test --workspace --doc >"$log/doc.log" 2>&1 && echo "ok   doc tests" >>"$log/results.txt" || echo "FAIL doc tests" >>"$log/results.txt"

want=$(($(wc -l <"$log/list.txt") + 1))
got=$(grep -c "^ok" "$log/results.txt")
for f in $(sed -n "s/^FAIL //p" "$log/results.txt"); do echo "== $f"; tail -60 "$log/$f.log" 2>/dev/null; done
cat "$log"/*.log | awk '/^test result/ { p += $4; f += $6; i += $8 } END { printf "%d passed, %d failed, %d ignored\n", p, f, i }'
echo "$got of $want test binaries passed"
[ "$got" -eq "$want" ]
