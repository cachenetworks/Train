#!/usr/bin/env python3
"""Drive the prompts of examples/term through pipes.

Usage: term_loopback.py path/to/built/term-example
"""
import os
import subprocess
import sys

PROGRAM = os.path.abspath(sys.argv[1])
CLEAN = {k: v for k, v in os.environ.items() if k not in ("NO_COLOR", "FORCE_COLOR", "TERM")}


def run(data, **env):
    r = subprocess.run([PROGRAM], input=data, capture_output=True, timeout=20,
                       env={**CLEAN, "TERM": "xterm", **env})
    assert r.returncode == 0, (r.returncode, r.stderr)
    assert r.stderr == b"done\n", r.stderr
    return r.stdout.decode("utf-8")


def has(out, *parts):
    at = 0
    for part in parts:
        found = out.find(part, at)
        assert found >= 0, (part, out)
        at = found + len(part)


# lines are read one at a time, CRLF is accepted, and say/write stay in order
out = run(b"Ada\r\nn\n2\n")
has(out, "before the prompts\nYour name? \nhello Ada\n", "Continue? [Y/n] \ncontinue: false\n",
    "Where to?\n  1) staging\n  2) production\nChoice [1-2]: \npicked 1\n")
assert "\x1b[32mok\x1b[0m" in out and "\x1b[2J" not in out and "report[2J.txt" in out

# wrong answers ask again; an empty one takes the default
out = run(b"\nmaybe\n\n9\nx\n 1 \n")
has(out, "hello \n", "Continue? [Y/n] Continue? [Y/n] \ncontinue: true\n",
    "Choice [1-2]: Choice [1-2]: Choice [1-2]: \npicked 0\n")

# a last line with no newline counts; after it, end of input is an error
out = run(b"Bo")
has(out, "hello Bo\n", "end of input\n", "end of input\n")

# five bad answers give up
out = run(b"x\n" + b"what\n" * 5 + b"0\n" * 5)
has(out, "no usable answer\n", "no usable answer\n")
assert out.count("[Y/n]") == 5 and out.count("Choice") == 5

# a line that is too long is refused, and hostile bytes cannot reach the screen
out = run(b"a" * 70000 + b"\n")
has(out, "hello the input line is longer than 65536 bytes\n")
out = run(b"\x1b]0;pwn\x07\xff\n")
has(out, "hello ]0;pwn�\n")

out = run(b"", NO_COLOR="1")
assert "\x1b[32m" not in out and "\x1b[1m" in out
out = run(b"", TERM="dumb")
assert "\x1b" not in out

print("term loopback: ok")
