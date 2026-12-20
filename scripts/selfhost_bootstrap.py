#!/usr/bin/env python3
"""Rebuild the self-hosted Train compiler from its C seed, without Rust.

The seed, selfhost/seed/compile_paths.c, is the C that the self-hosted
compiler emits for its own source (selfhost/src/compile_paths.train). With
only a C compiler this script:

  1. builds the seed into a compiler (generation 0),
  2. compiles the compiler's Train source with it (generation 1 C),
  3. builds that C and compiles the source again (generation 2 C),
  4. requires generations 1 and 2 to be byte-identical (a fixed point).

Without --update it also requires generation 1 to equal the seed, which
proves the checked-in seed matches the checked-in source. With --update it
rewrites the seed after the fixed point holds; do that after changing
selfhost/src.

    python scripts/selfhost_bootstrap.py            # verify
    python scripts/selfhost_bootstrap.py --update   # refresh the seed
    python scripts/selfhost_bootstrap.py --keep DIR # keep the built compiler

The C compiler is $CC, else cl (found through vswhere on Windows), else cc,
gcc or clang.
"""
import argparse
import os
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SELF = os.path.join(ROOT, "selfhost")
RUNTIME = os.path.join(SELF, "runtime")
ENTRY = os.path.join(SELF, "src", "compile_paths.train")
SEED = os.path.join(SELF, "seed", "compile_paths.c")
STACK = 268435456


def msvc_environment():
    """Environment of vcvars64.bat, or None when Visual Studio is not found."""
    base = os.environ.get("ProgramFiles(x86)", r"C:\Program Files (x86)")
    vswhere = os.path.join(base, "Microsoft Visual Studio", "Installer", "vswhere.exe")
    if not os.path.isfile(vswhere):
        return None
    found = subprocess.run(
        [vswhere, "-latest", "-products", "*", "-find", r"VC\Auxiliary\Build\vcvars64.bat"],
        capture_output=True, text=True).stdout.strip().splitlines()
    if not found:
        return None
    dump = subprocess.run('"%s" >nul 2>nul && set' % found[0], capture_output=True, text=True, shell=True).stdout
    env = {}
    for line in dump.splitlines():
        if "=" in line:
            key, value = line.split("=", 1)
            env[key] = value
    return env if "PATH" in {k.upper() for k in env} else None


def toolchain():
    """Return (compiler, is_msvc, environment)."""
    named = os.environ.get("CC")
    if named:
        return named, os.path.basename(named).lower() in ("cl", "cl.exe"), None
    if os.name == "nt":
        if shutil.which("cl"):
            return "cl", True, None
        env = msvc_environment()
        if env:
            path = next(v for k, v in env.items() if k.upper() == "PATH")
            found = shutil.which("cl", path=path)
            if found:
                return found, True, env
    for name in ("cc", "gcc", "clang"):
        if shutil.which(name):
            return name, False, None
    sys.exit("selfhost_bootstrap: no C compiler found; set CC")


def build(tool, c_file, exe, work):
    compiler, is_msvc, env = tool
    sources = [c_file, os.path.join(RUNTIME, "input.c"), os.path.join(RUNTIME, "files.c")]
    if is_msvc:
        command = [compiler, "/nologo", "/O1", "/I", RUNTIME] + sources + ["/Fe" + exe, "/link", "/STACK:%d" % STACK]
    else:
        command = [compiler, "-O1", "-w", "-I", RUNTIME] + sources + ["-o", exe]
    done = subprocess.run(command, cwd=work, env=env, capture_output=True, text=True)
    if done.returncode != 0:
        sys.exit("selfhost_bootstrap: C compiler failed on %s\n%s%s" % (c_file, done.stdout[-4000:], done.stderr[-4000:]))


def compile_source(exe):
    """Run a self-hosted compiler on its own source and return the C it emits."""
    request = ENTRY.replace("\\", "/").encode()
    if os.name == "nt":
        done = subprocess.run([exe], input=request, capture_output=True)
    else:
        # The compiler recurses deeply on its own source.
        done = subprocess.run(["sh", "-c", 'ulimit -s unlimited 2>/dev/null; exec "$0"', exe], input=request, capture_output=True)
    text = done.stdout.replace(b"\r\n", b"\n")
    if done.returncode != 0:
        sys.exit("selfhost_bootstrap: %s rejected the compiler source\n%s" % (exe, text[:2000].decode("utf-8", "replace")))
    return text


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--update", action="store_true", help="rewrite the seed once the fixed point holds")
    parser.add_argument("--seed", default=SEED, help="C file to start from (default: selfhost/seed/compile_paths.c)")
    parser.add_argument("--keep", metavar="DIR", help="copy the rebuilt compiler into DIR")
    args = parser.parse_args()
    if not os.path.isfile(args.seed):
        sys.exit("selfhost_bootstrap: no seed at %s" % args.seed)
    tool = toolchain()
    suffix = ".exe" if os.name == "nt" else ""
    work = tempfile.mkdtemp(prefix="train-seed-")
    try:
        seed = open(args.seed, "rb").read().replace(b"\r\n", b"\n")
        stages = []
        c_file = os.path.join(work, "gen0.c")
        open(c_file, "wb").write(seed)
        for generation in (1, 2):
            exe = os.path.join(work, "gen%d%s" % (generation - 1, suffix))
            build(tool, c_file, exe, work)
            text = compile_source(exe)
            c_file = os.path.join(work, "gen%d.c" % generation)
            open(c_file, "wb").write(text)
            stages.append(text)
        if stages[0] != stages[1]:
            sys.exit("selfhost_bootstrap: no fixed point: generations 1 and 2 differ (kept in %s)" % work)
        print("fixed point: generations 1 and 2 are identical (%d bytes)" % len(stages[1]))
        if args.update:
            os.makedirs(os.path.dirname(SEED), exist_ok=True)
            open(SEED, "wb").write(stages[1])
            print("seed updated: %s" % SEED)
        elif stages[0] != seed:
            sys.exit("selfhost_bootstrap: the seed is stale; run with --update (generations kept in %s)" % work)
        else:
            print("seed is current")
        if args.keep:
            os.makedirs(args.keep, exist_ok=True)
            final = os.path.join(work, "final" + suffix)
            build(tool, c_file, final, work)
            shutil.copy(final, os.path.join(args.keep, "trainself" + suffix))
            print("compiler: %s" % os.path.join(args.keep, "trainself" + suffix))
    except SystemExit:
        work = None
        raise
    finally:
        if work:
            shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    main()
