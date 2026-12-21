#!/usr/bin/env bash
# Cross check of the no-C LLVM path (trainself) on another target, from an
# x86-64 Linux host. Skips (exit 0, "skipped: ...") when a tool is missing.
#
#   scripts/trainself_cross_check.sh aarch64-linux [WORKDIR]   # qemu-user
#   scripts/trainself_cross_check.sh windows-gnu   [WORKDIR]   # Wine
#   scripts/trainself_cross_check.sh macos         [WORKDIR]   # objects only
#
# aarch64-linux: needs clang, ld.lld, qemu-aarch64 and an aarch64 glibc
#   sysroot ($TRAIN_A64_SYSROOT, default /usr/aarch64-linux-gnu).
# windows-gnu: needs wine. The target is x86_64-w64-mingw32 (UCRT), not MSVC.
#   With a Windows clang that runs under Wine (an unpacked llvm-mingw:
#   $TRAIN_WINDOWS_CLANG_DIR is its bin directory, or clang.exe is already in
#   a WINEPATH directory) everything is done by Windows programs, as on
#   Windows; see "With a Windows clang" below. Otherwise it needs clang,
#   ld.lld, the mingw-w64 CRT and headers (/usr/x86_64-w64-mingw32),
#   x86_64-w64-mingw32-gcc and llvm-pdbutil, and follows the steps below.
# macos: needs clang only. Compiles the merged compiler IR with the macOS
#   platform files (platform_macos.ll, fs_macos.ll) to Mach-O objects for
#   arm64 and x86_64; nothing is linked or run here. macOS itself is checked
#   on real machines by scripts/trainself_macos_check.sh.
#
# Steps for the two runnable targets:
# 1. Link the IR seeds with the runtime IR files for the target (host clang).
# 2. Under the emulator, the target trainself compiles selfhost/src and
#    rt.carriage; the IR must equal the seeds (the fixed point).
# 3. The target trainself builds every run-pass/run-fail case listed in
#    tests/parity-baseline.txt and selfhost/rt/check.train; each result runs
#    under the emulator and must match the expected output (as in
#    trainself_linux_check.sh).
# 4. The target trainself builds the Train-written `train` tool, which must
#    create a project (`train new`) and, on aarch64-linux, build it
#    (`train build`); the program must run under the emulator.
# 5. windows-gnu: `trainself -g` must emit CodeView (structural check).
# 6. aarch64-linux: fs_unix.ll honours O_NOFOLLOW (scripts/cross/nofollow_check.ll).
#
# With a Windows clang (windows-gnu only):
# a. scripts/trainself_bootstrap.py --wine --install: clang.exe links the
#    seeds, trainself.exe reaches the fixed point and equals the seeds, and
#    builds train.exe, trainfmt.exe, trainlint.exe and trainlsp.exe.
# b. scripts/trainself_tool_check.py --wine --cases: the run-pass/run-fail
#    cases and check.train as in step 3, and the end-to-end checks of the
#    tools (`train new`, `depart`, `test`, `fmt`, `lint`, ..., `trainfmt`,
#    `trainlint`, `trainlsp`), each with its expected output.
# c. Step 5, with the PDB written by the Windows lld.
#
# How trainself reaches clang: it runs $TRAIN_CLANG (or --clang). On
# aarch64-linux that is a two-line wrapper adding --target and --sysroot.
# Under Wine there is no Windows clang, so $TRAIN_CLANG is
# scripts/cross/clang_record.c built with mingw: it records the command line
# trainself ran, and this script replays it with the host clang.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${1:-}"
WORK="${2:-$(mktemp -d)}"
mkdir -p "$WORK"
WORK="$(cd "$WORK" && pwd)"
PASS=0
FAIL=0
ok() { PASS=$((PASS + 1)); }
bad() { FAIL=$((FAIL + 1)); echo "FAIL: $*"; }
skip() { echo "skipped: $*"; exit 0; }
need() { command -v "$1" >/dev/null 2>&1 || skip "$1 not found"; }
ulimit -s unlimited 2>/dev/null
CLANG="${TRAIN_HOST_CLANG:-clang}"
[ "$TARGET" = windows-gnu ] || need "$CLANG"

case "$TARGET" in
aarch64-linux)
    need ld.lld; need qemu-aarch64
    SYSROOT="${TRAIN_A64_SYSROOT:-/usr/aarch64-linux-gnu}"
    [ -e "$SYSROOT/lib/libc.so.6" ] || skip "no aarch64 glibc sysroot at $SYSROOT"
    TFLAGS=(--target=aarch64-linux-gnu "--sysroot=$SYSROOT" -fuse-ld=lld)
    LFLAGS=()
    PLAT=unix; EXE=""
    run() { qemu-aarch64 -L "$SYSROOT" "$@"; }
    ;;
