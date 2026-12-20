#!/usr/bin/env python3
"""Build the Train compiler from its LLVM IR seeds. Needs only clang.

No Rust and no C compiler is involved: the seeds are LLVM IR that the Train-
written compiler emitted for itself (selfhost/seed/trainself.ll) and for its
Train-written runtime (selfhost/seed/rt.ll). This script

  1. links the seeds with the IR files in selfhost/rt into a compiler,
  2. compiles selfhost/src/trainself.train and selfhost/rt/rt.carriage with it,
  3. builds that output and compiles both again, until two consecutive
     rounds produce identical IR (a fixed point).

Without --update the output must also equal the seeds, which proves they
match the checked-in sources. With --update the seeds are rewritten once the
fixed point holds; do that after changing selfhost/src or selfhost/rt.

    python scripts/trainself_bootstrap.py                # verify
    python scripts/trainself_bootstrap.py --update       # refresh the seeds
    python scripts/trainself_bootstrap.py --install DIR  # also install

--install lays out DIR/trainself, DIR/rt and DIR/railway, which is where the
compiler looks for its runtime and standard library, and builds the formatter
DIR/trainfmt (selfhost/src/trainfmt.train) with the installed compiler.
compiler looks for its runtime and standard library. It also builds
DIR/trainlint, the linter written in Train (selfhost/src/trainlint.train),
with the installed compiler.
compiler looks for its runtime and standard library, and builds the project
tool DIR/train (selfhost/src/train.train) with that compiler.
compiler looks for its runtime and standard library, and builds the language
server DIR/trainlsp with it.

clang is $TRAIN_CLANG, else clang on PATH, else the default Windows install.
"""
import argparse
import os
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SELF = os.path.join(ROOT, "selfhost")
RT = os.path.join(SELF, "rt")
SEED = os.path.join(SELF, "seed", "trainself.ll")
SEED_RT = os.path.join(SELF, "seed", "rt.ll")
ENTRY = os.path.join(SELF, "src", "trainself.train")
FMT_ENTRY = os.path.join(SELF, "src", "trainfmt.train")
LINT_ENTRY = os.path.join(SELF, "src", "trainlint.train")
TOOL = os.path.join(SELF, "src", "train.train")
RUNTIME = os.path.join(RT, "rt.carriage")
WINDOWS = os.name == "nt"
PLATFORM = "platform_windows.ll" if WINDOWS else "platform_unix.ll"
SUFFIX = ".exe" if WINDOWS else ""


def find_clang():
    named = os.environ.get("TRAIN_CLANG")
    if named:
        return named
    found = shutil.which("clang")
    if found:
        return found
    default = r"C:\Program Files\LLVM\bin\clang.exe"
    if os.path.isfile(default):
        return default
    sys.exit("trainself_bootstrap: clang not found; set TRAIN_CLANG")


def link(clang, compiler_ir, runtime_ir, exe):
    """Build a compiler from its IR, the runtime IR and the IR files in rt/."""
    parts = [compiler_ir, runtime_ir] + [os.path.join(RT, name) for name in ("arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", PLATFORM)]
    command = [clang, "-O1", "-Wno-override-module"] + parts + ["-o", exe]
    if WINDOWS:
        # The compiler recurses deeply on its own source.
        command.append("-Wl,/STACK:268435456")
    done = subprocess.run(command, capture_output=True, text=True)
    if done.returncode != 0:
        sys.exit("trainself_bootstrap: clang failed\n%s%s" % (done.stdout[-4000:], done.stderr[-4000:]))


def emit(exe, arguments):
    command = [exe] + arguments
    if not WINDOWS:
        command = ["sh", "-c", 'ulimit -s unlimited 2>/dev/null; exec "$0" "$@"'] + command
    done = subprocess.run(command, capture_output=True, text=True)
    if done.returncode != 0:
        sys.exit("trainself_bootstrap: %s failed\n%s%s" % (" ".join(arguments), done.stdout[-4000:], done.stderr[-4000:]))


