#!/usr/bin/env python3
"""End-to-end checks of an installed Train-written toolchain.

    python scripts/trainself_tool_check.py BIN [--wine] [--cases] [--work DIR]

BIN holds `train`, `trainself`, `trainfmt`, `trainlint` and `trainlsp` (with
`.exe` on Windows) and the runtime IR in `rt/`, as laid out by
`scripts/trainself_bootstrap.py --install BIN` or by the installers
(`$TRAIN_HOME/toolchains/selfhost/bin`). Nothing of Rust's is used.

The tools are run on real projects and their output, exit status and the
files they write are compared with what is expected: `train new`, `init`,
`depart`, `assemble`, `inspect`, `test` (tickets, filters, the time limit),
`fmt`, `lint`, `repair`, `doc`, `clean`, `publish --local`, `login`, `debug`,
`speedtest`, `repl`, path and Depot dependencies, Railway, directories with
spaces, CRLF sources; `trainself` (executables, `--emit-ir`, `--check`,
`-g`, back-end selection); `trainfmt`; `trainlint`; and `trainlsp` over
JSON-RPC.

--cases also builds and runs every run-pass and run-fail case listed in
tests/parity-baseline.txt and selfhost/rt/check.train with `trainself`, as
scripts/trainself_linux_check.sh does.

It runs natively on Linux, macOS and Windows, and with --wine on Linux
against Windows executables (the tools then need a Windows clang: `clang.exe`
in a WINEPATH directory, or TRAIN_CLANG).

Prints one line per failed check and a summary; the exit status is 1 when
anything failed.
"""
import argparse
import concurrent.futures
import json
import os
import re
import shutil
import subprocess
import sys
import threading
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


class Checks:
    def __init__(self, bin_dir, wine, work):
        self.bin = os.path.abspath(bin_dir)
        self.wine = wine
        self.win = wine or os.name == "nt"
        self.exe = ".exe" if self.win else ""
        self.sep = "\\" if self.win else "/"
        self.work = work
        self.passed = 0
        self.failed = 0
        self.skipped = []
        with open(os.path.join(ROOT, "Cargo.toml"), encoding="utf-8") as handle:
            self.version = re.search(r'^version = "([^"]+)"', handle.read(), re.M).group(1)
        env = dict(os.environ)
        for name in ("TRAIN_RT", "TRAIN_CORE", "TRAIN_RAILWAY", "TRAIN_BACKEND", "TRAIN_DEPOT", "TRAIN_REGISTRY", "TRAIN_TOKEN"):
            env.pop(name, None)
        env["TRAIN_HOME"] = os.path.join(work, "home")
        env["NO_COLOR"] = "1"
        self.env = env

    # ---- running ----

    def tool(self, name):
        return os.path.join(self.bin, name + self.exe)

    def command(self, program, args):
        """The command line that starts PROGRAM (a path) with ARGS."""
        if self.wine:
            return ["wine", program] + list(args)
        if not self.win:
            # The compilers recurse deeply on large programs.
            return ["/bin/sh", "-c", 'ulimit -s unlimited 2>/dev/null; exec "$0" "$@"', program] + list(args)
        return [program] + list(args)

    def run(self, program, args, cwd, env=None, stdin=b"", raw=False):
        """Run a tool (a name in BIN) or a program (a path); returns
        (status, stdout, stderr) with line endings as LF unless RAW."""
        if os.sep not in program and "/" not in program:
            program = self.tool(program)
        full = dict(self.env)
        full.update(env or {})
        for name in [name for name, value in full.items() if value is None]:
            del full[name]
        done = subprocess.run(self.command(program, args), cwd=cwd, env=full, input=stdin, capture_output=True, timeout=900)
        if raw:
            return done.returncode, done.stdout, done.stderr
        return done.returncode, text(done.stdout), text(done.stderr)

    # ---- reporting ----

    def ok(self, name, condition, detail=""):
        if condition:
            self.passed += 1
        else:
            self.failed += 1
            print("FAIL: %s%s" % (name, ("\n      " + str(detail).replace("\n", "\n      ")) if detail != "" else ""))
            sys.stdout.flush()
        return condition

    def same(self, name, got, want):
        return self.ok(name, got == want, "got:  %r\nwant: %r" % (got, want))

    def skip(self, name, why):
        self.skipped.append("%s (%s)" % (name, why))

    def native(self, path):
        """A path below a project, in the form the tools print."""
        return path.replace("/", self.sep)


def text(data):
    return data.decode("utf-8", "replace").replace("\r\n", "\n")


def write(path, content, newline="\n"):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "wb") as handle:
        handle.write(content.replace("\n", newline).encode("utf-8"))


def read(path):
    with open(path, "rb") as handle:
        return handle.read()


def fresh(path):
    shutil.rmtree(path, ignore_errors=True)
    os.makedirs(path)
    return path


HELLO = "Hello from Train!\nThe answer is 42\n"
MAIN = 'depart {\n    say("Hello from Train!");\n\n    let a = 20;\n    let b = 22;\n\n    say("The answer is {a + b}");\n}\n'
MANIFEST = 'freight {\n    name: "%s",\n    version: "0.1.0",\n    edition: "2026",\n\n    dependencies {\n    }\n}\n'
TICKET = 'fn add(a: i64, b: i64) -> i64 {\n    a + b\n}\n\ndepart {\n    assert(add(20, 22) == 42);\n    say("addition works");\n}\n'


def banner(c, stages, last):
    lines = ["TRAIN COMPILER \u2014 LOCOMOTIVE v%s" % c.version, ""] + ["[OK] %s" % s for s in stages]
    return "\n".join(lines) + "\n" + last


def workspace(base):
    """`app` depends on `geo` (a path), which depends on `units`."""
    fresh(base)
    write(base + "/app/manifest.freight", 'freight { name: "app", version: "0.1.0", dependencies { geo { path: "../geo", version: "^1.2" } } }')
    write(base + "/app/src/main.train", "board geo;\nboard geo.shapes;\n\ndepart {\n    say(shapes.square(geo.double(3)));\n}\n")
    write(base + "/geo/manifest.freight", 'freight { name: "geo", version: "1.4.0", dependencies { units { path: "../units" } } }')
    write(base + "/geo/src/lib.carriage", "carriage geo;\n\nboard units;\n\npub fn double(x: i64) -> i64 {\n    units.scale(x, 2)\n}\n")
    write(base + "/geo/src/shapes.carriage", "carriage geo.shapes;\n\npub fn square(x: i64) -> i64 {\n    x * x\n}\n")
    write(base + "/units/manifest.freight", 'freight { name: "units", version: "0.3.1" }')
    write(base + "/units/src/lib.carriage", "carriage units;\n\npub fn scale(x: i64, k: i64) -> i64 {\n    x * k\n}\n")


# ---------------------------------------------------------------- train


