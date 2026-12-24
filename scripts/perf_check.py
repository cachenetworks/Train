#!/usr/bin/env python3
"""Performance regression check of the Train-written compiler. No Rust.

    python3 scripts/perf_check.py TRAINSELF [--update]

Builds shortened benches/ programs with each back end and counts the
instructions they execute, with Valgrind's callgrind, and does the same for
the compiler itself translating a program. Unlike a time, a count hardly
depends on the machine or on what else it is doing, so a small limit is
possible. It is not a speed: compare compilers with benches/run.py.

A count more than LIMIT above the one in benches/instructions.json fails.
After a deliberate change, --update writes the new counts; the commit then
shows them. What clang makes of a program depends on its version, so counts of
the clang back end (and of TRAINSELF, which clang built) are compared only when
the version is the recorded one, and are printed as `not compared` otherwise.
"""
import argparse
import json
import os
import re
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASELINE = os.path.join(ROOT, "benches", "instructions.json")
LIMIT = 0.05
# Program: the text that sets its amount of work, and what replaces it.
PROGRAMS = {
    "fib": ("fib(35)", "fib(23)"),
    "sieve": ("round < 20000", "round < 60"),
    "collatz": ("n <= 1000000", "n <= 8000"),
    "particles": ("20000", "60"),
}


def run(args, **more):
    done = subprocess.run(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, **more)
    if done.returncode != 0:
        sys.exit(f"perf check: {' '.join(args)}: exit {done.returncode}\n{done.stdout}{done.stderr}")
    return done


def count(args):
    done = run(["valgrind", "--tool=callgrind", "--callgrind-out-file=/dev/null", *args])
    found = re.search(r"Collected\s*:\s*(\d+)", done.stderr)
    if not found:
        sys.exit(f"perf check: callgrind printed no count:\n{done.stderr}")
    return int(found.group(1))


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("trainself")
    parser.add_argument("--update", action="store_true", help="write the counts to benches/instructions.json")
    args = parser.parse_args()
    trainself = os.path.abspath(args.trainself)
    clang = run([os.environ.get("TRAIN_CLANG", "clang"), "--version"]).stdout.splitlines()[0]

    with tempfile.TemporaryDirectory() as temp:
        jobs = {}
        for name, (work, less) in PROGRAMS.items():
            with open(os.path.join(ROOT, "benches", f"{name}.train"), encoding="utf-8") as f:
                text = f.read()
            if work not in text:
                sys.exit(f"perf check: benches/{name}.train no longer contains `{work}`")
            source = os.path.join(temp, f"{name}.train")
            with open(source, "w", encoding="utf-8") as f:
                f.write(text.replace(work, less))
            for backend in ("clang", "native"):
                jobs[f"{name}, {backend}"] = (source, backend)

        def measure(job):
            source, backend = job
            exe = f"{source[:-6]}-{backend}"
            run([trainself, source, "-o", exe, "--backend", backend])
            return count([exe])

        with ThreadPoolExecutor(min(4, os.cpu_count() or 1)) as pool:
            counts = dict(zip(jobs, pool.map(measure, jobs.values())))
        counts["compiler, clang"] = count(
            [trainself, os.path.join(temp, "particles.train"), "-o", os.path.join(temp, "p"), "--backend", "native"]
        )

    if args.update:
        with open(BASELINE, "w", encoding="utf-8") as f:
            json.dump({"clang": clang, "instructions": counts}, f, indent=2)
            f.write("\n")
        print(f"wrote {BASELINE}")
        return 0
    with open(BASELINE, encoding="utf-8") as f:
        baseline = json.load(f)
    if set(baseline["instructions"]) != set(counts):
        sys.exit("perf check: the programs and benches/instructions.json differ; run with --update")
    failed = 0
    for name, now in counts.items():
        before = baseline["instructions"][name]
        change = now / before - 1
        if name.endswith("clang") and clang != baseline["clang"]:
            verdict = f"not compared: recorded with {baseline['clang']}"
        elif change > LIMIT:
            verdict = "REGRESSION"
            failed += 1
        else:
            verdict = "ok" if change > -LIMIT else "ok, better: record it with --update"
        print(f"{name:20} {before:>13} {now:>13} {change:+7.1%}  {verdict}")
    print(f"perf check: {failed} regression(s), limit {LIMIT:.0%}")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
