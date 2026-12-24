#!/usr/bin/env python3
"""Run the programs under tests/ with the Train-written compiler. No Rust.

    python3 scripts/trainself_suite.py TRAINSELF [--backend clang|native]
        [--tool memcheck|helgrind|drd] [--jobs N] [--match TEXT]

TRAINSELF is an installed `trainself`, for example the one that
`scripts/trainself_bootstrap.py --install DIR` puts in DIR.

Without --tool:
  run-pass      must build, exit 0, print the case's `.out` file and own
                nothing at the end: the runtime's count of live Strings, Vecs
                and boxes (TRAIN_STATS) must be 0
  run-fail      must build, exit 101 and print `train: panic: ` and the text
                in the first line; two tasks may race for the panic, but the
                text must be the expected one in any case
  compile-fail  must be refused with exactly the codes in the first line, in
                that order (this does not depend on the back end, so it is
                run for the clang back end only)

The cases in tests/modes/<switch>/ are run in the same way, with --<switch>.

With --tool memcheck (Linux, needs valgrind) the built run-pass programs must
have no invalid access, no uninitialised read and no lost block, and the run-fail
programs no invalid access (a panic ends the process at once, so what is live
then is not a leak). The tables of the runtime itself stay allocated until the end;
what hangs from them is covered by the live counts. With helgrind or drd every run-pass program that uses tasks or
signals must have no data race. The tool must first find the fault in a C
program made to have one, so a Valgrind that does not work here is an error,
not a pass.

Prints each failure and a summary; the exit status is 1 when anything failed
or no case was found.
"""
import argparse
import concurrent.futures
import os
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EXE = ".exe" if os.name == "nt" else ""
SUPPRESSIONS = os.path.join(ROOT, "scripts", "valgrind-glibc.supp")

OVERRUN = """#include <stdlib.h>
int main(void) { char *p = malloc(4); p[4] = 1; return 0; }
"""
RACE = """#include <pthread.h>
long n;
void *f(void *a) { for (int i = 0; i < 1000; i++) n++; return a; }
int main(void) { pthread_t t; pthread_create(&t, 0, f, 0); f(0); pthread_join(t, 0); return 0; }
"""


def cases(kind):
    """The cases of a kind as (kind, path, compiler switches)."""
    folders = [(os.path.join(ROOT, "tests", kind), [])]
    for mode in ("unstable-raw", "no-core"):
        folders.append((os.path.join(ROOT, "tests", "modes", mode, kind), ["--" + mode]))
    for folder, switches in folders:
        for name in sorted(os.listdir(folder)) if os.path.isdir(folder) else []:
            path = os.path.join(folder, name)
            if os.path.isdir(path):
                path = os.path.join(path, "main.train")
            if path.endswith(".train") and os.path.isfile(path):
                yield kind, path, switches


def read(path):
    with open(path, encoding="utf-8", newline="") as f:
        return f.read().replace("\r\n", "\n")


def first_line(path, key):
    line = read(path).split("\n", 1)[0]
    if not line.startswith("// " + key):
        raise ValueError(f"the first line must be `// {key} ...`")
    return line[len("// " + key):].strip()


def text(raw):
    return raw.decode("utf-8", "replace").replace("\r\n", "\n")


def big_stack():
    """The compiler is recursive; give it and the programs the largest stack."""
    if os.name != "nt":
        import resource

        _, hard = resource.getrlimit(resource.RLIMIT_STACK)
        try:
            resource.setrlimit(resource.RLIMIT_STACK, (hard, hard))
        except (ValueError, OSError):
            pass


def run(cmd, cwd=None, seconds=120):
    # glibc gives a new thread the stack of one that ended. DRD does not see
    # that hand-over and reports the new thread's first read of its thread
    # pointer (`mov %fs:0`) as a race, so the reuse is turned off.
    env = dict(os.environ, GLIBC_TUNABLES="glibc.pthread.stack_cache_size=0", TRAIN_STATS="1")
    try:
        done = subprocess.run(
            cmd, cwd=cwd, env=env, stdin=subprocess.DEVNULL, capture_output=True, timeout=seconds
        )
    except subprocess.TimeoutExpired:
        return None, "", f"no end after {seconds} s"
    return done.returncode, text(done.stdout), text(done.stderr)