def check_basics(c):
    work = fresh(os.path.join(c.work, "basics"))
    code, out, err = c.run("train", ["version"], work)
    c.same("train version", (code, out), (0, "train %s\nLocomotive compiler %s\n" % (c.version, c.version)))
    code, out, err = c.run("train", ["help"], work)
    c.ok("train help", code == 0 and "USAGE:\n    train <COMMAND> [OPTIONS]\n" in out and "    depart  (run)        Build and run the project; " in out, out)
    code, out, err = c.run("train", ["frobnicate"], work)
    c.same("train: unknown command", (code, out, err), (64, "", "train: unknown command `frobnicate`\nRun `train help` for usage.\n"))
    code, out, err = c.run("train", ["depart"], work)
    c.ok("train depart outside a project", code == 2 and "no `manifest.freight` found in this directory or any parent" in err, (code, err))

    # One source file, outside any project (D-112).
    alone = fresh(os.path.join(c.work, "one file"))
    write(alone + "/hi.train", "#!/usr/bin/env train\nboard help;\ndepart { say(help.two()); }\n")
    write(alone + "/help.carriage", "carriage help;\npub fn two() -> i64 { 2 }\n")
    for args in (["run", "hi.train", "a b", "--release"], ["hi.train"], ["run", "-q", "--release", "hi.train"]):
        code, out, err = c.run("train", args, alone)
        c.same("train %s" % " ".join(args), (code, out, err), (0, "2\n", ""))
    c.same("train run FILE leaves nothing behind", sorted(os.listdir(alone)), ["help.carriage", "hi.train"])

    code, out, err = c.run("train", ["new", "demo"], work)
    c.same("train new", (code, out, err), (0, "Laid new track: `demo`\n\n    cd demo\n    train depart\n", ""))
    demo = os.path.join(work, "demo")
    # The scaffold is written with LF endings on every platform.
    for name, want in (("manifest.freight", MANIFEST % "demo"), ("src/main.train", MAIN), ("tests/basics.ticket", TICKET), (".gitignore", "/build/\n")):
        path = os.path.join(demo, name)
        c.same("train new: %s" % name, read(path) if os.path.isfile(path) else None, want.encode())
    code, out, err = c.run("train", ["new", "demo"], work)
    c.same("train new: existing directory", (code, out, err), (2, "", "train: `demo` already exists\n"))

    exe = os.path.join(demo, "build", "debug", "demo" + c.exe)
    code, out, err = c.run("train", ["depart"], demo)
    c.same("train depart", (code, out), (0, HELLO))
    c.ok("train depart: the executable is build/debug/demo%s" % c.exe, os.path.isfile(exe))
    # From a subdirectory: the project is found by walking up.
    code, out, err = c.run("train", ["run", "-q"], os.path.join(demo, "src"))
    c.same("train run from src/", (code, out, err), (0, HELLO, ""))

    stages = ["Starting locomotive", "Inspecting tracks", "Checking signals (types)", "Generating machine code", "Coupling carriages (linking)", "All signals green"]
    code, out, err = c.run("train", ["assemble"], demo)
    c.same("train assemble", (code, out, err), (0, "", banner(c, stages, "\nALL ABOARD!\nDeparture successful: %s [debug]\n\n" % c.native("build/debug/demo" + c.exe))))
    code, out, err = c.run(exe, [], demo)
    c.same("the built program runs on its own", (code, out, err), (0, HELLO, ""))
    code, out, err = c.run("train", ["build", "--release", "--professional"], demo)
    c.ok("train build --release --professional", code == 0 and err.endswith("Built %s [release]\n" % c.native("build/release/demo" + c.exe)), err)
    release = os.path.join(demo, "build", "release", "demo" + c.exe)
    code, out, err = c.run(release, [], demo) if os.path.isfile(release) else (-1, "", "no executable")
    c.same("the release program runs", (code, out, err), (0, HELLO, ""))
    code, out, err = c.run("train", ["assemble", "-q"], demo)
    c.same("train assemble -q", (code, out, err), (0, "", ""))
    code, out, err = c.run("train", ["depart", "--target", "riscv64-unknown-elf"], demo)
    host = "windows-x86_64" if c.win else None
    c.ok(
        "train depart --target: only the host",
        code == 2 and err.startswith("train: cross-compilation is not supported yet; the only available target is `") and (host is None or "`%s`" % host in err),
        (code, err),
    )

    code, out, err = c.run("train", ["inspect"], demo)
    c.same("train inspect", (code, out, err), (0, "", banner(c, stages[:3] + stages[5:], "")))
    code, out, err = c.run("train", ["test"], demo)
    c.same("train test", (code, out, err), (0, "", "Checking 1 test(s)\n\nticket tests/basics.ticket ... punched\n\nresult: 1 passed, 0 failed\n"))
    code, out, err = c.run("train", ["fmt", "--check"], demo)
    c.same("train fmt --check", (code, out, err), (0, "", "2 file(s) checked, 0 need formatting.\n"))
    code, out, err = c.run("train", ["lint"], demo)
    c.same("train lint", (code, out, err), (0, "", banner(c, stages[:3], "Inspector found nothing to report.\n")))

    code, out, err = c.run("train", ["doc"], demo)
    index = os.path.join(demo, "build", "doc", "index.html")
    c.ok("train doc", code == 0 and err.startswith("Documented 1 module(s) in ") and err.rstrip("\n").endswith(c.native("demo/build/doc/index.html")), (code, err))
    c.ok("train doc: index.html", os.path.isfile(index) and b"<html" in read(index) and b"demo" in read(index))

    code, out, err = c.run("train", ["clean"], demo)
    c.same("train clean", (code, out, err), (0, "Yard cleared.\n", ""))
    c.ok("train clean: build/ is gone", not os.path.exists(os.path.join(demo, "build")))

    started = fresh(os.path.join(work, "started"))
    code, out, err = c.run("train", ["init"], started)
    c.ok("train init", code == 0 and read(os.path.join(started, "manifest.freight")) == (MANIFEST % "started").encode() and os.path.isfile(os.path.join(started, "src", "main.train")), (code, out, err))
    code, out, err = c.run("train", ["depart", "-q"], started)
    c.same("train init: the project runs", (code, out, err), (0, HELLO, ""))


def check_failures(c):
    """Compile errors, panics and exit statuses."""
    work = fresh(os.path.join(c.work, "failures"))
    c.run("train", ["new", "demo"], work)
    demo = os.path.join(work, "demo")
    main = os.path.join(demo, "src", "main.train")
    write(main, 'depart {\n    let x: i64 = "a";\n}\n')
    code, out, err = c.run("train", ["inspect"], demo)
    want = banner(c, ["Starting locomotive"], "") + (
        "DERAILED [T0021]: type mismatch: expected `i64`, found `str`\n"
        "  --> ./src/main.train:2:18\n"
        " 1 | depart {\n"
        ' 2 |     let x: i64 = "a";\n'
        "   |                  ^^^\n"
        "   |                  this is `str`\n"
        "\nDeparture cancelled.\n1 error, 0 warnings.\n"
    )
    c.same("train inspect: a type error", (code, out, err.replace(".\\src\\main.train", "./src/main.train")), (1, "", want))
    code, out, err = c.run("train", ["inspect", "--message-format", "json"], demo)
    try:
        d = json.loads(err)
        shape = (d["code"], d["line"], d["column"], d["end_column"], d["severity"], d["message"], d["span"], d["file"].replace("\\", "/"))
    except (ValueError, KeyError) as problem:
        shape = "not the expected JSON (%s): %s" % (problem, err)
    c.same("train inspect --message-format json", (code, out, shape), (1, "", ("T0021", 2, 18, 21, "error", "type mismatch: expected `i64`, found `str`", {"end": 29, "start": 26}, "./src/main.train")))
    code, out, err = c.run("train", ["depart"], demo)
    c.ok("train depart: a program that does not compile", code == 1 and out == "" and "T0021" in err, (code, out, err))

    write(main, 'depart {\n    say("before");\n    assert(1 == 2);\n}\n')
    code, out, err = c.run("train", ["depart", "-q"], demo)
    c.ok("train depart: a panic gives status 101", code == 101 and out == "before\n" and err.startswith("train: panic: assertion failed at ") and err.endswith("main.train:3:5\n"), (code, out, err))
    write(main, "fn third(v: Vec<i64>) -> i64 {\n    v[3]\n}\n\ndepart {\n    let v: Vec<i64> = Vec.from([1, 2]);\n    say(third(v));\n}\n")
    code, out, err = c.run("train", ["depart", "-q", "--release"], demo)
    c.ok("train depart --release: an index out of bounds", code == 101 and out == "" and err.startswith("train: panic: index out of bounds"), (code, out, err))


