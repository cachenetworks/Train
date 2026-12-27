#!/usr/bin/env bash
# macOS check of the Train-written toolchain (arm64 and x86-64). Needs clang
# (Apple clang from the Xcode command line tools), python3 and bash; no Rust.
# It also runs on Linux, where the macOS-only steps are left out, so that the
# script itself can be tried without a Mac.
#
#   scripts/trainself_macos_check.sh [WORKDIR]
#
# 1. scripts/install.sh --modify-path into WORKDIR/home: the seeds link with
#    clang, reach the fixed point and equal the checked-in seeds; the tools
#    are built, the launchers written and PATH extended in the profile of a
#    scratch home directory.
# 2. scripts/trainself_linux_check.sh with the installed compiler: every
#    run-pass/run-fail case of tests/parity-baseline.txt and
#    selfhost/rt/check.train.
# 3. A fresh project through the installed launchers: `train new`, `build`,
#    `depart`, `test` (also with a failing ticket and one stopped by the
#    time limit), `fmt --check`, `lint`, `fmt` on a badly formatted file,
#    `inspect`, `doc`, `repl`, `speedtest` and `clean`; `trainfmt`,
#    `trainlint` and `trainlsp` on their own.
# 4. macOS: the executables are Mach-O for this machine, `--backend native`
#    is refused with a diagnostic by `trainself` and `train`, `--target`
#    accepts this host only, a debug build has a dSYM line table and lldb
#    stops at a source line, and fs_macos.ll does not follow a symlink
#    (scripts/cross/nofollow_check.ll).
# Prints a pass/fail summary; exit status is 1 when anything failed.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="${1:-$(mktemp -d)}"
mkdir -p "$WORK"
WORK="$(cd "$WORK" && pwd)"
PASS=0
FAIL=0
ok() { PASS=$((PASS + 1)); }
# bad MESSAGE [FILE...]: count a failure and show the files' last lines.
bad() {
    FAIL=$((FAIL + 1)); echo "FAIL: $1"; shift
    for f in "$@"; do
        [ -s "$f" ] && { echo "--- $f (last lines)"; tail -n 40 "$f"; echo "---"; }
    done
}
OS="$(uname -s)"
ARCH="$(uname -m)"
# The summary line: "macos toolchain check" on macOS.
case "$OS" in Darwin) LABEL="macos toolchain check" ;; *) LABEL="toolchain check (not macOS: $OS)" ;; esac
CLANG="${TRAIN_CLANG:-clang}"
unset TRAIN_RAILWAY TRAIN_RT TRAIN_CORE TRAIN_BACKEND

echo "system: $OS $ARCH $(uname -r)"
[ "$OS" = Darwin ] && echo "macOS: $(sw_vers -productVersion 2>/dev/null) ($(sw_vers -buildVersion 2>/dev/null))"
echo "clang: $("$CLANG" --version | head -1)"
echo "python3: $(python3 --version 2>&1)"

# 1. Install.
export TRAIN_HOME="$WORK/home"
rm -rf "$TRAIN_HOME"
mkdir -p "$WORK/tmp"
# --modify-path writes the login shell's profile: of a scratch home, for zsh.
rm -rf "$WORK/userhome" && mkdir -p "$WORK/userhome"
if HOME="$WORK/userhome" SHELL=/bin/zsh TRAIN_BOOTSTRAP_TMP="$WORK/tmp" sh "$ROOT/scripts/install.sh" --modify-path >"$WORK/install.log" 2>&1; then
    cat "$WORK/install.log"
    if grep -q 'fixed point:' "$WORK/install.log" && grep -q 'seeds are current' "$WORK/install.log"; then ok; else bad "install.sh did not report the fixed point with current seeds"; fi