windows-gnu)
    need wine
    TFLAGS=(--target=x86_64-w64-mingw32 -fuse-ld=lld)
    LFLAGS=(-Wl,--stack,268435456)
    PLAT=windows; EXE=".exe"
    export WINEPREFIX="${WINEPREFIX:-$WORK/wineprefix}" WINEDEBUG=-all WINEDLLOVERRIDES="mscoree,mshtml=;winex11.drv,winewayland.drv=" DISPLAY= WAYLAND_DISPLAY=
    if [ ! -d "$WINEPREFIX" ]; then wineboot -i >/dev/null 2>&1 || skip "wineboot failed"; fi
    # Wine's own start-up (wineserver, the desktop process) can print graphics
    # driver warnings on stderr; a persistent server started once here keeps
    # them out of the programs' stderr.
    wineserver -p
    trap 'wineserver -k 2>/dev/null' EXIT
    wine cmd /c exit >/dev/null 2>&1
    run() { wine "$@"; }
    if [ -n "${TRAIN_WINDOWS_CLANG_DIR:-}" ]; then
        [ -f "$TRAIN_WINDOWS_CLANG_DIR/clang.exe" ] || { echo "FAIL: no clang.exe in $TRAIN_WINDOWS_CLANG_DIR"; exit 1; }
        export WINEPATH="$(winepath -w "$TRAIN_WINDOWS_CLANG_DIR")${WINEPATH:+;$WINEPATH}"
    fi
    if wine clang.exe --version >/dev/null 2>&1; then
        echo "clang (Windows, under Wine): $(wine clang.exe --version 2>/dev/null | head -1 | tr -d '\r')"
        unset TRAIN_CLANG TRAIN_RAILWAY TRAIN_RT TRAIN_CORE
        # a. Seeds, fixed point and the tools.
        if python3 -B "$ROOT/scripts/trainself_bootstrap.py" --wine --install "$WORK/inst"; then ok; else echo "FAIL: bootstrap under Wine"; exit 1; fi
        # b. Cases and tools; its own counts are added to these.
        python3 -B "$ROOT/scripts/trainself_tool_check.py" "$WORK/inst" --wine --cases --work "$WORK/check" | tee "$WORK/check.log"
        counts="$(sed -n 's/^tool check .*: \([0-9]*\) passed, \([0-9]*\) failed$/\1 \2/p' "$WORK/check.log")"
        if [ -z "$counts" ]; then bad "the tool check did not finish"; else PASS=$((PASS + ${counts% *})); FAIL=$((FAIL + ${counts#* })); fi
        # c. CodeView (D-086), structurally: lld writes a PDB naming the source.
        cd "$WORK"
        printf 'depart {\n    say("debug");\n}\n' >dbg.train
        if run inst/trainself.exe dbg.train -g -o dbg.exe --keep-ir --link -Wl,--pdb=dbg.pdb >build.log 2>&1 && grep -q '!"CodeView", i32 1' dbg.exe.ll \
            && [ "$(run ./dbg.exe | tr -d '\r')" = debug ]; then
            if ! command -v llvm-pdbutil >/dev/null 2>&1; then [ -s dbg.pdb ] && ok || bad "no PDB"
            elif llvm-pdbutil dump -l dbg.pdb 2>/dev/null | grep -q 'dbg.train'; then ok; else bad "the PDB does not name dbg.train"; fi
        else bad "CodeView debug information"; fi
        echo "$TARGET check (Windows clang under Wine): $PASS passed, $FAIL failed"
        [ "$FAIL" = 0 ]; exit
    fi
    echo "no Windows clang under Wine (set TRAIN_WINDOWS_CLANG_DIR): replaying trainself's clang command lines with the host clang"
    need "$CLANG"; need ld.lld; need x86_64-w64-mingw32-gcc; need llvm-pdbutil
    ;;
macos)
    PLAT=macos
    ;;
*)
    echo "usage: $0 aarch64-linux|windows-gnu|macos [WORKDIR]"; exit 2 ;;
esac

echo "clang: $("$CLANG" --version | head -1)"
MERGED="$WORK/trainself.merged.ll"
python3 -B - "$ROOT" "$PLAT" "$MERGED" <<'EOF' || { echo "FAIL: merge"; exit 1; }
import sys
root, plat, out = sys.argv[1:]
sys.path.insert(0, root + "/scripts")
import trainself_bootstrap as b
rt = root + "/selfhost/rt/"
parts = [root + "/selfhost/seed/trainself.ll", root + "/selfhost/seed/rt.ll"]
parts += [rt + n for n in ("arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", "fs_%s.ll" % plat, "platform_%s.ll" % plat)]
merged = b.merge_ir(parts)
if merged is None:
    sys.exit("merge refused")
open(out, "wb").write(merged)
EOF

if [ "$TARGET" = macos ]; then
    for arch in arm64 x86_64; do
        if "$CLANG" --target=$arch-apple-macos11 -O1 -Wno-override-module -c "$MERGED" -o "$WORK/trainself-$arch.o" 2>"$WORK/macos-$arch.log"; then
            ok; echo "compiled: $(file -b "$WORK/trainself-$arch.o" 2>/dev/null || echo "$WORK/trainself-$arch.o")"
        else
            bad "macos $arch object"; tail -5 "$WORK/macos-$arch.log"
        fi
    done
    echo "macos check (objects only, nothing linked or run): $PASS passed, $FAIL failed"
    [ "$FAIL" = 0 ]; exit
fi

# 1. The compiler from the seeds.
INST="$WORK/inst"
mkdir -p "$INST/rt"
TS="$INST/trainself$EXE"
"$CLANG" "${TFLAGS[@]}" -O1 -Wno-override-module "$MERGED" "${LFLAGS[@]}" -o "$TS" || { echo "FAIL: link"; exit 1; }
cp "$ROOT/selfhost/seed/rt.ll" "$INST/rt/rt.ll"
for f in arith mem exit io cli fs fs_unix fs_windows fs_macos platform_unix platform_windows platform_macos; do cp "$ROOT/selfhost/rt/$f.ll" "$INST/rt/"; done
rm -rf "$INST/core" "$INST/railway"
cp -r "$ROOT/core" "$ROOT/railway" "$INST/"
ok

# Paths given to a Windows program are relative to $WORK: Wine maps them as is.
cd "$WORK"
R="$(python3 -c 'import os,sys; print(os.path.relpath(sys.argv[1]))' "$ROOT")"

# 2. Fixed point.
run "$TS" "$R/selfhost/src/trainself.train" --emit-ir -o gen1.ll --core "$R/core" >build.log 2>&1 || bad "self-compile failed"
run "$TS" --lib "$R/selfhost/rt/rt.carriage" -o rt1.ll --core "$R/core" >build.log 2>&1 || bad "runtime compile failed"
if cmp -s <(tr -d '\r' <gen1.ll) "$ROOT/selfhost/seed/trainself.ll" && cmp -s <(tr -d '\r' <rt1.ll) "$ROOT/selfhost/seed/rt.ll"; then ok; else bad "self-compiled IR differs from the seeds"; fi

# Build a program with the target trainself: build NAME SRC [trainself options].
if [ "$TARGET" = aarch64-linux ]; then
    printf '#!/bin/sh\nexec %s %s "$@"\n' "$CLANG" "${TFLAGS[*]}" >"$WORK/clang-target"
    chmod +x "$WORK/clang-target"
    export TRAIN_CLANG="$WORK/clang-target"
    build() { local out="$1" src="$2"; shift 2; run "$TS" "$src" -o "$out" "$@"; }
else
    x86_64-w64-mingw32-gcc -O2 -o "$WORK/clang-record.exe" "$ROOT/scripts/cross/clang_record.c" || skip "cannot build clang_record.c"
    export TRAIN_CLANG="clang-record.exe" TRAIN_CLANG_RECORD="record.txt"
    build() {
        local out="$1" src="$2"; shift 2
        rm -f record.txt
        # --keep-ir: the recorder does not read the IR, the replay does.
        run "$TS" "$src" -o "$out" --keep-ir "$@" || return 1
        # Replay: drop the recorder, map Z:/ paths back, add the target flags.
        python3 - "$CLANG" "${TFLAGS[@]}" "${LFLAGS[@]}" <<'EOF'
import shlex, subprocess, sys
line = open("record.txt").read().splitlines()[-1]
args = shlex.split(line.replace("\\", "/"))[1:]
args = [a[2:] if a.startswith(("Z:/", "z:/")) else a for a in args]
sys.exit(subprocess.run(sys.argv[1:] + args).returncode)
EOF
        local code=$?
        rm -f "$out.ll"
        return $code
    }
fi
unset TRAIN_RAILWAY TRAIN_RT

# 3. The test cases.
while read -r id; do
    case "$id" in run-pass/*|run-fail/*) ;; *) continue ;; esac
    name="${id#*/}"
    if [ -d "$ROOT/tests/$id" ]; then src="$R/tests/$id/main.train"; base="$ROOT/tests/$id/main"; else src="$R/tests/$id.train"; base="$ROOT/tests/$id"; fi
    exe="case_$name$EXE"
    if ! build "$exe" "$src" >build.log 2>&1; then bad "$id: trainself could not build it"; continue; fi
    run "./$exe" >out.raw 2>err.raw; code=$?
    tr -d '\r' <out.raw >out.txt; tr -d '\r' <err.raw >err.txt
    case "$id" in
    run-pass/*)
        if [ "$code" = 0 ] && diff -q <(tr -d '\r' <"$base.out") out.txt >/dev/null; then ok; else bad "$id: output or exit differs (exit $code)"; fi ;;
    *)
        want="$(head -1 "$ROOT/${src#"$R"/}" | sed -n 's|^// panic:[[:space:]]*||p' | tr -d '\r')"
        if [ "$code" = 101 ] && head -1 err.txt | grep -qF "train: panic: $want"; then ok; else bad "$id: panic behaviour differs (exit $code): $(head -1 err.txt)"; fi ;;
    esac
done <"$ROOT/tests/parity-baseline.txt"

build "rt_check$EXE" "$R/selfhost/rt/check.train" >build.log 2>&1 || bad "check.train does not build"
run "./rt_check$EXE" >out.raw 2>err.raw; code=$?
tr -d '\r' <out.raw >out.txt; tr -d '\r' <err.raw >err.txt
[ "$code" = 101 ] && ok || bad "check.train exit $code"
diff -q <(tr -d '\r' <"$ROOT/selfhost/rt/check.out") out.txt >/dev/null && ok || bad "check.train stdout differs"
strip() { sed 's/ high strings=[0-9]* vecs=[0-9]*//' "$1" | tr -d '\r'; }
diff -q <(strip "$ROOT/selfhost/rt/check.err") <(strip err.txt) >/dev/null && ok || bad "check.train stderr differs"
TRAIN_STATS=1 run "./rt_check$EXE" 2>&1 >/dev/null | tr -d '\r' | grep -q 'live strings=0 vecs=0 boxes=0' && ok || bad "TRAIN_STATS reports leaks"