def check_tickets(c):
    work = fresh(os.path.join(c.work, "tickets"))
    write(work + "/manifest.freight", 'freight { name: "tickets", version: "0.1.0" }')
    write(work + "/src/main.train", 'pub fn helper() -> i32 { 2 }\ndepart { say("hi"); }\n')
    write(work + "/src/util.carriage", "carriage util;\npub fn three() -> i32 { 3 }\n")
    write(
        work + "/tests/cases.ticket",
        "board util;\nfn helper() -> i32 { 2 }\nfn test_adds() { assert(helper() + 1 == util.three()); }\nfn test_breaks() { assert(helper() == 5); }\nfn test_hangs() { loop {} }\nfn test_with_arg(x: i32) { assert(x == x); }\ndepart { assert(false); }\n",
    )
    write(work + "/tests/deep/plain.ticket", "depart { assert(1 + 1 == 2); }\n")
    code, out, err = c.run("train", ["test", "--timeout", "2"], work)
    verdicts = [line.split(": exited")[0] for line in err.split("\n") if line.startswith(("ticket ", "result:", "Checking "))]
    c.same(
        "train test: verdicts",
        (code, out, verdicts),
        (
            1,
            "",
            [
                "Checking 4 test(s)",
                "ticket tests/cases.ticket::test_adds ... punched",
                "ticket tests/cases.ticket::test_breaks ... REJECTED",
                "ticket tests/cases.ticket::test_hangs ... REJECTED: timed out after 2s",
                "ticket tests/deep/plain.ticket ... punched",
                "result: 2 passed, 2 failed",
            ],
        ),
    )
    c.ok("train test: a failed assertion is reported with status 101", "test_breaks ... REJECTED: exited with 101" in err and "train: panic: assertion failed at " in err, err)
    code, out, err = c.run("train", ["test", "adds", "plain"], work)
    c.same("train test FILTER...", (code, out, err), (0, "", "Checking 2 test(s)\n\nticket tests/cases.ticket::test_adds ... punched\nticket tests/deep/plain.ticket ... punched\n\nresult: 2 passed, 0 failed, 2 filtered out\n"))
    code, out, err = c.run("train", ["test", "--release", "plain"], work)
    c.ok("train test --release", code == 0 and "result: 1 passed, 0 failed" in err, (code, err))
    code_none, _, err_none = c.run("train", ["test", "nothing-matches"], work)
    c.ok("train test: no ticket matches", code_none == 0 and "result: 0 passed, 0 failed" in err_none, (code_none, err_none))


def check_fmt_lint(c):
    work = fresh(os.path.join(c.work, "style"))
    c.run("train", ["new", "demo"], work)
    demo = os.path.join(work, "demo")
    main = os.path.join(demo, "src", "main.train")
    tidy = 'depart {\n    say("x");\n}\n'
    write(main, 'depart {\n  say( "x" );\n}\n')
    code, out, err = c.run("train", ["fmt", "--check"], demo)
    c.same("train fmt --check: a file to reformat", (code, out, err), (1, "", "would reformat src/main.train\n2 file(s) checked, 1 need formatting.\n"))
    code, out, err = c.run("train", ["fmt"], demo)
    c.same("train fmt", (code, out, err), (0, "", "formatted src/main.train\n2 file(s) checked, 1 reformatted.\n"))
    c.same("train fmt: the file", read(main), tidy.encode())
    # A formatted file with CRLF endings is left alone, byte for byte.
    write(main, tidy, "\r\n")
    code, out, err = c.run("train", ["fmt"], demo)
    c.same("train fmt: CRLF counts as formatted", (code, err, read(main)), (0, "2 file(s) checked, 0 reformatted.\n", tidy.replace("\n", "\r\n").encode()))
    code, out, err = c.run("train", ["depart", "-q"], demo)
    c.same("train depart: CRLF sources", (code, out, err), (0, "x\n", ""))

    write(main, 'depart {\n    let unused = 3;\n    say("x");\n}\n')
    stages = ["Starting locomotive", "Inspecting tracks", "Checking signals (types)"]
    report = (
        "CAUTION [L0001]: variable `unused` is never used\n"
        "  --> ./src/main.train:2:9\n"
        " 1 | depart {\n"
        " 2 |     let unused = 3;\n"
        "   |         ^^^^^^\n"
        "\nSuggested repair:\n\n    remove it, or rename it to `_unused` to keep it on purpose\n\n"
        "Inspector found 1 issue(s); `train repair` can fix 1.\n"
    )
    code, out, err = c.run("train", ["lint"], demo)
    c.same("train lint: a warning", (code, out, err.replace(".\\src\\main.train", "./src/main.train")), (0, "", banner(c, stages, report)))
    code, out, err = c.run("train", ["lint", "--strict"], demo)
    c.ok("train lint --strict", code == 1 and "CAUTION [L0001]" in err, (code, err))
    code, out, err = c.run("train", ["repair", "--dry-run"], demo)
    c.same("train repair --dry-run", (code, out, err), (0, "", "would repair src/main.train\nWould apply 1 repair(s) in 1 file(s).\n"))
    code, out, err = c.run("train", ["repair"], demo)
    c.same("train repair", (code, out, err), (0, "", "repaired src/main.train\nApplied 1 repair(s) in 1 file(s).\n"))
    c.same("train repair: the file", read(main), b'depart {\n    let _unused = 3;\n    say("x");\n}\n')


def check_dependencies(c):
    work = os.path.join(c.work, "deps")
    workspace(work)
    app = os.path.join(work, "app")
    code, out, err = c.run("train", ["depart", "-q"], app)
    c.same("path dependencies: train depart", (code, out, err), (0, "36\n", ""))
    lock = os.path.join(app, "freight.lock")
    locked = text(read(lock)) if os.path.isfile(lock) else ""
    c.ok("path dependencies: freight.lock", 'name = "geo"\nversion = "1.4.0"' in locked and 'name = "units"\nversion = "0.3.1"' in locked, locked)
    code, out, err = c.run("train", ["inspect", "--locked", "-q"], app)
    c.same("train inspect --locked", (code, out, err), (0, "", ""))
    write(app + "/manifest.freight", 'freight { name: "app", version: "0.1.0", dependencies { geo { path: "../geo", version: "^2" } } }')
    code, out, err = c.run("train", ["inspect", "-q"], app)
    c.ok("a version requirement that the dependency does not meet", code == 2 and "geo" in err and "^2" in err, (code, err))

    # The local Depot: publish, then depend on the package by version.
    depot = {"TRAIN_DEPOT": os.path.join(work, "depot")}
    units = os.path.join(work, "units")
    code, out, err = c.run("train", ["publish", "--local"], units, depot)
    c.ok("train publish --local", code == 0 and "units" in err and "0.3.1" in err, (code, out, err))
    code, out, err = c.run("train", ["publish", "--local"], units, depot)
    c.ok("train publish --local: twice", code == 2 and "already published" in err, (code, err))
    write(app + "/manifest.freight", 'freight { name: "app", version: "0.1.0", dependencies { units: "^0.3.0" } }')
    write(app + "/src/main.train", "board units;\n\ndepart {\n    say(units.scale(5, 3));\n}\n")
    code, out, err = c.run("train", ["depart", "-q"], app, depot)
    c.same("a Depot dependency: train depart", (code, out, err), (0, "15\n", ""))
    locked = text(read(lock)) if os.path.isfile(lock) else ""
    c.ok("a Depot dependency: freight.lock", 'name = "units"\nversion = "0.3.1"\nsource = "depot"' in locked, locked)

    # Credentials go below TRAIN_HOME.
    home = fresh(os.path.join(work, "home"))
    code, out, err = c.run("train", ["login", "trn_secret-token_123", "--registry", "http://127.0.0.1:9"], work, {"TRAIN_HOME": home})
    saved = os.path.join(home, "credentials")
    c.ok("train login", code == 0 and os.path.isfile(saved) and b"trn_secret-token_123" in read(saved), (code, out, err))
    if c.win and not c.wine:
        # One entry, not inherited: this user.
        listed = subprocess.run(["icacls", saved], capture_output=True, text=True).stdout
        c.ok("train login: only this user may read the file", listed.count(":(") == 1 and "(I)" not in listed, listed)

    # Railway, the standard library, is found beside the tools.
    lib = fresh(os.path.join(work, "lib"))
    write(lib + "/manifest.freight", 'freight { name: "lib", version: "0.1.0" }')
    write(lib + "/src/main.train", 'board railway.text;\n\ndepart {\n    say(text.repeat(String.from("ab"), 3));\n}\n')
    code, out, err = c.run("train", ["depart", "-q"], lib)
    c.same("Railway: train depart", (code, out, err), (0, "ababab\n", ""))
    code, out, err = c.run("train", ["depart", "-q", "--no-railway"], lib)
    c.ok("--no-railway rejects the board", code == 1 and "railway" in err, (code, err))