else
    bad "scripts/install.sh" "$WORK/install.log"
    # What clang made of the seeds, if the bootstrap got that far.
    ls -l "$WORK/tmp"/* 2>/dev/null | tail -n 20
    echo "$LABEL: $PASS passed, $FAIL failed"
    exit 1
fi
TC="$TRAIN_HOME/toolchains/selfhost"
missing=""
for f in bin/train bin/trainself bin/trainfmt bin/trainlint bin/trainlsp bin/rt/rt.ll bin/rt/platform_macos.ll bin/rt/fs_macos.ll lib/train/railway/railway.toml lib/train/core/core.toml; do
    [ -f "$TC/$f" ] || missing="$missing $f"
done
for l in train trainself trainfmt trainlint trainlsp signal; do
    [ -x "$TRAIN_HOME/bin/$l" ] || missing="$missing launcher:$l"
done
[ -z "$missing" ] && ok || bad "install layout: missing$missing"
profile=.profile
[ "$OS" = Darwin ] && profile=.zprofile
if grep -qxF "export PATH=\"$TRAIN_HOME/bin:\$PATH\"" "$WORK/userhome/$profile" 2>/dev/null; then ok; else bad "--modify-path did not add the launchers to ~/$profile"; ls -la "$WORK/userhome"; fi
export PATH="$TRAIN_HOME/bin:$PATH"

# 2. The compiler's cases.
if TRAIN_CHECK_INST="$TC/bin" TRAIN_CHECK_VERBOSE=1 bash "$ROOT/scripts/trainself_linux_check.sh" "$WORK/cases" >"$WORK/cases.log" 2>&1; then
    ok
else
    bad "trainself_linux_check.sh (see below)"
fi
cat "$WORK/cases.log"

# 3. A fresh project.
cd "$WORK"
rm -rf demo
if train new demo >"$WORK/new.log" 2>&1 && grep -q 'Laid new track: `demo`' "$WORK/new.log" && [ -f demo/src/main.train ]; then ok; else bad "train new" "$WORK/new.log"; fi
cd "$WORK/demo" || { echo "$LABEL: $PASS passed, $((FAIL + 1)) failed"; exit 1; }
if train build >"$WORK/build.out" 2>"$WORK/build.err" && [ -x build/debug/demo ]; then
    ok
    if [ "$(build/debug/demo 2>"$WORK/run.err")" = "$(printf 'Hello from Train!\nThe answer is 42')" ]; then ok; else bad "the built program's output" "$WORK/run.err"; fi
else
    bad "train build" "$WORK/build.out" "$WORK/build.err"
fi
if train depart >"$WORK/depart.out" 2>"$WORK/depart.err" && printf 'Hello from Train!\nThe answer is 42\n' | cmp -s - "$WORK/depart.out"; then ok; else bad "train depart" "$WORK/depart.out" "$WORK/depart.err"; fi
if train depart --release >"$WORK/depart.out" 2>"$WORK/depart.err" && printf 'Hello from Train!\nThe answer is 42\n' | cmp -s - "$WORK/depart.out"; then ok; else bad "train depart --release" "$WORK/depart.out" "$WORK/depart.err"; fi
if train test >"$WORK/test.out" 2>"$WORK/test.err" && grep -q 'ticket tests/basics.ticket ... punched' "$WORK/test.err" && grep -q 'result: 1 passed, 0 failed' "$WORK/test.err"; then ok; else bad "train test" "$WORK/test.out" "$WORK/test.err"; fi
if train fmt --check >"$WORK/fmt.out" 2>"$WORK/fmt.err" && grep -q '2 file(s) checked, 0 need formatting.' "$WORK/fmt.err"; then ok; else bad "train fmt --check" "$WORK/fmt.out" "$WORK/fmt.err"; fi
if train lint >"$WORK/lint.out" 2>"$WORK/lint.err" && grep -q 'Inspector found nothing to report.' "$WORK/lint.err"; then ok; else bad "train lint" "$WORK/lint.out" "$WORK/lint.err"; fi
# A ticket that fails and one that never ends are reported; the time limit
# is kept by fs_macos.ll's `tr_fs_spawn` on macOS (there is no `timeout`).
printf 'depart {\n    assert(1 + 1 == 3);\n}\n' >tests/wrong.ticket
printf 'depart {\n    let mut n: i64 = 0;\n    loop {\n        n = n %% 7 + 1;\n    }\n}\n' >tests/endless.ticket
if train test --timeout 2 >"$WORK/test.out" 2>"$WORK/test.err"; then
    bad "train test passed a failing and an endless ticket" "$WORK/test.err"
elif grep -q 'ticket tests/endless.ticket ... REJECTED: timed out after 2s' "$WORK/test.err" \
    && grep -q 'ticket tests/wrong.ticket ... REJECTED: exited with 101' "$WORK/test.err" \
    && grep -q 'ticket tests/basics.ticket ... punched' "$WORK/test.err" \
    && grep -q 'result: 1 passed, 2 failed' "$WORK/test.err"; then ok; else bad "train test with a failing and an endless ticket" "$WORK/test.out" "$WORK/test.err"; fi
rm -f tests/wrong.ticket tests/endless.ticket
# `train fmt` rewrites a badly formatted file and `--check` then passes again.
cp src/main.train "$WORK/main.formatted"
sed 's/^    //' "$WORK/main.formatted" >src/main.train
if train fmt --check >"$WORK/fmt.out" 2>"$WORK/fmt.err"; then bad "train fmt --check accepted an unformatted file" "$WORK/fmt.err"; else ok; fi
if train fmt >"$WORK/fmt.out" 2>"$WORK/fmt.err" && cmp -s src/main.train "$WORK/main.formatted"; then ok; else bad "train fmt" "$WORK/fmt.out" "$WORK/fmt.err"; fi
# A shared library that a C program loads at run time (tests/c-library).
mkdir -p "$WORK/library"
ext=so
[ "$OS" = Darwin ] && ext=dylib
if trainself "$ROOT/tests/c-library/mathy.train" --shared -o "$WORK/library/libmathy.$ext" --header "$WORK/library/mathy.h" >"$WORK/library.log" 2>&1 \
    && cmp -s "$WORK/library/mathy.h" "$ROOT/tests/c-library/mathy.h" \
    && "$CLANG" "$ROOT/tests/c-library/host.c" -lpthread -o "$WORK/library/host" >>"$WORK/library.log" 2>&1 \
    && TRAIN_STATS=1 "$WORK/library/host" "$WORK/library/libmathy.$ext" >"$WORK/library.out" 2>"$WORK/library.err" \
    && [ "$(cat "$WORK/library.out" "$WORK/library.err")" = "$(printf 'hello 0\nhello 1\ndone')" ]; then
    ok
else
    bad "a shared library called from C" "$WORK/library.log" "$WORK/library.out" "$WORK/library.err"
fi
# Structs by value to and from C (tests/c-by-value).
mkdir -p "$WORK/by-value"
if "$CLANG" -c "$ROOT/tests/c-by-value/shapes.c" -o "$WORK/by-value/shapes.o" >"$WORK/by-value.log" 2>&1 \
    && trainself "$ROOT/tests/c-by-value/main.train" -o "$WORK/by-value/shapes" --link "$WORK/by-value/shapes.o" >>"$WORK/by-value.log" 2>&1 \
    && "$WORK/by-value/shapes" >"$WORK/by-value.out" 2>"$WORK/by-value.err" \
    && cmp -s "$WORK/by-value.out" "$ROOT/tests/c-by-value/main.out"; then
    ok
else
    bad "structs by value" "$WORK/by-value.log" "$WORK/by-value.out" "$WORK/by-value.err"
fi
# A failing ticket and a program that panics are reported as such.
printf 'depart {\n    let v: Vec<i64> = Vec.new();\n    say("{v[3]}");\n}\n' >"$WORK/panic.train"
if trainself "$WORK/panic.train" -o "$WORK/panic" >"$WORK/panic.log" 2>&1; then
    "$WORK/panic" >"$WORK/panic.out" 2>"$WORK/panic.err"; code=$?
    if [ "$code" = 101 ] && grep -q '^train: panic: ' "$WORK/panic.err"; then ok; else bad "a panicking program (exit $code)" "$WORK/panic.err"; fi
else
    bad "trainself on a small program" "$WORK/panic.log"
fi
# A task recurses 30000 calls deep, which needs more stack than the 512 KB
# macOS gives a thread by default (platform_macos.ll asks for 8 MB).
cat >"$WORK/deep.train" <<'EOF'
fn depth(n: i64, x: i64) -> i64 {
    if n == 0 { return x; }
    let a = depth(n - 1, x + 1);
    if a < 0 { return depth(n - 1, a); }
    a
}
async fn deep(n: i64) -> i64 { depth(n, 0) }
depart {
    let t = spawn deep(30000);
    say("{await t}");
}
EOF
if trainself "$WORK/deep.train" -o "$WORK/deep" >"$WORK/tool.log" 2>&1 && [ "$("$WORK/deep" 2>>"$WORK/tool.log")" = 30000 ]; then ok; else bad "deep recursion in a task" "$WORK/tool.log"; fi
# The other commands that need no network: inspect, doc, repl (a private
# work directory under $TMPDIR, a program built and run per input), speedtest.
if train inspect >"$WORK/tool.log" 2>&1; then ok; else bad "train inspect" "$WORK/tool.log"; fi
if train doc >"$WORK/tool.log" 2>&1 && [ -f build/doc/index.html ] && [ -f build/doc/main.html ]; then ok; else bad "train doc" "$WORK/tool.log"; fi
if [ "$(printf 'let x: i64 = 40;\nsay("{x + 2}");\n' | train repl 2>"$WORK/tool.log")" = 42 ]; then ok; else bad "train repl" "$WORK/tool.log"; fi
if train speedtest >"$WORK/tool.log" 2>&1 && grep -q 'run x10' "$WORK/tool.log"; then ok; else bad "train speedtest" "$WORK/tool.log"; fi
# The stand-alone tools.
if trainfmt --check src/main.train >"$WORK/tool.log" 2>&1; then ok; else bad "trainfmt --check" "$WORK/tool.log"; fi
if trainlint src/main.train >"$WORK/tool.log" 2>&1; then ok; else bad "trainlint" "$WORK/tool.log"; fi
# trainlsp answers `initialize` and exits on `exit` (also as `signal`).
lsp() {
    python3 - "$1" <<'EOF'
import subprocess, sys
def frame(body):
    return ("Content-Length: %d\r\n\r\n%s" % (len(body), body)).encode()
data = frame('{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"capabilities":{}}}')
data += frame('{"jsonrpc":"2.0","id":2,"method":"shutdown"}')
data += frame('{"jsonrpc":"2.0","method":"exit"}')
done = subprocess.run([sys.argv[1]], input=data, capture_output=True, timeout=120)
out = done.stdout.decode("utf-8", "replace")
if done.returncode != 0 or '"capabilities"' not in out or '"id":1' not in out:
    sys.stdout.write("exit %d\n%s\n%s\n" % (done.returncode, out[:2000], done.stderr.decode("utf-8", "replace")[:2000]))
    sys.exit(1)
EOF
}
if lsp trainlsp >"$WORK/tool.log" 2>&1; then ok; else bad "trainlsp initialize/shutdown/exit" "$WORK/tool.log"; fi
if lsp signal >"$WORK/tool.log" 2>&1; then ok; else bad "signal (the trainlsp launcher)" "$WORK/tool.log"; fi

# 4. macOS only.
if [ "$OS" = Darwin ]; then
    case "$ARCH" in arm64) want="arm64"; host="macos-arm64"; other="macos-x86_64" ;; *) want="x86_64"; host="macos-x86_64"; other="macos-arm64" ;; esac
    kinds=""
    for exe in "$TC/bin/trainself" "$TC/bin/train" "$TC/bin/trainfmt" "$TC/bin/trainlint" "$TC/bin/trainlsp" build/debug/demo; do
        kind="$(file -b "$exe")"
        case "$kind" in "Mach-O 64-bit executable $want"*) ;; *) kinds="$kinds [$exe: $kind]" ;; esac
    done
    [ -z "$kinds" ] && ok || bad "not Mach-O $want executables:$kinds"
    # The native back end writes Linux ELF only: refused, with the way out.
    if trainself src/main.train --backend native -o "$WORK/native-out" >"$WORK/tool.log" 2>&1; then
        bad "trainself --backend native was accepted" "$WORK/tool.log"
    elif grep -q 'produces Linux x86-64 executables only and this is another platform; use `--backend clang`' "$WORK/tool.log" && [ ! -e "$WORK/native-out" ]; then ok; else bad "trainself --backend native: wrong diagnostic" "$WORK/tool.log"; fi
    if train build --backend native >"$WORK/tool.log" 2>&1; then
        bad "train build --backend native was accepted" "$WORK/tool.log"
    elif grep -q 'produces Linux x86-64 executables only and this is another platform; use `--backend clang`' "$WORK/tool.log"; then ok; else bad "train build --backend native: wrong diagnostic" "$WORK/tool.log"; fi
    # Without clang the tool must not fall back to the native back end.
    if PATH="$TRAIN_HOME/bin:/usr/bin:/bin" TRAIN_CLANG="$WORK/no-such-clang" train build >"$WORK/tool.log" 2>&1; then
        bad "train build succeeded without a usable clang" "$WORK/tool.log"
    elif grep -q 'native back end' "$WORK/tool.log"; then bad "train build fell back to the native back end" "$WORK/tool.log"; else ok; fi
    if train build --target "$host" >"$WORK/tool.log" 2>&1; then ok; else bad "train build --target $host" "$WORK/tool.log"; fi
    for t in "$other" linux-x86_64; do
        if train build --target "$t" >"$WORK/tool.log" 2>&1; then
            bad "train build --target $t was accepted" "$WORK/tool.log"
        elif grep -q "the only available target is \`$host\`" "$WORK/tool.log"; then ok; else bad "train build --target $t: wrong diagnostic" "$WORK/tool.log"; fi
    done
    # Debug information: `train build` (a debug build) leaves a dSYM bundle
    # whose line table names the source file, and lldb stops at a line of it.
    train build >"$WORK/tool.log" 2>&1
    if [ -d build/debug/demo.dSYM ] && dwarfdump --debug-line build/debug/demo.dSYM 2>"$WORK/tool.log" | grep -q 'main\.train'; then ok; else bad "no dSYM line table naming main.train" "$WORK/tool.log"; ls -la build/debug; fi
    python3 - >"$WORK/lldb.log" 2>&1 <<'EOF'
import subprocess, sys
try:
    done = subprocess.run(["lldb", "--batch", "-o", "breakpoint set --file main.train --line 7", "-o", "run", "-o", "frame info", "build/debug/demo"],
                          capture_output=True, text=True, timeout=180, stdin=subprocess.DEVNULL)
    print(done.stdout + done.stderr)
except Exception as error:
    print("lldb did not finish: %s" % error)
EOF
    if grep -q 'stop reason = breakpoint' "$WORK/lldb.log" && grep -q 'main\.train:7' "$WORK/lldb.log"; then ok; else bad "lldb does not stop at main.train:7" "$WORK/lldb.log"; fi
    # fs_macos.ll must not follow a symlink when it opens a private file.
    rm -rf "$WORK/nofollow" && mkdir "$WORK/nofollow" && echo keep >"$WORK/nofollow/target" && ln -s target "$WORK/nofollow/link"
    if "$CLANG" -Wno-override-module "$ROOT/scripts/cross/nofollow_check.ll" "$ROOT/selfhost/rt/fs_macos.ll" -o "$WORK/nofollow/check" >"$WORK/tool.log" 2>&1 \
        && (cd "$WORK/nofollow" && ./check) && [ "$(cat "$WORK/nofollow/target")" = keep ]; then ok; else bad "fs_macos.ll followed a symlink (O_NOFOLLOW)" "$WORK/tool.log"; fi
fi

# `train clean` removes the build directory (directory listing and removal).
if train clean >"$WORK/tool.log" 2>&1 && [ ! -e build ] && [ -f src/main.train ]; then ok; else bad "train clean" "$WORK/tool.log"; fi

echo "$LABEL: $PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
