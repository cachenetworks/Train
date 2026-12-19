"""Command line for the independently bootstrapped Linux compiler."""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

from build import HERE, RUNTIME, install

DEFAULT = HERE.parents[1] / "target" / "train-self"


def report(args, data, error):
    text = error.decode("utf-8", "replace").strip()
    if args.message_format == "human":
        print(f"{args.source}: {text}", file=sys.stderr)
        return
    match = re.fullmatch(r"line (\d+), bytes (\d+)\.\.(\d+): (.*?)(?: \[(T\d{4})\])?", text)
    if match:
        _, start, end, message, code = match.groups()
        start, end = int(start), int(end)
    else:
        start = end = 0
        code, message = None, text

    def location(pos):
        prefix = data[:pos]
        return prefix.count(b"\n") + 1, len(prefix.rsplit(b"\n", 1)[-1].decode("utf8", "replace")) + 1

    line, column = location(start)
    end_line, end_column = location(end)
    print(json.dumps(dict(code=code, column=column, end_column=end_column, end_line=end_line,
                          file=str(args.source), help=None, label=None, line=line, message=message,
                          notes=[], severity="error", span=dict(start=start, end=end))), file=sys.stderr)


def main():
    parser = argparse.ArgumentParser(prog="trainc-self", allow_abbrev=False)
    parser.add_argument("--version", "-V", action="version", version="trainc-self (experimental Linux bootstrap)")
    parser.add_argument("source", type=Path)
    parser.add_argument("-o", type=Path)
    parser.add_argument("--compiler", type=Path, default=DEFAULT)
    parser.add_argument("--module", type=Path)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--release", action="store_true")
    parser.add_argument("-g", action="store_true")
    parser.add_argument("--emit", choices=("exe", "obj", "c"), default="exe")
    parser.add_argument("--message-format", choices=("human", "json"), default="human")
    parser.add_argument("--target", choices=("x86_64-unknown-linux-gnu",))
    parser.add_argument("--link", type=Path, action="append", default=[])
    parser.add_argument("--link-lib", action="append", default=[])
    args = parser.parse_args()
    if (args.link or args.link_lib) and (args.check or args.emit != "exe"):
        parser.error("link inputs require executable output")
    if any(not re.fullmatch(r"[A-Za-z0-9_+.-]+", name) for name in args.link_lib):
        parser.error("invalid library name")
    output = args.o or Path(args.source.stem)
    data = args.source.read_bytes()
    env = os.environ.copy()
    env.pop("TRAIN_BOOT_MODULE", None)
    module = args.module
    if not module:
        match = re.match(rb"\s*board\s+([A-Za-z_][A-Za-z_0-9]*)\s*;", data)
        if match and match[1] != b"rt":
            module = args.source.with_name(match[1].decode() + ".carriage")
    if module:
        env["TRAIN_BOOT_MODULE"] = str(module.resolve())
    stage = subprocess.run([args.compiler.resolve()], input=data, capture_output=True, env=env)
    if stage.returncode:
        report(args, data, stage.stderr)
        return 1 if stage.returncode == 101 else 2
    if args.check:
        return 0
    for path in [args.source, args.compiler, module, RUNTIME, Path(__file__), *args.link]:
        if path and path.resolve() == output.resolve():
            parser.error("output must be separate from inputs")
    if args.emit == "c":
        install(stage.stdout, output, executable=False)
        return 0
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        (work / "generated.c").write_bytes(stage.stdout)
        flags = ["-O2" if args.release else "-O0"]
        if args.g:
            flags.append("-g")
        if args.emit == "obj":
            flags.append("-c")
        command = ["cc", "-std=c11", "-DGENERATED", "-include", RUNTIME,
                   *flags, "generated.c", *(p.resolve(strict=True) for p in args.link),
                   *("-l" + name for name in args.link_lib), "-o", "out"]
        if subprocess.run(command, cwd=work).returncode:
            return 2
        install((work / "out").read_bytes(), output, executable=args.emit == "exe")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except OSError as exc:
        print(f"trainc-self: {exc}", file=sys.stderr)
        sys.exit(2)