def check_places(c):
    """Directories with spaces, for the project and for the toolchain."""
    work = fresh(os.path.join(c.work, "odd places"))
    project = os.path.join(work, "my project")
    os.makedirs(project)
    # The directory's name is not a package name, so `init` picks one.
    code, out, err = c.run("train", ["init"], project)
    c.same("a project directory with a space: train init", (code, out, err), (0, "Initialised Train project `train-project`. Run `train depart` to start.\n", ""))
    code, out, err = c.run("train", ["depart", "-q"], project)
    c.same("a project directory with a space: train depart", (code, out, err), (0, HELLO, ""))
    code, out, err = c.run("train", ["test"], project)
    c.ok("a project directory with a space: train test", code == 0 and "result: 1 passed, 0 failed" in err, (code, err))
    code, out, err = c.run("train", ["speedtest", "--runs", "2"], project)
    shape = re.sub(r"[0-9]+\.[0-9]+ ms", "N ms", out)
    shape = re.sub(r"  +", " ", shape)
    c.same(
        "train speedtest",
        (code, shape),
        (0, "Speedometer: train-project [release]\n check (parse, types, ownership) N ms\n build (codegen, link) N ms\n run x2 min N ms, median N ms, mean N ms, max N ms\nWall-clock times on this machine, including process start-up.\n"),
    )

    # The toolchain itself in a directory with a space (as under
    # `C:\Users\First Last`): the tools find rt/, core/ and railway/ there.
    # An installed toolchain keeps them in ../lib/train, so all of it moves.
    tools = os.path.join(work, "tool chain", "bin")
    if os.path.isdir(os.path.join(c.bin, "..", "lib", "train")):
        shutil.copytree(os.path.join(c.bin, ".."), os.path.dirname(tools))
        tools = os.path.join(os.path.dirname(tools), os.path.basename(c.bin))
    else:
        shutil.copytree(c.bin, tools)
    moved = Checks(tools, c.wine, c.work)
    code, out, err = moved.run("train", ["depart", "-q"], project)
    c.same("a toolchain directory with a space: train depart", (code, out, err), (0, HELLO, ""))
    write(work + "/one file.train", 'depart {\n    say("spaced");\n}\n')
    code, out, err = moved.run("trainself", ["one file.train", "-o", "one file" + c.exe], work)
    ran = c.run(os.path.join(work, "one file" + c.exe), [], work) if code == 0 else (code, out, err)
    c.same("a toolchain directory with a space: trainself", ran, (0, "spaced\n", ""))
    shutil.rmtree(os.path.join(work, "tool chain"), ignore_errors=True)


def check_backends(c):
    work = fresh(os.path.join(c.work, "backends"))
    c.run("train", ["new", "demo"], work)
    demo = os.path.join(work, "demo")
    write(work + "/hi.train", 'depart {\n    say("hi");\n}\n')
    code, out, err = c.run("train", ["depart", "--backend", "gcc"], demo)
    c.same("train --backend: unknown", (code, out, err), (64, "", "train: --backend must be `clang` or `native`\nRun `train help` for usage.\n"))
    if c.win:
        # The native back end writes Linux ELF only; Windows builds use clang.
        code, out, err = c.run("train", ["depart", "--backend", "native"], demo)
        c.same("train --backend native on Windows", (code, out, err), (2, "", "train: `--backend native` produces Linux x86-64 executables only and this is another platform; use `--backend clang`\n"))
        code, out, err = c.run("train", ["depart", "-q"], demo, {"TRAIN_BACKEND": "native"})
        c.ok("TRAIN_BACKEND=native on Windows", code == 2 and "`--backend native` produces Linux x86-64 executables only" in err, (code, err))
        code, out, err = c.run("trainself", ["hi.train", "--backend", "native"], work)
        c.same("trainself --backend native on Windows", (code, out), (1, "trainself: `--backend native` produces Linux x86-64 executables only and this is another platform; use `--backend clang`\n"))
        code, out, err = c.run("train", ["depart", "-q", "--backend", "clang"], demo)
        c.same("train --backend clang on Windows", (code, out, err), (0, HELLO, ""))
    planted = os.path.join(demo, "clang.exe")
    if c.win and not c.wine:
        # cmd.exe would run a program of the project's own directory first.
        code, out, err = c.run("trainself", ["hi.train", "-o", "hi.exe"], work)
        c.same("a program to plant as clang.exe", (code, err), (0, ""))
        shutil.move(os.path.join(work, "hi.exe"), planted)
        code, out, err = c.run("train", ["depart", "-q"], demo, {"TRAIN_CLANG": None})
        c.same("a clang.exe in the project is not run", (code, out, err), (0, HELLO, ""))
    # No clang anywhere: PATH has only an empty directory (under Wine the
    # Windows PATH comes from WINEPATH, and `wine` itself needs PATH).
    empty = fresh(os.path.join(work, "empty"))
    without = {"TRAIN_CLANG": None, "WINEPATH": None} if c.wine else {"TRAIN_CLANG": None, "PATH": empty}
    default = "C:/Program Files/LLVM/bin/clang.exe"
    if c.win and not c.wine and os.path.isfile(default):
        c.skip("the tools without clang", "LLVM is installed at %s, where the tools look last" % default)
    elif c.win:
        code, out, err = c.run("train", ["depart", "-q"], demo, without)
        c.same(
            "train without clang",
            (code, out, err),
            (2, "", "train: clang not found: it turns the compiler's LLVM IR into an executable on this platform. Install LLVM so that `clang` is on PATH, or set TRAIN_CLANG to a clang\n"),
        )
        code, out, err = c.run("trainself", ["hi.train"], work, without)
        c.same(
            "trainself without clang",
            (code, out),
            (1, "trainself: clang not found: it turns the LLVM IR into an executable. Install LLVM so that `clang` is on PATH, set TRAIN_CLANG or pass --clang PATH (`--emit-ir` needs no clang)\n"),
        )
        c.ok("trainself without clang: nothing is left behind", not os.path.exists(os.path.join(work, "hi.exe")) and not os.path.exists(os.path.join(work, "hi.exe.ll")))
        code, out, err = c.run("trainself", ["hi.train", "--emit-ir", "-o", "hi.ll"], work, without)
        c.ok("trainself --emit-ir needs no clang", code == 0 and os.path.isfile(os.path.join(work, "hi.ll")), (code, out, err))
        code, out, err = c.run("train", ["inspect", "-q"], demo, without)
        c.same("train inspect needs no clang", (code, out, err), (0, "", ""))
    else:
        code, out, err = c.run("trainself", ["hi.train", "--backend", "clang"], work, without)
        c.same(
            "trainself without clang",
            (code, out),
            (1, "trainself: clang not found: it turns the LLVM IR into an executable. Install LLVM so that `clang` is on PATH, set TRAIN_CLANG or pass --clang PATH (`--emit-ir` needs no clang)\n"),
        )
        # A path is never a command: the shell must not read into it.
        odd = os.path.join(work, "it's $(touch ran) `touch ran`")
        os.makedirs(odd)
        out_file = os.path.join(odd, "hi")
        code, out, err = c.run("trainself", ["hi.train", "--backend", "clang", "-o", out_file], work)
        ran = c.run(out_file, [], work) if code == 0 else (code, out, err)
        c.same("trainself: a path with shell characters", ran, (0, "hi\n", ""))
        c.ok("trainself: a path runs no command", not os.path.exists(os.path.join(work, "ran")))


