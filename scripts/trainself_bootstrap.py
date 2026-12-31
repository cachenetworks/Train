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
    python scripts/trainself_bootstrap.py --from-trainself EXE [--install DIR]

--from-trainself is stage 0 without clang (Linux x86-64 only): an existing
trainself executable, such as one from a previous install, rebuilds the
compiler, its runtime and the tools from source with `--backend native` and
PATH emptied, repeats until the rebuilt compiler rebuilds itself to identical
bytes, and (with --install) installs the result. No clang, assembler or
linker is run.

--install lays out DIR/trainself, DIR/rt, DIR/railway and DIR/core, which is
where the compiler looks for its runtime, standard library and core prelude,
and builds the other tools written in Train with the installed compiler:
DIR/trainfmt (formatter), DIR/trainlint (linter), DIR/train (project tool)
and DIR/trainlsp (language server).

clang is $TRAIN_CLANG, else clang on PATH, else the default Windows install.
On Windows both kinds of clang work: one that targets MSVC (LLVM for Windows,
which links with the Visual Studio libraries) and one that targets MinGW
(llvm-mingw, or MSYS2's clang); the linker option that gives the compiler its
large stack is chosen from `clang -dumpmachine`.

--wine (on Linux) builds and runs the Windows executables under Wine with a
Windows clang, `clang.exe` in a WINEPATH directory unless $TRAIN_CLANG names
one: the Windows bootstrap, as a cross check (scripts/trainself_cross_check.sh).

On macOS (arm64 and x86-64) the platform files are platform_macos.ll and
fs_macos.ll, and the compiler and tools are linked with a 256 MB stack.
"""
import argparse
import functools
import os
import re
import shutil
import struct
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
CORE = os.path.join(ROOT, "core")
# Windows executables run under Wine (--wine); set before anything is built.
WINE = "--wine" in sys.argv[1:]
WINDOWS = os.name == "nt" or WINE
MACOS = sys.platform == "darwin"
PLATFORM = "platform_windows.ll" if WINDOWS else "platform_macos.ll" if MACOS else "platform_unix.ll"
# trainself lists the Railway directory for an unknown `board railway.*`.
FS_PLATFORM = "fs_windows.ll" if WINDOWS else "fs_macos.ll" if MACOS else "fs_unix.ll"
SUFFIX = ".exe" if WINDOWS else ""
SH = "/bin/sh"
# What starts a program built here.
RUNNER = ["wine"] if WINE else []
MANIFEST = os.path.join(SELF, "utf8.manifest")
# Removed when the script ends.
SCRATCH = tempfile.TemporaryDirectory(prefix="trainself-link-")
MACOS_STACK = "-Wl,-stack_size,0x10000000"
# The runtime's hand-written IR, installed beside the compiler in rt/.
RT_FILES = ("arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", "fs_windows.ll", "fs_unix.ll", "fs_macos.ll", "platform_windows.ll", "platform_unix.ll", "platform_macos.ll")


def find_clang():
    named = os.environ.get("TRAIN_CLANG")
    if named:
        return named
    if WINE:
        # Wine finds it in the WINEPATH directories.
        return "clang.exe"
    found = shutil.which("clang")
    if found:
        return found
    default = r"C:\Program Files\LLVM\bin\clang.exe"
    if os.path.isfile(default):
        return default
    sys.exit("trainself_bootstrap: clang not found; set TRAIN_CLANG")


IDENT = re.compile(rb"[-A-Za-z0-9_.$]*")
BIG_BODY = 40


def merge_ir(paths):
    """Merge textual IR modules into one, as selfhost/src/irlink.carriage does
    for trainself: module 0 is the program; runtime locals whose names another
    module uses are renamed NAME.mK, declarations of defined (or already
    declared) symbols are dropped, and runtime functions longer than BIG_BODY
    lines are marked noinline. Returns None when the merge is refused."""
    modules = []
    for path in paths:
        data = read(path).replace(b"\r", b"")
        if any(c > 126 or (c < 32 and c not in (9, 10)) for c in data):
            return None
        lines = data.split(b"\n")
        if lines and lines[-1] == b"":
            lines.pop()
        modules.append(lines)
    syms = []  # (module, line index, kind, name, local); kind 1 define, 2 declare, 3 variable
    for m, lines in enumerate(modules):
        for i, line in enumerate(lines):
            kind, local = 0, False
            if line.startswith(b"define "):
                kind = 1
                local = line.startswith((b"define internal ", b"define private "))
            elif line.startswith(b"declare "):
                kind = 2
            elif line.startswith(b"@"):
                kind = 3
            elif m > 0 and (line[:1] in (b"!", b"$", b"%") or line.startswith((b"attributes", b"module ", b"source_", b"target ", b"uselist"))):
                return None
            if kind == 0:
                continue
            at = line.find(b"@")
            if at < 0 or line[at + 1:at + 2] in (b"", b'"'):
                return None
            name = IDENT.match(line, at + 1).group(0)
            if kind == 3:
                rest = line[at + 1 + len(name):].lstrip(b" ")
                if not rest.startswith(b"="):
                    continue
                local = rest[1:].lstrip(b" ").startswith((b"internal ", b"private "))
            syms.append((m, i, kind, name, local))
    uses = {}
    for m, i, kind, name, local in syms:
        uses.setdefault(name, set()).add(m)
    renamed = set()  # (module, name)
    for m, i, kind, name, local in syms:
        if kind != 2 and local and m > 0 and len(uses[name]) > 1:
            renamed.add((m, name))
    defined = {}
    for m, i, kind, name, local in syms:
        if kind != 2 and (m, name) not in renamed:
            if name in defined and defined[name] != m:
                return None
            defined[name] = m
    drop, declared = set(), set()
    for m, i, kind, name, local in syms:
        if kind == 2:
            if name in defined or name in declared:
                drop.add((m, i))
            declared.add(name)
    out = []
    for m, lines in enumerate(modules):
        names = {name for (k, name) in renamed if k == m}
        pattern = re.compile(rb"@(" + b"|".join(re.escape(n) for n in sorted(names, key=len, reverse=True)) + rb")(?![-A-Za-z0-9_.$])") if names else None
        for i, line in enumerate(lines):
            if (m, i) in drop:
                continue
            if m > 0 and line.startswith(b"define ") and line.endswith(b"{") and b"inline" not in line:
                k = i + 1
                while k < len(lines) and lines[k] != b"}":
                    k += 1
                name = IDENT.match(line, line.find(b"@") + 1).group(0)
                hot = (m == 1 and name == b"rt_str_push_char") or (
                    m == 3 and name in (b"rt_raw_string_byte", b"tr_str_try_append_char", b"tr_utf8_write", b"tr_str_slot")
                )
                if hot:
                    line = line[:-1].rstrip(b" ") + b" alwaysinline {"
                elif k - i > BIG_BODY:
                    line = line[:-1].rstrip(b" ") + b" noinline {"
            if pattern is not None:
                line = pattern.sub(lambda found: b"@" + found.group(1) + b".m" + str(m).encode(), line)
            out.append(line)
    return b"\n".join(out) + b"\n"


def manifest_resource():
    """The manifest as a compiled resource file. link.exe can embed the text
    itself, but only with mt.exe, which is not on PATH outside a developer
    prompt."""
    text = read(MANIFEST)
    # Size, header size, type and name as numbers, then version, flags and language.
    entry = lambda size, kind, name, flags, language: struct.pack("<IIHHHHIHHII", size, 32, 0xFFFF, kind, 0xFFFF, name, 0, flags, language, 0, 0)
    path = os.path.join(SCRATCH.name, "utf8.res")
    with open(path, "wb") as handle:
        # An empty entry marks the format; 24 is RT_MANIFEST, 1 a program's own.
        handle.write(entry(0, 0, 0, 0, 0) + entry(len(text), 24, 1, 0x1030, 0x409) + text + b"\0" * (-len(text) % 4))
    return path


def mingw_manifest(clang):
    """The manifest as an object file, from the `windres` of the same MinGW."""
    beside = os.path.dirname(shutil.which(clang) or clang)
    windres = shutil.which("windres", path=beside) or shutil.which("windres")
    if windres is None:
        print("trainself_bootstrap: no windres: the tools will not take arguments outside the system's code page")
        return ()
    source, built = (os.path.join(SCRATCH.name, name) for name in ("utf8.rc", "utf8.o"))
    with open(source, "w", encoding="utf-8") as handle:
        handle.write('1 24 "%s"\n' % MANIFEST.replace("\\", "/"))
    subprocess.run([windres, source, built], check=True)
    return (built,)


@functools.lru_cache(None)
def windows_options(clang):
    """The linker options of a Windows executable, in link.exe's spelling for a
    clang that targets MSVC and GNU ld's for one that targets MinGW: a 256 MiB
    stack (the compiler recurses deeply on its own source), and the manifest
    with which Windows passes arguments and paths as UTF-8."""
    done = subprocess.run(RUNNER + [clang, "-dumpmachine"], capture_output=True, text=True)
    if done.returncode != 0:
        sys.exit("trainself_bootstrap: cannot run clang (%s)\n%s%s" % (clang, done.stdout[-2000:], done.stderr[-2000:]))
    triple = done.stdout.strip()
    if "msvc" in triple:
        return ("-Wl,/STACK:268435456", manifest_resource())
    if "mingw" in triple or "windows-gnu" in triple:
        return ("-Wl,--stack,268435456",) + mingw_manifest(clang)
    sys.exit("trainself_bootstrap: clang targets `%s`, not Windows (MSVC or MinGW); set TRAIN_CLANG" % triple)


def link(clang, compiler_ir, runtime_ir, exe):
    """Build a compiler from its IR, the runtime IR and the IR files in rt/,
    merged into one module so the runtime's small functions are inlined."""
    parts = [compiler_ir, runtime_ir] + [os.path.join(RT, name) for name in ("arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", FS_PLATFORM, PLATFORM)]
    merged = merge_ir(parts)
    if merged is not None:
        whole = exe + ".merged.ll"
        with open(whole, "wb") as handle:
            handle.write(merged)
        parts = [whole]
    command = RUNNER + [clang, "-O1", "-Wno-override-module"] + parts + ["-o", exe]
    if WINDOWS:
        command += windows_options(clang)
    elif MACOS:
        # The same, for ld64: macOS caps `ulimit -s` at about 64 MB, so the
        # size of the first thread's stack is recorded in the executable.
        command.append(MACOS_STACK)
    done = subprocess.run(command, capture_output=True, text=True)
    if merged is not None:
        os.remove(whole)
    if done.returncode != 0:
        sys.exit("trainself_bootstrap: clang failed\n%s%s" % (done.stdout[-4000:], done.stderr[-4000:]))


def emit(exe, arguments, library=()):
    """Run the compiler. `library` holds the options that locate the core
    library; a compiler built from seeds that predate them (they read an
    embedded prelude) rejects them as unknown, and is run without."""
    for extra in (list(library), []):
        command = RUNNER + [exe] + arguments + extra
        if not WINDOWS:
            command = ["sh", "-c", 'ulimit -s unlimited 2>/dev/null; exec "$0" "$@"'] + command
        done = subprocess.run(command, capture_output=True, text=True)
        if done.returncode == 0 or not extra or "unknown option" not in done.stdout:
            break
    if done.returncode != 0:
        sys.exit("trainself_bootstrap: %s failed\n%s%s" % (" ".join(arguments), done.stdout[-4000:], done.stderr[-4000:]))


def read(path):
    with open(path, "rb") as handle:
        return handle.read().replace(b"\r\n", b"\n")


def run(command, what, env=None):
    """Run a compiler with a large stack (it recurses deeply on its own
    source); exit with its output when it fails."""
    if not WINDOWS:
        command = [SH, "-c", 'ulimit -s unlimited 2>/dev/null; exec "$0" "$@"'] + command
    done = subprocess.run(RUNNER + command, capture_output=True, text=True, env=env)
    if done.returncode != 0:
        sys.exit("trainself_bootstrap: %s failed\n%s%s" % (what, done.stdout[-4000:], done.stderr[-4000:]))


def tool_env(clang):
    """The environment the tools are built in. Without clang (the native
    path) PATH is emptied, so nothing can run clang, an assembler or a
    linker."""
    env = dict(os.environ)
    for name in ("TRAIN_RT", "TRAIN_RAILWAY", "TRAIN_CORE", "TRAIN_CLANG"):
        env.pop(name, None)
    if clang is None:
        env["PATH"] = ""
    else:
        env["TRAIN_CLANG"] = clang
    return env


def install_layout(where, runtime_ir):
    """Lay out WHERE/rt (runtime IR), WHERE/railway and WHERE/core; return
    the path the compiler is to be installed at."""
    target = os.path.abspath(where)
    os.makedirs(os.path.join(target, "rt"), exist_ok=True)
    shutil.copy(runtime_ir, os.path.join(target, "rt", "rt.ll"))
    for name in RT_FILES:
        shutil.copy(os.path.join(RT, name), os.path.join(target, "rt", name))
    for name, source in (("railway", os.path.join(ROOT, "railway")), ("core", CORE)):
        dest = os.path.join(target, name)
        if os.path.isdir(dest):
            shutil.rmtree(dest)
        shutil.copytree(source, dest)
    return os.path.join(target, "trainself" + SUFFIX)


def install_tools(final, target, clang):
    """Build trainfmt, trainlint, train and trainlsp into TARGET with the
    installed compiler FINAL: with clang, or (clang None) with
    `--backend native`. Every input they link is runtime IR (`.ll`), and none
    is built with `-g`, so the native back end can build all of them."""
    env = tool_env(clang)
    rt = os.path.join(target, "rt")
    backend = ["--backend", "native"] if clang is None else ["--clang", clang]
    stack = []
    for option in windows_options(clang) if WINDOWS else [MACOS_STACK] if MACOS else []:
        stack += ["--link", option]
    fs_platform = FS_PLATFORM
    tools = (
        # The formatter, the project tool and the language server need the file
        # system, io and cli shims.
        ("trainfmt", FMT_ENTRY, ("fs.ll", fs_platform, "io.ll", "cli.ll")),
        # trainlint reads files itself: the io and command-line shims.
        ("trainlint", LINT_ENTRY, ("io.ll", "cli.ll")),
        ("train", TOOL, ("fs.ll", fs_platform, "io.ll", "cli.ll")),
        ("trainlsp", os.path.join(SELF, "src", "trainlsp.train"), ("fs.ll", fs_platform, "io.ll", "cli.ll")),
    )
    for name, entry, shims in tools:
        out = os.path.join(target, name + SUFFIX)
        command = [final, entry, "-o", out, "--rt", rt] + backend
        for shim in shims:
            command += ["--link", os.path.join(rt, shim)]
        run(command + stack, "building %s" % name, env)
        print("installed: %s" % out)


def from_trainself(exe, install):
    """Stage 0 without clang (D-096, path b): an existing trainself rebuilds
    the compiler, its runtime IR and the tools from source with
    `--backend native` and PATH emptied. Each generation builds the next until
    two consecutive ones are the same bytes (compiler executable and runtime
    IR); the last is installed."""
    exe = os.path.abspath(exe)
    if not os.path.isfile(exe):
        sys.exit("trainself_bootstrap: no trainself at %s" % exe)
    if WINDOWS or MACOS:
        sys.exit("trainself_bootstrap: --from-trainself needs the native back end, which targets Linux x86-64 only")
    env = tool_env(None)
    work = tempfile.mkdtemp(prefix="trainself-native-", dir=os.environ.get("TRAIN_BOOTSTRAP_TMP"))
    keep = False
    try:
        compiler = exe
        previous = None
        for generation in (1, 2, 3, 4):
            stage = os.path.join(work, "gen%d" % generation)
            os.makedirs(os.path.join(stage, "rt"))
            runtime_ir = os.path.join(stage, "rt", "rt.ll")
            library = ["--core", CORE, "--railway", os.path.join(ROOT, "railway")]
            run([compiler, "--lib", RUNTIME, "-o", runtime_ir] + library, "generation %d: the runtime" % generation, env)
            for name in RT_FILES:
                shutil.copy(os.path.join(RT, name), os.path.join(stage, "rt", name))
            built = os.path.join(stage, "trainself")
            command = [compiler, ENTRY, "--backend", "native", "--rt", os.path.join(stage, "rt"), "-o", built] + library
            for shim in ("fs.ll", "fs_unix.ll", "io.ll", "cli.ll"):
                command += ["--link", os.path.join(RT, shim)]
            run(command, "generation %d: the compiler" % generation, env)
            current = (read(built), read(runtime_ir))
            print("generation %d: compiler %d bytes, runtime %d bytes of IR" % (generation, len(current[0]), len(current[1])))
            if previous is not None and current == previous:
                break
            previous, compiler = current, built
        else:
            keep = True
            sys.exit("trainself_bootstrap: no fixed point after 4 generations (kept in %s)" % work)
        print("fixed point: the rebuilt compiler rebuilds itself to identical bytes")
        # The compiler's IR for itself should be the seed: then path (a), clang
        # and the seeds, builds the same compiler.
        ir = os.path.join(work, "self.ll")
        run([built, ENTRY, "--emit-ir", "-o", ir, "--core", CORE, "--railway", os.path.join(ROOT, "railway")], "emitting IR", env)
        if (read(ir), read(runtime_ir)) == (read(SEED), read(SEED_RT)):
            print("seeds are current")
        else:
            print("note: the rebuilt compiler's IR differs from selfhost/seed; refresh the seeds with --update (needs clang)")
        if install:
            final = install_layout(install, runtime_ir)
            shutil.copy(built, final)
            os.chmod(final, 0o755)
            print("installed: %s" % final)
            install_tools(final, os.path.abspath(install), None)
    finally:
        if not keep:
            shutil.rmtree(work, ignore_errors=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--update", action="store_true", help="rewrite the seeds once the fixed point holds")
    parser.add_argument("--install", metavar="DIR", help="install the compiler, its runtime, Railway and the core library into DIR")
    parser.add_argument("--from-trainself", metavar="EXE", help="no clang: rebuild everything with this trainself and --backend native (Linux x86-64)")
    parser.add_argument("--wine", action="store_true", help="on Linux: the Windows bootstrap under Wine, with a Windows clang")
    args = parser.parse_args()
    if args.from_trainself:
        if args.update:
            parser.error("--update needs clang; it cannot be combined with --from-trainself")
        from_trainself(args.from_trainself, args.install)
        return
    for seed in (SEED, SEED_RT):
        if not os.path.isfile(seed):
            sys.exit("trainself_bootstrap: no seed at %s" % seed)
    clang = find_clang()
    work = tempfile.mkdtemp(prefix="trainself-", dir=os.environ.get("TRAIN_BOOTSTRAP_TMP"))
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
            emit(exe, [ENTRY, "--emit-ir", "-o", compiler_ir], ["--core", CORE])
            emit(exe, ["--lib", RUNTIME, "-o", runtime_ir], ["--core", CORE])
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
            final = install_layout(args.install, runtime_ir)
            link(clang, compiler_ir, runtime_ir, final)
            print("installed: %s" % final)
            install_tools(final, os.path.abspath(args.install), clang)
    finally:
        if not keep:
            shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    main()