def read(path):
    with open(path, "rb") as handle:
        return handle.read().replace(b"\r\n", b"\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--update", action="store_true", help="rewrite the seeds once the fixed point holds")
    parser.add_argument("--install", metavar="DIR", help="install the compiler, its runtime and Railway into DIR")
    args = parser.parse_args()
    for seed in (SEED, SEED_RT):
        if not os.path.isfile(seed):
            sys.exit("trainself_bootstrap: no seed at %s" % seed)
    clang = find_clang()
    work = tempfile.mkdtemp(prefix="trainself-")
    keep = False
    try:
        compiler_ir, runtime_ir = SEED, SEED_RT
        outputs = []
        # A seed built before a code generation change needs one more round
        # before the output repeats itself.
        for generation in (1, 2, 3, 4):
            exe = os.path.join(work, "gen%d%s" % (generation - 1, SUFFIX))
            link(clang, compiler_ir, runtime_ir, exe)
            compiler_ir = os.path.join(work, "gen%d.ll" % generation)
            runtime_ir = os.path.join(work, "rt%d.ll" % generation)
            emit(exe, [ENTRY, "--emit-ir", "-o", compiler_ir])
            emit(exe, ["--lib", RUNTIME, "-o", runtime_ir])
            outputs.append((read(compiler_ir), read(runtime_ir)))
            if len(outputs) >= 2 and outputs[-1] == outputs[-2]:
                break
        if len(outputs) < 2 or outputs[-1] != outputs[-2]:
            keep = True
            sys.exit("trainself_bootstrap: no fixed point after %d generations (kept in %s)" % (len(outputs), work))
        print("fixed point: compiler %d bytes, runtime %d bytes of IR" % (len(outputs[-1][0]), len(outputs[-1][1])))
        if args.update:
            with open(SEED, "wb") as handle:
                handle.write(outputs[-1][0])
            with open(SEED_RT, "wb") as handle:
                handle.write(outputs[-1][1])
            print("seeds updated")
        elif outputs[-1] != (read(SEED), read(SEED_RT)):
            keep = True
            sys.exit("trainself_bootstrap: the seeds are stale; run with --update (generations kept in %s)" % work)
        else:
            print("seeds are current")
        if args.install:
            target = os.path.abspath(args.install)
            os.makedirs(os.path.join(target, "rt"), exist_ok=True)
            final = os.path.join(target, "trainself" + SUFFIX)
            link(clang, compiler_ir, runtime_ir, final)
            shutil.copy(runtime_ir, os.path.join(target, "rt", "rt.ll"))
            for name in ("arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", "fs_windows.ll", "fs_unix.ll", "platform_windows.ll", "platform_unix.ll"):
                shutil.copy(os.path.join(RT, name), os.path.join(target, "rt", name))
            railway = os.path.join(target, "railway")
            if os.path.isdir(railway):
                shutil.rmtree(railway)
            shutil.copytree(os.path.join(ROOT, "railway"), railway)
            print("installed: %s" % final)
            # The formatter, compiled by the compiler just installed. It needs
            # the io and cli shims linked in as well as the runtime.
            formatter = os.path.join(target, "trainfmt" + SUFFIX)
            env = dict(os.environ, TRAIN_CLANG=clang)
            for name in ("TRAIN_RT", "TRAIN_RAILWAY"):
                env.pop(name, None)
            command = [final, FMT_ENTRY, "-o", formatter, "--link", os.path.join(target, "rt", "io.ll"), "--link", os.path.join(target, "rt", "cli.ll")]
            if not WINDOWS:
                command = ["sh", "-c", 'ulimit -s unlimited 2>/dev/null; exec "$0" "$@"'] + command
            done = subprocess.run(command, capture_output=True, text=True, env=env)
            if done.returncode != 0:
                sys.exit("trainself_bootstrap: building trainfmt failed\n%s%s" % (done.stdout[-4000:], done.stderr[-4000:]))
            print("installed: %s" % formatter)
            # trainlint is a Train program that reads files itself, so it links
            # the runtime's file and command-line shims (io.ll, cli.ll).
            lint = os.path.join(target, "trainlint" + SUFFIX)
            build = [final, LINT_ENTRY, "-o", lint, "--clang", clang]
            for shim in ("io.ll", "cli.ll"):
                build += ["--link", os.path.join(target, "rt", shim)]
            if WINDOWS:
                build += ["--link", "-Wl,/STACK:268435456"]
            emit(final, build[1:])
            print("installed: %s" % lint)
            # The project tool, compiled by the compiler just installed.
            tool = os.path.join(target, "train" + SUFFIX)
            fs_platform = "fs_windows.ll" if WINDOWS else "fs_unix.ll"
            command = [TOOL, "-o", tool]
            for name in ("fs.ll", fs_platform, "io.ll", "cli.ll"):
                command += ["--link", os.path.join(target, "rt", name)]
            if WINDOWS:
                # The compiler inside the tool recurses deeply on its input.
                command += ["--link", "-Wl,/STACK:268435456"]
            emit(final, command)
            print("installed: %s" % tool)
            # The language server, written in Train and built by the compiler just installed.
            server = os.path.join(target, "trainlsp" + SUFFIX)
            command = [final, os.path.join(SELF, "src", "trainlsp.train"), "--rt", os.path.join(target, "rt"), "--clang", clang]
            for name in ("io.ll", "cli.ll"):
                command += ["--link", os.path.join(RT, name)]
            if WINDOWS:
                command += ["--link", "-Wl,/STACK:268435456"]
            command += ["-o", server]
            done = subprocess.run(command, capture_output=True, text=True)
            if done.returncode != 0:
                sys.exit("trainself_bootstrap: building trainlsp failed\n%s%s" % (done.stdout[-4000:], done.stderr[-4000:]))
            print("installed: %s" % server)
    finally:
        if not keep:
            shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    main()