CALL_LIBRARY = """import ctypes, sys
lib = ctypes.CDLL(sys.argv[1])
lib.dot.argtypes = [ctypes.c_int32, ctypes.c_int64]
lib.dot.restype = ctypes.c_int64
lib.half.argtypes = [ctypes.c_double]
lib.half.restype = ctypes.c_double
lib.odd.argtypes = [ctypes.c_uint8]
lib.odd.restype = ctypes.c_bool
print(lib.dot(-3, 14), lib.half(5.0), lib.odd(255), lib.odd(4), hasattr(lib, "hidden"))
"""


def check_library(c):
    """`assemble --lib` (D-113): Python loads the library and calls it."""
    work = fresh(os.path.join(c.work, "library"))
    write(work + "/manifest.freight", 'freight { name: "c-kit", version: "0.1.0" }')
    write(
        work + "/src/lib.carriage",
        'carriage c_kit;\n\npub extern "C" fn dot(x: i32, y: i64) -> i64 { hidden(x as i64, y) }\n\npub fn hidden(x: i64, y: i64) -> i64 { x * y }\n\n'
        'pub extern "C" fn half(x: f64) -> f64 { x / 2.0 }\n\npub extern "C" fn odd(x: u8) -> bool { x % 2 == 1 }\n',
    )
    code, out, err = c.run("train", ["assemble", "--lib", "--release", "--professional"], work)
    name = "c_kit.dll" if c.win else "libc_kit.dylib" if sys.platform == "darwin" else "libc_kit.so"
    built = os.path.join(work, "build", "release", name)
    c.ok("train assemble --lib", code == 0 and os.path.isfile(built) and err.endswith("Built %s [release]\n" % c.native("build/release/" + name)), (code, out, err))
    header = os.path.join(work, "build", "release", "c_kit.h")
    c.ok("train assemble --lib: the C header", os.path.isfile(header) and b"int64_t dot(int32_t /* x */, int64_t /* y */);\n" in read(header).replace(b"\r\n", b"\n"))
    if c.wine:
        c.skip("a library called from Python", "there is no Windows Python under Wine")
        return
    done = subprocess.run([sys.executable, "-c", CALL_LIBRARY, built], capture_output=True, text=True)
    c.same("a library called from Python", (done.returncode, done.stdout, done.stderr), (0, "-42 2.5 True False False\n", ""))


BIND_HEADER = r"""#include <stddef.h>
typedef struct node { char tag; double weight; struct node *next; union { int whole; short half[2]; } in; } node;
typedef struct { unsigned a : 3; } Bits;
struct hidden;
enum level { LOW = 3, HIGH };
int abs(int value);
int format(char *to, size_t size, const char *match, ...);
void qsort(void *base, size_t n, size_t size, int (*order)(const void *, const void *));
int uses(struct hidden *h, const node *const *list, const Bits *bits);
node by_value(node n);
int flags(Bits bits);
static int here(void) { return 1; }
"""

BIND_TEXT = r"""pub extern "C" struct node {
    pub tag: u8,
    pub weight: f64,
    pub next: Ptr<node>,
    pub in_: node_in,
}

pub extern "C" struct Bits {}   // Train cannot repeat its layout

pub extern "C" struct hidden {}

pub extern "C" union node_in {
    pub whole: i32,
    pub half: [i16; 2],
}

pub fn LOW() -> i32 { 3 }
pub fn HIGH() -> i32 { 4 }

pub unsafe extern "C" fn abs(value: i32) -> i32;
pub unsafe extern "C" fn format(to: Ptr<u8>, size: u64, match_: Ptr<u8>, ...) -> i32;
pub unsafe extern "C" fn qsort(base: Ptr<u8>, n: u64, size: u64, order: fn(Ptr<u8>, Ptr<u8>) -> i32);
pub unsafe extern "C" fn uses(h: Ptr<hidden>, list: Ptr<Ptr<node>>, bits: Ptr<Bits>) -> i32;
pub unsafe extern "C" fn by_value(n: node) -> node;
// flags: Train cannot repeat the layout of `Bits`
// here: defined in the header, so no library has it
"""

BIND_MAIN = r"""board c_side;

depart {
    say(unsafe("abs of a small number") { c_side.abs(-4) } + c_side.HIGH());
    let p: Ptr<c_side.node> = Ptr.alloc(2);
    say(p.offset(1).addr() - p.addr());
    say(unsafe("a zeroed node") { p.read() }.in_.half[1]);
}
"""


def check_bind(c):
    """`train bind`: the carriage it writes for a C header, and a program that uses it."""
    if c.wine:
        c.skip("train bind", "clang is not run under Wine")
        return
    work = fresh(os.path.join(c.work, "bind"))
    write(work + "/c-side.h", BIND_HEADER)
    code, out, err = c.run("train", ["bind", "c-side.h", "--", "-DUNUSED"], work)
    c.same("train bind", (code, err, out.split("\n")[0]), (0, "", "carriage c_side;"))
    c.same("train bind: declarations", out[out.find("pub "):], BIND_TEXT)
    write(work + "/c_side.carriage", out)
    write(work + "/main.train", BIND_MAIN)
    c.same("train bind: a program that uses the carriage", c.run("train", ["run", "-q", "main.train"], work), (0, "8\n32\n0\n", ""))
    write(work + "/odd.h", "enum { LENGTH = sizeof(TEXT) };\n")
    code, out, err = c.run("train", ["bind", "odd.h", "--", '-DTEXT="a %PATH% \\"b\\""'], work)
    c.ok("train bind: an option that cmd.exe would change", code == 0 and "pub fn LENGTH() -> i32 { 13 }" in out, (code, out, err))
    write(work + "/broken.h", "int f(;\n")
    code, out, err = c.run("train", ["bind", "broken.h"], work)
    c.ok("train bind: a header with an error", code == 2 and out == "" and "clang cannot read `broken.h`" in err, (code, out, err))
    c.same("train bind: no such file", c.run("train", ["bind", "none.h"], work), (2, "", "train: cannot read `none.h`\n"))
    c.ok("train bind: usage", c.run("train", ["bind"], work)[0] == 64)


def check_by_value(c):
    """C functions that take and return structs by value (tests/c-by-value, D-121)."""
    if c.wine:
        c.skip("structs by value", "clang is not run under Wine")
        return
    work = fresh(os.path.join(c.work, "by value"))
    source = os.path.join(ROOT, "tests", "c-by-value")
    want = read(os.path.join(source, "main.out")).decode().replace("\r\n", "\n")
    shutil.copy(os.path.join(source, "main.train"), work)
    clang = os.environ.get("TRAIN_CLANG", "clang")
    for level in ("-O0", "-O2"):
        done = subprocess.run([clang, level, "-c", os.path.join(source, "shapes.c"), "-o", os.path.join(work, "shapes.o")], capture_output=True, text=True)
        code, out, err = c.run("trainself", ["main.train", "-o", "shapes" + c.exe, "--link", "shapes.o"], work)
        c.same("structs by value, C at " + level, c.run(os.path.join(work, "shapes" + c.exe), [], work) if code == 0 else (code, out, err + done.stderr), (0, want, ""))
    c.same("structs by value: nothing is left behind", sorted(os.listdir(work)), sorted(["main.train", "shapes.o", "shapes" + c.exe]))
    code, out, err = c.run("trainself", ["main.train", "-o", "native", "--backend", "native"], work)
    c.ok("structs by value: the native back end refuses", code != 0 and "--backend clang" in out + err and not os.path.exists(work + "/native"), (code, out, err))
    # The tool links on its own: `lldiv` returns a struct of two `long long`.
    write(work + "/div.train", 'extern "C" struct Div { quot: i64, rem: i64 }\nunsafe extern "C" fn lldiv(a: i64, b: i64) -> Div;\n\ndepart {\n    let d = unsafe("b is not 0") { lldiv(-17, 5) };\n    say("{d.quot} {d.rem}");\n}\n')
    c.same("structs by value: train run", c.run("train", ["run", "-q", "div.train"], work), (0, "-3 -2\n", ""))