# 4. The train tool.
if [ "$TARGET" = aarch64-linux ]; then rtp="$INST/rt"; else rtp="inst/rt"; fi
if build "train$EXE" "$R/selfhost/src/train.train" --link "$rtp/fs.ll" --link "$rtp/fs_$PLAT.ll" --link "$rtp/io.ll" --link "$rtp/cli.ll" >build.log 2>&1; then
    ok
    rm -rf demo
    if run "./train$EXE" new demo >tool.log 2>&1 && [ -f demo/src/main.train ]; then ok; else bad "train new"; fi
    # `train build` runs clang itself, so only where trainself's clang can run
    # (not under Wine); the program it builds runs under the emulator, since
    # the tool's own `train depart` would exec it directly.
    if [ "$TARGET" = aarch64-linux ]; then
        if (cd demo && TRAIN_RT="$INST/rt" TRAIN_CORE="$INST/core" run ../train build) >tool.log 2>&1 \
            && [ "$(run demo/build/debug/demo | head -1)" = "Hello from Train!" ]; then ok; else bad "train build (see $WORK/tool.log)"; fi
    fi
else
    bad "train tool does not build"
fi

# 5. Windows: `trainself -g` must select CodeView (D-086). Checked
# structurally only: the object has CodeView sections and lld writes a PDB
# naming the source file. No Windows debugger is run.
if [ "$TARGET" = windows-gnu ]; then
    printf 'depart {\n    say("debug");\n}\n' >dbg.train
    rm -f record.txt
    if run "$TS" dbg.train -g -o dbg.exe --keep-ir >build.log 2>&1 && grep -q '!"CodeView", i32 1' dbg.exe.ll \
        && "$CLANG" "${TFLAGS[@]}" -g -O1 -Wno-override-module dbg.exe.ll -o dbg.exe -Wl,--pdb=dbg.pdb >>build.log 2>&1 \
        && llvm-pdbutil dump -l dbg.pdb 2>/dev/null | grep -q 'dbg.train' \
        && [ "$(run ./dbg.exe | tr -d '\r')" = debug ]; then ok; else bad "CodeView debug information"; fi
fi

# 6. aarch64-linux: O_NOFOLLOW differs from x86-64 (0x8000, not 0x20000);
# fs_unix.ll must not follow a symlink when it opens a private file.
if [ "$TARGET" = aarch64-linux ]; then
    rm -rf nofollow && mkdir nofollow && echo keep >nofollow/target && ln -s target nofollow/link
    if "$CLANG" "${TFLAGS[@]}" -Wno-override-module "$ROOT/scripts/cross/nofollow_check.ll" "$ROOT/selfhost/rt/fs_unix.ll" -o nofollow/check >>build.log 2>&1 \
        && (cd nofollow && run ./check) && [ "$(cat nofollow/target)" = keep ]; then ok; else bad "fs_unix.ll followed a symlink (O_NOFOLLOW)"; fi
fi

echo "$TARGET check: $PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