def tool_command(which, leaks):
    # Without fair scheduling a thread that polls (`cancelled()`, or a second
    # panic waiting for the first to end the process) can keep the thread it
    # waits for from ever running.
    command = ["valgrind", f"--tool={which}", "--error-exitcode=99", "-q", "--fair-sched=yes"]
    if which != "memcheck":
        return command + ["--suppressions=" + SUPPRESSIONS]
    return command + [
        "--track-origins=yes",
        "--leak-check=" + ("full" if leaks else "no"),
        "--errors-for-leak-kinds=definite,indirect,possible",
    ]


def control(which, work):
    """Stop unless the tool finds the fault in a faulty C program."""
    source, exe = os.path.join(work, "control.c"), os.path.join(work, "control")
    with open(source, "w") as f:
        f.write(OVERRUN if which == "memcheck" else RACE)
    compiler = os.environ.get("CC") or shutil.which("cc") or shutil.which("clang")
    if not compiler or not shutil.which("valgrind"):
        sys.exit("--tool needs valgrind and a C compiler (for its control program)")
    subprocess.run([compiler, "-O0", "-g", "-pthread", source, "-o", exe], check=True)
    code, _, err = run(tool_command(which, True) + [exe])
    if code != 99:
        sys.exit(f"{which} does not work here: it did not find a known fault\n{err[:1500]}")


def check(args, work, number, kind, path, switches):
    """None if the case behaves, else what is wrong."""
    if kind == "compile-fail":
        want = first_line(path, "error:").split()
        code, out, err = run([args.trainself, path, "--check"] + switches)
        got = re.findall(r"^error \[(T\d{4})\]", out + err, re.M)
        if code in (0, None) or got != want:
            return f"exit status {code}, codes {got}, expected {want}\n{out}{err}"
        return None

    exe = os.path.join(work, f"case{number}{EXE}")
    code, out, err = run([args.trainself, path, "--backend", args.backend, "-o", exe] + switches)
    if code != 0:
        return f"does not build (exit status {code})\n{out}{err}"
    folder = os.path.dirname(path)
    passes = kind == "run-pass"
    command = tool_command(args.tool, passes) if args.tool else []
    try:
        code, out, err = run(command + [exe], folder)
        if code != (0 if passes else 101):
            return f"exit status {code}\n{out[-2000:]}{err[-4000:]}"
        if passes:
            expected = path[: -len(".train")] + ".out"
            if os.path.exists(expected) and out != read(expected):
                return f"printed\n{out[-2000:]}\nexpected {os.path.relpath(expected, ROOT)}"
            if not re.search(r"^train-stats: live strings=0 vecs=0 boxes=0 ", err, re.M):
                return f"owns objects at the end\n{err[-2000:]}"
        elif not err.startswith("train: panic: " + first_line(path, "panic:")):
            return f"wrong panic message\n{err[-2000:]}"
    finally:
        os.remove(exe)
    return None


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n", 1)[0])
    ap.add_argument("trainself")
    ap.add_argument("--backend", choices=["clang", "native"], default="clang")
    ap.add_argument("--tool", choices=["memcheck", "helgrind", "drd"])
    ap.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 2) // 2))
    ap.add_argument("--match", default="", help="only cases whose path contains this")
    args = ap.parse_args()
    args.trainself = os.path.abspath(args.trainself)
    big_stack()

    todo = list(cases("run-pass"))
    if args.tool in ("helgrind", "drd"):
        todo = [c for c in todo if re.search(r"\b(spawn|async|track|emit)\b", read(c[1]))]
    else:
        todo += cases("run-fail")
    if not args.tool and args.backend == "clang":
        todo += cases("compile-fail")
    todo = [c for c in todo if args.match in os.path.relpath(c[1], ROOT).replace(os.sep, "/")]
    if not todo:
        sys.exit("no cases")

    failed = 0
    with tempfile.TemporaryDirectory() as work:
        if args.tool:
            control(args.tool, work)
        with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
            jobs = [pool.submit(check, args, work, i, *c) for i, c in enumerate(todo)]
            for (_, path, _), job in zip(todo, jobs):
                try:
                    wrong = job.result()
                except (OSError, ValueError) as e:
                    wrong = str(e)
                if wrong:
                    failed += 1
                    print(f"FAIL {os.path.relpath(path, ROOT)}: {wrong}\n", flush=True)
    what = args.backend + (f" under {args.tool}" if args.tool else "")
    print(f"{len(todo) - failed} of {len(todo)} cases pass ({what})")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