def check_names(c):
    """Files, folders and arguments whose names are not ASCII."""
    if c.wine:
        c.skip("names outside ASCII", "clang is not run under Wine")
        return
    work = fresh(os.path.join(c.work, "größe 日本"))
    write(work + "/übung.train", "board teile;\ndepart { say(teile.zahl()); }\n")
    write(work + "/teile.carriage", "carriage teile;\npub fn zahl() -> i32 { 7 }\n")
    c.same("names: train run", c.run("train", ["run", "-q", "übung.train"], work), (0, "7\n", ""))
    c.same("names: trainfmt", c.run("trainfmt", ["--check", work + "/teile.carriage"], c.work)[0], 0)
    c.same("names: trainlint", c.run("trainlint", [work + "/übung.train"], c.work)[0], 0)
    out = c.native(work + "/fertig ü" + c.exe)
    c.same("names: trainself", c.run("trainself", [work + "/übung.train", "-o", out], c.work)[0], 0)
    c.ok("names: the executable", os.path.isfile(out))


def check_debug(c):
    work = os.path.join(c.work, "debug")
    workspace(work)
    app = os.path.join(work, "app")
    exe = c.native("build/debug/app" + c.exe)
    if c.win:
        # cmd.exe's `echo` shows the command line as the tool wrote it: plain
        # words as they are, the others quoted.
        code, out, err = c.run("train", ["debug", "-q", "--debugger", "cmd /c echo DBG", "arg1", "arg two"], app)
        c.ok("train debug --debugger", code == 0 and out.startswith("DBG ") and out.endswith(exe + ' arg1 "arg two"\n'), (code, out, err))
    else:
        code, out, err = c.run("train", ["debug", "-q", "--debugger", "echo DBG", "arg1", "arg two"], app)
        c.ok("train debug --debugger", code == 0 and out.startswith("DBG ") and out.endswith(exe + " arg1 arg two\n"), (code, out, err))
    code, out, err = c.run("train", ["debug", "--debugger", "train-no-such-debugger-xyz"], app)
    why = "program not found" if c.win else "No such file or directory (os error 2)"
    c.ok("train debug: a debugger that does not exist", code == 2 and "could not start `train-no-such-debugger-xyz`: " + why in err, (code, err))
    code, out, err = c.run("train", ["debug", "--debugger", "./missing/dbg"], app)
    why = "The system cannot find the path specified. (os error 3)" if c.win else "No such file or directory (os error 2)"
    c.ok("train debug: a debugger path that does not exist", code == 2 and "could not start `./missing/dbg`: " + why in err, (code, err))
    built = os.path.join(app, "build", "debug", "app" + c.exe)
    c.ok("train debug: the program is built", os.path.isfile(built))


def check_repl(c):
    work = fresh(os.path.join(c.work, "repl"))
    tmp = fresh(os.path.join(work, "tmp"))
    env = {"TMPDIR": tmp, "TEMP": tmp, "TMP": tmp}
    session = b'let x = 20\nx + 22\nfn sq(n: i64) -> i64 {\n    n * n\n}\nsq(x)\nsay("hi {x}")\n'
    code, out, err = c.run("train", ["repl"], work, env, stdin=session)
    c.same("train repl", (code, out.split("\n")[:3]), (0, ["42", "400", "hi 20"]))
    code, out, err = c.run("train", ["repl"], work, env, stdin=session.replace(b"\n", b"\r\n"))
    c.same("train repl: CRLF input", (code, out.split("\n")[:3]), (0, ["42", "400", "hi 20"]))
    syntax = b'function twice(n: i64): i64 { n * 2 }\nfunc four(n i64) i64 { twice(twice(n)) }\ni64 add(i64 x) { x + 1 }\ndef ident(n: i64) -> i64 { n }\nvar v: i64 = 1\nv++\nv--\nfour(v)\nadd(ident(v))\nlet function = 4\nfunction + 1\n'
    code, out, err = c.run("train", ["repl"], work, env, stdin=syntax)
    c.same("train repl: alternative syntax", (code, out.split("\n")[:3], err), (0, ["4", "2", "5"], ""))
    compact = b'sum :: proc(a, b: i64) -> i64 { a + b }\nx := sum(2, 3)\nx\nx++\nx\nlet proc = 7\nproc + 1\n'
    code, out, err = c.run("train", ["repl"], work, env, stdin=compact)
    c.same("train repl: compact syntax", (code, out.split("\n")[:3], err), (0, ["5", "6", "8"], ""))
    c.ok("train repl: the work directory is removed", os.listdir(tmp) == [], os.listdir(tmp))


# ---------------------------------------------------------------- trainself


def check_trainself(c):
    work = fresh(os.path.join(c.work, "compiler"))
    write(work + "/hi.train", 'depart {\n    say("hi");\n}\n')
    code, out, err = c.run("trainself", ["hi.train"], work)
    built = os.path.join(work, "hi" + c.exe)
    c.ok("trainself FILE writes FILE%s beside it" % c.exe, code == 0 and os.path.isfile(built), (code, out, err))
    c.ok("trainself: the IR file is removed", not os.path.exists(built + ".ll"))
    c.same("trainself: the program", c.run(built, [], work) if os.path.isfile(built) else None, (0, "hi\n", ""))
    code, out, err = c.run("trainself", ["hi.train", "--emit-ir", "-o", "hi.ll"], work)
    ir = text(read(work + "/hi.ll")) if os.path.isfile(work + "/hi.ll") else ""
    c.ok("trainself --emit-ir", code == 0 and "define " in ir and "@main" in ir, (code, out, err))
    c.ok("trainself --emit-ir: LF line endings", os.path.isfile(work + "/hi.ll") and b"\r" not in read(work + "/hi.ll"))
    code, out, err = c.run("trainself", ["hi.train", "-g", "--keep-ir", "-o", "dbg" + c.exe], work)
    kept = text(read(work + "/dbg%s.ll" % c.exe)) if os.path.isfile(work + "/dbg%s.ll" % c.exe) else ""
    flag = '!"CodeView", i32 1' if c.win else '!"Dwarf Version"'
    c.ok("trainself -g: %s" % ("CodeView" if c.win else "DWARF"), code == 0 and flag in kept and "!DILocation" in kept, (code, out, err))
    c.same("trainself -g: the program", c.run(os.path.join(work, "dbg" + c.exe), [], work) if code == 0 else None, (0, "hi\n", ""))
    write(work + "/bad.train", 'depart {\n    let x: i64 = "a";\n}\n')
    code, out, err = c.run("trainself", ["bad.train", "--check"], work)
    c.same(
        "trainself --check: a type error",
        (code, out, err),
        (1, "", 'error [T0021]: type mismatch: expected `i64`, found `str`\n  --> bad.train:2:18\n 1 | depart {\n 2 |     let x: i64 = "a";\n   |                  ^^^\n   |                  this is `str`\n\n'),
    )
    code, out, err = c.run("trainself", ["missing.train"], work)
    c.ok("trainself: a missing file", code == 1 and err.startswith("error [T0032]: cannot read `missing.train`\n"), (code, out, err))
    write(work + "/crlf.train", 'depart {\n    say("a\nb");\n    say("crlf");\n}\n'.replace('"a\nb"', '"a b"'), "\r\n")
    code, out, err = c.run("trainself", ["crlf.train", "-o", "crlf" + c.exe], work)
    c.same("trainself: a CRLF source", c.run(os.path.join(work, "crlf" + c.exe), [], work) if code == 0 else (code, out, err), (0, "a b\ncrlf\n", ""))
    # `say` ends a line with LF on Windows too, as in programs built by trainc.
    write(work + "/lines.train", 'depart {\n    say("one");\n    say("two");\n}\n')
    code, out, err = c.run("trainself", ["lines.train", "-o", "lines" + c.exe], work)
    raw = c.run(os.path.join(work, "lines" + c.exe), [], work, raw=True) if code == 0 else (code, out, err)
    c.same("a program's line endings", raw, (0, b"one\ntwo\n", b""))


