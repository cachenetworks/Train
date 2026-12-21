#!/usr/bin/env bash
# Unix check of the no-C LLVM path (D-075), for Linux and macOS (the name is
# from when Linux was the only Unix it ran on). Needs only clang, python3 and
# bash.
#
#   scripts/trainself_linux_check.sh [WORKDIR]
#
# With TRAIN_CHECK_INST=DIR step 1 is skipped and DIR/trainself, which is to be
# an installed compiler, is used. With TRAIN_CHECK_VERBOSE=1 a failing case
# prints the compiler's and the program's output.
#
# 1. scripts/trainself_bootstrap.py --install: seeds link with clang alone,
#    reach the fixed point and equal the checked-in seeds.
# 2. The installed trainself builds the run-pass and run-fail cases listed in
#    tests/parity-baseline.txt; stdout and exit status (run-pass) or the panic
#    message and status 101 (run-fail) must match the files' expectations.
# 3. selfhost/rt/check.train against check.out / check.err, and TRAIN_STATS
#    leak statistics (the "high" water marks differ from trainc's build, so
#    that field is not compared; live counts must be 0).
# Prints a pass/fail summary; exit status is 1 when anything failed.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="${1:-$(mktemp -d)}"
mkdir -p "$WORK"
PASS=0
FAIL=0
ok() { PASS=$((PASS + 1)); }
bad() {
    FAIL=$((FAIL + 1)); echo "FAIL: $*"
    if [ "${TRAIN_CHECK_VERBOSE:-}" = 1 ]; then
        for f in build.log out.txt err.txt; do
            [ -s "$WORK/$f" ] && { echo "--- $f (last lines)"; tail -n 15 "$WORK/$f"; }
        done
        echo "---"
    fi
}
ulimit -s unlimited 2>/dev/null

echo "clang: $(${TRAIN_CLANG:-clang} --version | head -1)"
if [ -n "${TRAIN_CHECK_INST:-}" ]; then
    TS="$TRAIN_CHECK_INST/trainself"
    [ -x "$TS" ] || { echo "FAIL: no trainself in $TRAIN_CHECK_INST"; exit 1; }
else
    python3 "$ROOT/scripts/trainself_bootstrap.py" --install "$WORK/inst" || { echo "FAIL: bootstrap"; exit 1; }
    ok
    TS="$WORK/inst/trainself"
fi
export TRAIN_CLANG="${TRAIN_CLANG:-clang}"
unset TRAIN_RAILWAY TRAIN_RT

while read -r id; do
    case "$id" in run-pass/*|run-fail/*) ;; *) continue ;; esac
    name="${id#*/}"
    if [ -d "$ROOT/tests/$id" ]; then src="$ROOT/tests/$id/main.train"; base="$ROOT/tests/$id/main"; else src="$ROOT/tests/$id.train"; base="$ROOT/tests/$id"; fi
    exe="$WORK/case_$name"
    : >"$WORK/out.txt"; : >"$WORK/err.txt"
    if ! "$TS" "$src" -o "$exe" >"$WORK/build.log" 2>&1; then bad "$id: trainself could not build it"; continue; fi
    "$exe" >"$WORK/out.txt" 2>"$WORK/err.txt"; code=$?
    case "$id" in
    run-pass/*)
        if [ "$code" = 0 ] && diff -q <(tr -d '\r' <"$base.out") "$WORK/out.txt" >/dev/null; then ok; else bad "$id: output or exit differs (exit $code)"; fi ;;
    *)
        want="$(head -1 "$src" | sed -n 's|^// panic:[[:space:]]*||p' | tr -d '\r')"
        if [ "$code" = 101 ] && head -1 "$WORK/err.txt" | grep -qF "train: panic: $want"; then ok; else bad "$id: panic behaviour differs (exit $code)"; fi ;;
    esac
done <"$ROOT/tests/parity-baseline.txt"

# Runtime check program.
"$TS" "$ROOT/selfhost/rt/check.train" -o "$WORK/rt_check" >"$WORK/build.log" 2>&1 || bad "check.train does not build"
"$WORK/rt_check" >"$WORK/out.txt" 2>"$WORK/err.txt"; code=$?
[ "$code" = 101 ] && ok || bad "check.train exit $code"
diff -q <(tr -d '\r' <"$ROOT/selfhost/rt/check.out") "$WORK/out.txt" >/dev/null && ok || bad "check.train stdout differs"
strip() { sed 's/ high strings=[0-9]* vecs=[0-9]*//' "$1" | tr -d '\r'; }
diff -q <(strip "$ROOT/selfhost/rt/check.err") <(strip "$WORK/err.txt") >/dev/null && ok || bad "check.train stderr differs"
TRAIN_STATS=1 "$WORK/rt_check" 2>&1 >/dev/null | grep -q 'live strings=0 vecs=0 boxes=0' && ok || bad "TRAIN_STATS reports leaks"

case "$(uname -s)" in Linux) os=linux ;; Darwin) os=macos ;; *) os="$(uname -s)" ;; esac
echo "$os check: $PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
