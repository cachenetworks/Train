#!/usr/bin/env python3
"""Keep the core library embedded in the self-hosted front end in step.

selfhost/src/prelude.carriage holds the bytes of core/prelude.carriage in
`fn embedded()`, for the drivers that read no files (the stdin test drivers
and the language server's fallback). This script rewrites that function from
the file, or with --check exits 1 when the two differ.

    python scripts/embed_core.py           # rewrite
    python scripts/embed_core.py --check   # compare only

After a rewrite the seeds are stale: run scripts/trainself_bootstrap.py --update.
"""
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CORE = os.path.join(ROOT, "core", "prelude.carriage")
HOST = os.path.join(ROOT, "selfhost", "src", "prelude.carriage")
OPEN = "fn embedded() -> Vec<i64> {\n"
CLOSE = "\n}\n"
PER_LINE = 24
# `trainc` takes at most 4096 values in one array.
PER_ARRAY = 170 * PER_LINE


def body(data):
    lines = ["    let mut source: Vec<i64> = Vec.new();"]
    for first in range(0, len(data), PER_ARRAY):
        part = data[first:first + PER_ARRAY]
        lines.append("    for byte in [")
        for at in range(0, len(part), PER_LINE):
            lines.append("        " + ", ".join(str(b) for b in part[at:at + PER_LINE]) + ",")
        lines.append("    ] { source.push(byte); }")
    return "\n".join(lines + ["    source"])


def main():
    with open(CORE, "rb") as f:
        data = f.read().replace(b"\r\n", b"\n")
    with open(HOST, "r", encoding="utf-8", newline="") as f:
        text = f.read()
    start = text.index(OPEN) + len(OPEN)
    end = text.index(CLOSE, start)
    wanted = text[:start] + body(data) + text[end:]
    if wanted == text:
        return 0
    if "--check" in sys.argv[1:]:
        print("embed_core: selfhost/src/prelude.carriage does not hold core/prelude.carriage; run scripts/embed_core.py")
        return 1
    with open(HOST, "w", encoding="utf-8", newline="") as f:
        f.write(wanted)
    print("embed_core: rewrote `embedded` (%d bytes); the seeds are now stale" % len(data))
    return 0


if __name__ == "__main__":
    sys.exit(main())