# ---------------------------------------------------------------- trainfmt, trainlint


def check_trainfmt(c):
    work = fresh(os.path.join(c.work, "trainfmt"))
    tidy = 'depart {\n    say("x");\n}\n'
    write(work + "/a.train", 'depart {\n  say( "x" );\n}\n')
    write(work + "/sub/b.carriage", "carriage b;\npub fn f() -> i64 {\n        1\n}\n")
    code, out, err = c.run("trainfmt", ["--check", "a.train", "sub"], work)
    c.same("trainfmt --check", (code, out, err.replace("\\", "/")), (1, "", "would reformat a.train\nwould reformat sub/b.carriage\n2 file(s) checked, 2 need formatting.\n"))
    code, out, err = c.run("trainfmt", ["a.train", "sub"], work)
    c.same("trainfmt", (code, out, err.replace("\\", "/")), (0, "", "formatted a.train\nformatted sub/b.carriage\n2 file(s) checked, 2 reformatted.\n"))
    c.same("trainfmt: the files", (read(work + "/a.train"), read(work + "/sub/b.carriage")), (tidy.encode(), b"carriage b;\npub fn f() -> i64 {\n    1\n}\n"))
    write(work + "/c.train", 'depart {\n  say( "x" );\n}\n', "\r\n")
    code, out, err = c.run("trainfmt", ["--out", "c.out", "c.train"], work)
    c.ok("trainfmt --out", code == 0 and os.path.isfile(work + "/c.out") and read(work + "/c.out").replace(b"\r\n", b"\n") == tidy.encode(), (code, out, err))
    # Round-trip compact declarations, short bindings and prior contextual
    # syntax through the actual installed formatter and compiler.
    write(work + "/compact.train", """sum :: proc(a,b:i64)->i64 {a+b}
depart {
x:=sum(2,3);
if true {say("block");}
x++;
say(x);
let proc=7;
say(proc);
}
""")
    code, out, err = c.run("trainfmt", ["compact.train"], work)
    c.ok("trainfmt: compact format", code == 0, (code, out, err))
    code, out, err = c.run("trainfmt", ["--check", "compact.train"], work)
    c.ok("trainfmt: compact idempotent", code == 0, (code, out, err))
    code, out, err = c.run("trainself", ["compact.train", "-o", "compact" + c.exe], work)
    c.same("trainfmt: compact semantics", c.run(os.path.join(work, "compact" + c.exe), [], work) if code == 0 else (code, out, err), (0, "block\n6\n7\n", ""))
    code, out, err = c.run("trainfmt", ["missing.train"], work)
    c.ok("trainfmt: a missing file", code == 2 and "missing.train" in err, (code, out, err))


def check_trainlint(c):
    work = fresh(os.path.join(c.work, "trainlint"))
    write(work + "/a.train", 'depart {\n    let unused = 3;\n    say("x");\n}\n')
    want = "warning[L0001]: variable `unused` is never used\n  --> a.train:2:9 (17..23)\n  = help: remove it, or rename it to `_unused` to keep it on purpose\n  = fix: 17..23 => \"_unused\"\n"
    code, out, err = c.run("trainlint", ["a.train"], work)
    c.ok("trainlint", code == 0 and out.startswith(want), (code, out, err))
    code, out, err = c.run("trainlint", ["--strict", "a.train"], work)
    c.ok("trainlint --strict", code == 1 and out.startswith(want), (code, out, err))
    write(work + "/list.txt", "a.train\n", "\r\n" if c.win else "\n")
    code, out, err = c.run("trainlint", ["--quiet", "--list", "list.txt"], work)
    c.ok("trainlint --list", code == 0 and out.startswith(want), (code, out, err))
    code, out, err = c.run("trainlint", ["missing.train"], work)
    c.ok("trainlint: a missing file", code == 1 and "error: missing.train" in out, (code, out, err))


# ---------------------------------------------------------------- trainlsp


def frame(message):
    body = json.dumps(message).encode()
    return b"Content-Length: %d\r\n\r\n" % len(body) + body


def unframe(data):
    """The JSON-RPC messages in DATA, or None when the framing is not exact."""
    messages = []
    at = 0
    while at < len(data):
        end = data.find(b"\r\n\r\n", at)
        if end < 0 or not data[at:end].startswith(b"Content-Length: "):
            return None
        try:
            size = int(data[at + 16 : end])
            messages.append(json.loads(data[end + 4 : end + 4 + size]))
        except ValueError:
            return None
        at = end + 4 + size
    return messages


def check_trainlsp(c):
    work = fresh(os.path.join(c.work, "lsp"))
    path = os.path.join(work, "doc.train")
    uri = "file:///" + path.replace("\\", "/").lstrip("/")
    if c.wine:
        uri = "file:///Z:/" + path.lstrip("/")
    source = 'depart {\n    let x: i64 = "a";\n  say( "x" );\n}\n'
    write(path, source)
    session = b"".join(
        frame(m)
        for m in (
            {"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}},
            {"jsonrpc": "2.0", "method": "initialized", "params": {}},
            {"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": uri, "languageId": "train", "version": 1, "text": source}}},
            {"jsonrpc": "2.0", "id": 2, "method": "textDocument/formatting", "params": {"textDocument": {"uri": uri}, "options": {"tabSize": 4, "insertSpaces": True}}},
            {"jsonrpc": "2.0", "id": 3, "method": "textDocument/documentSymbol", "params": {"textDocument": {"uri": uri}}},
            {"jsonrpc": "2.0", "id": 4, "method": "shutdown"},
            {"jsonrpc": "2.0", "method": "exit"},
        )
    )
    code, out, err = c.run("trainlsp", [], work, stdin=session, raw=True)
    messages = unframe(out)
    if not c.ok("trainlsp: exits with 0 and frames every message exactly", code == 0 and messages is not None, (code, out[:400], err[:400])):
        return
    by_id = {m["id"]: m for m in messages if "id" in m}
    started = by_id.get(1, {}).get("result", {})
    caps = started.get("capabilities", {})
    c.ok("trainlsp initialize", caps.get("documentFormattingProvider") is True and caps.get("hoverProvider") is True and caps.get("definitionProvider") is True, started)
    c.same("trainlsp initialize: serverInfo", started.get("serverInfo", {}).get("version"), c.version)
    found = [m for m in messages if m.get("method") == "textDocument/publishDiagnostics"]
    first = found[0]["params"] if found else {}
    diagnostics = first.get("diagnostics", [])
    c.ok(
        "trainlsp diagnostics on open",
        first.get("uri") == uri and len(diagnostics) == 1 and diagnostics[0].get("code") == "T0021" and diagnostics[0].get("range", {}).get("start") == {"line": 1, "character": 17},
        found,
    )
    edits = by_id.get(2, {}).get("result")
    c.ok("trainlsp formatting", isinstance(edits, list) and len(edits) == 1 and edits[0].get("newText") == 'depart {\n    let x: i64 = "a";\n    say("x");\n}\n', by_id.get(2))
    c.ok("trainlsp documentSymbol", isinstance(by_id.get(3, {}).get("result"), list), by_id.get(3))
    c.ok("trainlsp shutdown", 4 in by_id and by_id[4].get("result", 0) is None, by_id.get(4))
    if not c.wine:
        check_watch(c, work, uri)


