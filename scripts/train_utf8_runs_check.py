#!/usr/bin/env python3
"""Check literal-push lowering and the bounded runtime copy on Linux.

Usage: python3 scripts/train_utf8_runs_check.py /path/to/installed/toolchain
The C harness places source bytes exactly at a readable page's end; each
of the 256 possible fast-path widths may read only those bytes. Tests also
exercise exact destination contents, range/freed handle panics and fallback.
"""
import argparse
import os
from pathlib import Path
import subprocess
import tempfile

C = r'''
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
extern int64_t rt_str_new(void);
extern int64_t rt_str_new_reserve(int64_t);
extern int64_t rt_str_free(int64_t);
extern int64_t rt_str_len(int64_t);
extern int64_t rt_raw_string_byte(int64_t,int64_t);
extern int64_t rt_str_push_const_run(int64_t,int64_t,int64_t);
int main(int argc, char **argv) {
    if (argc > 1 && !strcmp(argv[1], "range")) {
        rt_str_push_const_run(-1, 0, 8); return 99;
    }
    if (argc > 1 && !strcmp(argv[1], "freed")) {
        int64_t s = rt_str_new_reserve(512);
        rt_str_free(s); rt_str_push_const_run(s, 0, 8); return 99;
    }
    long page = sysconf(_SC_PAGESIZE);
    if (page < 512) return 11;
    uint8_t *data = mmap(NULL, (size_t)page*2, PROT_READ|PROT_WRITE,
                         MAP_PRIVATE|MAP_ANONYMOUS, -1, 0);
    if (data == MAP_FAILED || mprotect(data+page, (size_t)page, PROT_NONE))
        return 12;
    for (int n=1; n<=257; n++) {
        /* The 257-byte case intentionally uses the general checked fallback. */
        uint8_t *src = data+page-n;
        for (int j=0; j<n; j++) src[j] = (uint8_t)((j*29+n)&127);
        int64_t h = rt_str_new_reserve(512);
        if (rt_str_push_const_run(h, (intptr_t)src, n) || rt_str_len(h)!=n)
            return 13;
        if (rt_str_push_const_run(h, (intptr_t)src, n) || rt_str_len(h)!=2*n)
            return 14;
        for (int j=0; j<2*n; j++)
            if (rt_raw_string_byte(h,j)!=src[j%n]) return 15;
        if (rt_str_push_const_run(h, 0, 0) || rt_str_len(h)!=2*n) return 17;
        rt_str_free(h);
    }
    if (munmap(data, (size_t)page*2)) return 16;
    puts("256 exact widths and fallback, checked guarded source and contents");
}
'''


def run(*args, **kw):
    return subprocess.run([str(a) for a in args], text=True, capture_output=True,
                          timeout=120, **kw)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("bin", type=Path)
    a = p.parse_args()
    tool = a.bin.resolve(strict=True)
    root = Path(__file__).resolve().parent.parent
    rt = tool / "rt"
    with tempfile.TemporaryDirectory() as work:
        work = Path(work)
        # Check the actual compiler emits one grouped call only for the hot
        # straight-line run. Debug builds keep the original three calls.
        src, ir = root / "benches/utf8_bulk.train", work / "body.ll"
        for debug in (False, True):
            r = run(tool / "trainself", src, "--emit-ir", "-o", ir, *(["-g"] if debug else []))
            if r.returncode:
                raise RuntimeError(r.stdout + r.stderr)
            body = ir.read_text()
            grouped = body.count("call i64 @rt_str_push_const_run(")
            scalar = body.count("call i64 @rt_str_push_char(")
            if (grouped, scalar) != ((0, 3) if debug else (1, 0)):
                raise RuntimeError(f"unexpected lowering: debug={debug}, {grouped=}, {scalar=}")
        c, exe = work / "guard.c", work / "guard"
        c.write_text(C)
        clang = os.environ.get("TRAIN_CLANG", "clang")
        r = run(clang, "-O2", "-Wno-override-module", c,
                *(rt / f for f in ("rt.ll", "arith.ll", "mem.ll", "exit.ll",
                                    "io.ll", "cli.ll", "fs.ll", "fs_unix.ll",
                                    "platform_unix.ll")), "-pthread", "-lm", "-o", exe)
        if r.returncode:
            raise RuntimeError(r.stdout + r.stderr)
        r = run(exe)
        if r.returncode:
            raise RuntimeError(f"guard check: {r.returncode}: {r.stdout} {r.stderr}")
        print(r.stdout.strip())
        for case, message in [("range", "string handle out of range"),
                              ("freed", "use of a freed String")]:
            r = run(exe, case)
            if r.returncode != 101 or message not in r.stderr:
                raise RuntimeError(f"{case}: {r.returncode} {r.stdout} {r.stderr}")
            print(f"{case}: checked panic")


if __name__ == "__main__":
    main()