def check_watch(c, work, uri):
    """The editor is asked to report files that change on disk, and a report brings new diagnostics."""
    write(work + "/part.carriage", "carriage part;\npub fn f() -> i32 { 1 }\n")
    server = subprocess.Popen(c.command(c.tool("trainlsp"), []), cwd=work, env=c.env, stdin=subprocess.PIPE, stdout=subprocess.PIPE)
    stop = threading.Timer(60, server.kill)
    stop.start()

    def tell(method, params, **more):
        server.stdin.write(frame({"jsonrpc": "2.0", "method": method, "params": params, **more}))
        server.stdin.flush()

    def wait(wanted):
        while True:
            head = server.stdout.readline()
            if not head:
                return None
            server.stdout.readline()
            message = json.loads(server.stdout.read(int(head.split(b":")[1])))
            if wanted(message):
                return message

    def codes():
        found = wait(lambda m: m.get("method") == "textDocument/publishDiagnostics" and m["params"]["uri"] == uri)
        return found and [d["code"] for d in found["params"]["diagnostics"]]

    tell("initialize", {"capabilities": {"workspace": {"didChangeWatchedFiles": {"dynamicRegistration": True}}}}, id=1)
    tell("initialized", {})
    asked = wait(lambda m: m.get("method") == "client/registerCapability")
    c.ok("trainlsp asks for changes on disk", asked and asked["params"]["registrations"][0]["method"] == "workspace/didChangeWatchedFiles", asked)
    server.stdin.write(frame({"jsonrpc": "2.0", "id": "watch", "result": None}))
    tell("textDocument/didOpen", {"textDocument": {"uri": uri, "text": "board part;\ndepart { say(part.f()); }\n"}})
    before = codes()
    write(work + "/part.carriage", "carriage part;\npub fn g() -> i32 { 1 }\n")
    tell("workspace/didChangeWatchedFiles", {"changes": []})
    after = codes()
    c.ok("trainlsp: a file changed on disk", before == [] and bool(after), (before, after))
    tell("shutdown", None, id=2)
    last = wait(lambda m: "id" in m)
    c.ok("trainlsp: the editor's answer is not answered", last and last["id"] == 2, last)
    tell("exit", None)
    server.stdin.close()
    server.wait()
    stop.cancel()


# ---------------------------------------------------------------- cases


def one_case(c, work, case):
    """Build and run one run-pass or run-fail case; a failure message or None."""
    name = case.split("/", 1)[1]
    base = os.path.join(ROOT, "tests", case)
    if os.path.isdir(base):
        base = os.path.join(base, "main")
    source = base + ".train"
    exe = os.path.join(work, "case_" + name + c.exe)
    code, out, err = c.run("trainself", [source, "-o", os.path.basename(exe)], work)
    if code != 0:
        return "%s: trainself could not build it: %s%s" % (case, out[-300:], err[-300:])
    code, out, err = c.run(exe, [], work)
    if case.startswith("run-pass/"):
        if code != 0 or out != text(read(base + ".out")):
            return "%s: output or exit status differs (exit %d)" % (case, code)
        return None
    with open(source, encoding="utf-8") as handle:
        found = re.match(r"// panic:\s*(.*)", handle.readline())
    want = "train: panic: " + (found.group(1).rstrip() if found else "")
    first = err.split("\n")[0]
    if code != 101 or want not in first:
        return "%s: panic behaviour differs (exit %d): %s" % (case, code, first)
    return None


def check_cases(c, jobs):
    work = fresh(os.path.join(c.work, "cases"))
    with open(os.path.join(ROOT, "tests", "parity-baseline.txt"), encoding="utf-8") as handle:
        cases = [line.strip() for line in handle if line.startswith(("run-pass/", "run-fail/"))]
    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
        for case, failure in zip(cases, pool.map(lambda case: one_case(c, work, case), cases)):
            c.ok(case, failure is None, failure or "")
    # The runtime check program and its leak statistics.
    rt = os.path.join(ROOT, "selfhost", "rt")
    exe = os.path.join(work, "rt_check" + c.exe)
    code, out, err = c.run("trainself", [os.path.join(rt, "check.train"), "-o", os.path.basename(exe)], work)
    if not c.ok("selfhost/rt/check.train builds", code == 0, out + err):
        return
    strip = lambda s: re.sub(r" high strings=[0-9]* vecs=[0-9]*", "", s)
    code, out, err = c.run(exe, [], work)
    c.same("check.train: exit status", code, 101)
    c.ok("check.train: standard output", out == text(read(os.path.join(rt, "check.out"))))
    c.same("check.train: standard error", strip(err), strip(text(read(os.path.join(rt, "check.err")))))
    code, out, err = c.run(exe, [], work, {"TRAIN_STATS": "1"})
    c.ok("check.train: TRAIN_STATS reports no leaks", "live strings=0 vecs=0 boxes=0" in err, err)


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("bin", metavar="BIN", help="the directory holding train, trainself, trainfmt, trainlint, trainlsp and rt/")
    parser.add_argument("--wine", action="store_true", help="BIN holds Windows executables; run them under Wine")
    parser.add_argument("--cases", action="store_true", help="also build and run the run-pass and run-fail cases")
    parser.add_argument("--only-cases", action="store_true", help="only the run-pass and run-fail cases")
    parser.add_argument("--jobs", type=int, default=min(4, os.cpu_count() or 1), help="cases built at once (default %(default)s)")
    parser.add_argument("--work", metavar="DIR", help="work in DIR (kept) instead of a temporary directory")
    args = parser.parse_args()
    # Failure details quote tool output, which a Windows console code page
    # may not be able to show.
    for stream in (sys.stdout, sys.stderr):
        if hasattr(stream, "reconfigure"):
            stream.reconfigure(errors="backslashreplace")
    work = os.path.abspath(args.work) if args.work else tempfile.mkdtemp(prefix="train-tool-check-")
    os.makedirs(work, exist_ok=True)
    c = Checks(args.bin, args.wine, work)
    for name in ("train", "trainself", "trainfmt", "trainlint", "trainlsp"):
        if not os.path.isfile(c.tool(name)):
            sys.exit("trainself_tool_check: no %s in %s" % (name + c.exe, c.bin))
    groups = [check_basics, check_failures, check_tickets, check_fmt_lint, check_dependencies, check_places, check_backends, check_library, check_bind, check_by_value, check_names, check_debug, check_repl, check_trainself, check_trainfmt, check_trainlint, check_trainlsp]
    if args.only_cases:
        groups = []
    try:
        for group in groups:
            try:
                group(c)
            except Exception as problem:  # a check that cannot even run has failed
                c.ok("%s: %s: %s" % (group.__name__, type(problem).__name__, problem), False)
        if args.cases or args.only_cases:
            check_cases(c, max(1, args.jobs))
    finally:
        if not args.work:
            shutil.rmtree(work, ignore_errors=True)
    for line in c.skipped:
        print("skipped: %s" % line)
    kind = "windows (wine)" if c.wine else ("windows" if c.win else sys.platform)
    print("tool check [%s]: %d passed, %d failed" % (kind, c.passed, c.failed))
    sys.exit(1 if c.failed else 0)


if __name__ == "__main__":
    main()
