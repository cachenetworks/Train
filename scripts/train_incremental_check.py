#!/usr/bin/env python3
"""Exercise actual installed Linux x86-64 Train tool, not a cache model."""
import argparse
import hashlib
import os
from pathlib import Path
import shutil
import shlex
import subprocess
import tempfile
import unittest

from trainself_tool_check import workspace

BIN = None

class Incremental(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory(prefix="train-incremental-check-")
        self.addCleanup(self.tmp.cleanup)
        self.root = Path(self.tmp.name)
        self.env = dict(os.environ)
        for name in ("TRAIN_RT", "TRAIN_CORE", "TRAIN_RAILWAY", "TRAIN_BACKEND", "TRAIN_DEPOT", "TRAIN_REGISTRY", "TRAIN_TOKEN"):
            self.env.pop(name, None)
        self.env.update(TRAIN_HOME=str(self.root / "home"), NO_COLOR="1")
        self.project = self.root / "test-project"
        self.project.mkdir()
        (self.project / "src").mkdir()
        (self.project / "tests").mkdir()
        self.main = self.project / "src/main.train"
        self.main.write_text('depart { say(42); }\n')
        self.manifest = self.project / "manifest.freight"
        self.manifest.write_text('freight { name: "test-project", version: "0.1.0" }\n')
        self.cache = self.project / "build/.train-incremental-v1"

    def run_train(self, *args, project=None, env=None, exe=None, success=True):
        result = subprocess.run([str(exe or BIN / "train"), *args], cwd=project or self.project,
                                env=self.env | (env or {}), capture_output=True, timeout=45)
        if success:
            self.assertEqual(result.returncode, 0, result.stderr.decode(errors="replace"))
        return result

    def train(self, command, *args, **kwargs):
        return self.run_train(command, "--backend", "native", "--incremental", *args, **kwargs)

    def records(self, directory=None, *, graphs=False):
        directory = directory or self.cache
        if not directory.exists():
            return {}
        out = {}
        for p in directory.iterdir():
            self.assertRegex(p.name, r"^[0-9a-f]{64}$")
            self.assertFalse(p.is_symlink())
            self.assertEqual(p.stat().st_mode & 0o777, 0o600)
            data = p.read_bytes()
            self.assertEqual(data[:64], p.name.encode())
            self.assertEqual(data[128:129], b"\n")
            digest = hashlib.sha256(len(data[129:]).to_bytes(8, "little")+data[129:]).hexdigest()
            self.assertEqual(data[64:128], digest.encode())
            if data[129:].startswith(b"TRGRAPH2") == graphs:
                out[p.name] = (p.stat().st_mtime_ns, data)
        return out

    def test_opt_in_and_clean(self):
        self.run_train("inspect", "--backend", "native", "-q")
        self.assertFalse(self.cache.exists())
        self.train("inspect", "-q", "--no-incremental")
        self.assertFalse(self.cache.exists())
        self.train("inspect", "-q")
        before = self.records()
        self.assertEqual(len(before), 1)
        self.assertEqual(len(next(iter(before.values()))[1]), 129)
        graph = self.records(graphs=True)
        self.assertEqual(len(graph), 1)
        self.train("inspect", "-q")
        self.assertEqual(before, self.records())
        self.assertEqual(graph, self.records(graphs=True))
        self.run_train("clean")
        self.assertFalse(self.cache.exists())

    def test_clang_frontend_only_cache(self):
        clang = os.environ.get("TRAIN_CLANG") or shutil.which("clang")
        if not clang:
            self.skipTest("clang unavailable")
        clang = str(Path(clang).resolve())
        trace = self.root / "clang.log"
        wrapper = self.root / "clang-wrapper"
        wrapper.write_text(
            "#!/bin/sh\n"
            + "printf '%s\\n' \"$*\" >> " + shlex.quote(str(trace)) + "\n"
            + "exec " + shlex.quote(clang) + " \"$@\"\n"
        )
        wrapper.chmod(0o700)
        env = {"TRAIN_CLANG": str(wrapper)}
        def run(command, *args, **kwargs):
            return self.run_train(command, "--backend", "clang", "--incremental", *args, env=env, **kwargs)
        # Positive checking and release IR can be reused. Debug information,
        # objects, linked executables and test outcomes remain uncached.
        run("inspect", "-q")
        check = self.records()
        self.assertEqual(len(check), 1)
        self.assertEqual(len(next(iter(check.values()))[1]), 129)
        run("inspect", "-q")
        self.assertEqual(check, self.records())
        for profile in ((), ("--release",)):
            first = run("depart", "-q", *profile)
            self.assertEqual(first.stdout, b"42\n")
            before = self.records()
            self.assertEqual(len(before), 2 if profile else 1)
            count = len([x for x in trace.read_text().splitlines() if " -o " in x])
            second = run("depart", "-q", *profile)
            self.assertEqual(second.stdout, first.stdout)
            self.assertEqual(before, self.records())
            self.assertGreater(len([x for x in trace.read_text().splitlines() if " -o " in x]), count)
            cold = run("depart", "-q", *profile, "--no-incremental")
            self.assertEqual(first.stdout, cold.stdout)
            self.assertEqual(before, self.records())
        self.assertEqual(len(self.records()), 2)
        self.assertTrue(all(not data[129:].startswith(b"\x7fELF") for _, data in self.records().values()))
        # Backend and profile are separate cache namespaces.
        self.train("inspect", "-q")
        self.assertEqual(len(self.records()), 3)
        (self.project / "tests/check.ticket").write_text("depart { assert(2 + 2 == 4); }\n")
        run("test", "--release")
        ticket = self.records()
        run("test", "--release")
        self.assertEqual(ticket, self.records())
        self.main.write_text('depart { let wrong: i64 = "oops"; }\n')
        inc = run("inspect", "--message-format", "json", success=False)
        cold = run("inspect", "--message-format", "json", "--no-incremental", success=False)
        self.assertEqual((inc.returncode, inc.stdout, inc.stderr), (cold.returncode, cold.stdout, cold.stderr))
        self.assertNotEqual(inc.returncode, 0)
        self.assertEqual(ticket, self.records())

    def test_graph_hint_never_authorizes_a_changed_program(self):
        util = self.project / "src/util.carriage"
        util.write_text("carriage util;\npub fn value() -> i64 { 42 }\n")
        self.main.write_text("board util;\ndepart { say(util.value()); }\n")
        self.train("inspect", "-q")
        graph = self.records(graphs=True)
        self.assertEqual(len(graph), 1)
        key = next(iter(graph))
        record = self.cache / key
        valid = graph[key][1]
        before = self.records()
        self.train("inspect", "-q")
        self.assertEqual(graph, self.records(graphs=True), "positive hit must not rewrite the import hint")
        self.assertEqual(before, self.records())
        def set_payload(payload):
            digest = hashlib.sha256(len(payload).to_bytes(8, "little") + payload).hexdigest()
            record.write_bytes(key.encode() + digest.encode() + b"\n" + payload)
        def word(x):
            return x.to_bytes(4, "little")
        def stamp(path):
            src = path.read_bytes()
            step = max(1, (len(src)+2047)//2048)
            sampled = src[::step]
            check = sum((i+1)*byte for i,byte in enumerate(sampled))
            if src:
                check += (len(sampled)+1)*src[-1]
            return word(len(src))+word(check)
        def module(name, path, edges):
            return word(len(name))+name+stamp(path)+word(len(edges))+b"".join(word(e) for e in edges)
        # All payloads have valid record checksums but cannot authorize reuse:
        # truncated graph, unsafe path, huge module count, wrong dependencies.
        for payload in (
            b"TRGRAPH2" + word(1),
            b"TRGRAPH2" + word(1) + word(7) + b"../evil" + word(0),
            b"TRGRAPH2" + word(0xffffffff),
            b"TRGRAPH2" + word(1) + module(b"main",self.main,[9]),
            b"TRGRAPH2" + word(1) + module(b"main",self.main,[]),
            # Duplicate edge, correct fresh quick stamps, same file set. The
            # exact edge binding must still reject and repair it.
            b"TRGRAPH2" + word(2) + module(b"main",self.main,[1,1]) + module(b"util",util,[]),
        ):
            set_payload(payload)
            self.train("inspect", "-q")
            self.assertEqual(record.read_bytes(), valid)
            self.assertEqual(before, self.records())
        # A valid-looking hint may be replaced by a symlink. Rebuilding must
        # only replace the hint entry, never read/write the target as a cache.
        sentinel = self.root / "outside-graph"
        sentinel.write_bytes(b"do not modify")
        record.unlink()
        record.symlink_to(sentinel)
        self.train("inspect", "-q")
        self.assertEqual(sentinel.read_bytes(), b"do not modify")
        self.assertFalse(record.is_symlink())
        self.assertEqual(record.read_bytes(), valid)
        # Even a fully forged correct cheap stamp for changed content cannot
        # authorize an old result. The full fresh content key still misses.
        original_text = util.read_text()
        util.write_text('carriage util;\npub fn value() -> i64 { "wrong" }\n')
        set_payload(b"TRGRAPH2"+word(2)+module(b"main",self.main,[1])+module(b"util",util,[]))
        inc = self.train("inspect", "--message-format", "json", success=False)
        cold = self.run_train("inspect", "--backend", "native", "--message-format", "json", success=False)
        self.assertEqual((inc.returncode, inc.stdout, inc.stderr), (cold.returncode, cold.stdout, cold.stderr))
        self.assertNotEqual(inc.returncode, 0)
        self.assertEqual(before, self.records())
        util.write_text(original_text)
        record.write_bytes(valid)
        # Fresh source and failed module resolution cannot use a stale result.
        self.main.write_text("board missing;\ndepart { say(42); }\n")
        inc = self.train("inspect", "--message-format", "json", success=False)
        cold = self.run_train("inspect", "--backend", "native", "--message-format", "json", success=False)
        self.assertEqual((inc.returncode, inc.stdout, inc.stderr), (cold.returncode, cold.stdout, cold.stderr))
        self.assertNotEqual(inc.returncode, 0)
        self.assertEqual(record.read_bytes(), valid)
        self.assertEqual(before, self.records())

    def test_fresh_diagnostics_and_source_change(self):
        self.train("inspect", "-q")
        before = self.records()
        self.main.write_text('depart { let x: i64 = "wrong"; }\n')
        inc = self.train("inspect", "--message-format", "json", success=False)
        cold = self.run_train("inspect", "--backend", "native", "--message-format", "json", success=False)
        self.assertEqual((inc.returncode, inc.stdout, inc.stderr), (cold.returncode, cold.stdout, cold.stderr))
        self.assertEqual(inc.returncode, 1)
        self.assertEqual(before, self.records())
        self.main.write_text('depart { say(43); }\n')
        self.train("inspect", "-q")
        self.assertEqual(len(self.records()), 2)

    def test_runtime_and_executable_cache(self):
        a = self.train("depart", "-q")
        self.assertEqual(a.stdout, b"42\n")
        before = self.records()
        self.assertEqual(len(before), 2)
        self.assertTrue(any(data[129:133] == b"\x7fELF" for _, data in before.values()))
        b = self.train("depart", "-q")
        self.assertEqual(b.stdout, a.stdout)
        self.assertEqual(before, self.records())
        runtime = self.root / "runtime"
        shutil.copytree(BIN / "rt", runtime)
        with (runtime / "rt.ll").open("ab") as f:
            f.write(b"\n; raw runtime input changed\n")
        env = {"TRAIN_RT": str(runtime)}
        self.assertEqual(self.train("depart", "-q", env=env).stdout, b"42\n")
        after = self.records()
        self.assertEqual(len(after), 3)
        self.assertTrue(set(before) < set(after))
        self.assertEqual(self.train("depart", "-q", env=env).stdout, b"42\n")
        self.assertEqual(after, self.records())

    def test_compiler_and_manifest_change(self):
        self.train("inspect", "-q")
        previous = self.records()
        self.manifest.write_text('freight { name: "test-project", version: "0.1.1" }\n')
        self.train("inspect", "-q")
        self.assertEqual(len(self.records()), 2)
        alternate = self.root / "different-tool"
        shutil.copytree(BIN, alternate)
        with (alternate / "train").open("ab") as f:
            f.write(b"compiler identity changed")
        self.train("inspect", "-q", exe=alternate / "train", env={
            "TRAIN_CORE": str(BIN / "core"), "TRAIN_RAILWAY": str(BIN / "railway")})
        self.assertEqual(len(self.records()), 3)
        self.assertTrue(set(previous) < set(self.records()))

    def test_transitive_dependency_change(self):
        base = self.root / "deps"
        workspace(str(base))
        app = base / "app"
        self.assertEqual(self.train("depart", "-q", project=app).stdout, b"36\n")
        before = self.records(app / "build/.train-incremental-v1")
        (base / "units/src/lib.carriage").write_text("carriage units;\npub fn scale(x: i64, k: i64) -> i64 { x * k + 1 }\n")
        self.assertEqual(self.train("depart", "-q", project=app).stdout, b"49\n")
        after = self.records(app / "build/.train-incremental-v1")
        self.assertEqual(len(after), 4)
        self.assertTrue(set(before) < set(after))

    def test_module_name_prefixes_and_shared_dependency(self):
        # The module table must compare whole names, including a candidate
        # that is longer/shorter, and reuse the same dependency only once.
        src = self.project / "src"
        (src / "alpha.carriage").write_text(
            "carriage alpha;\npub fn v() -> i64 { 7 }\n")
        (src / "alphabet.carriage").write_text(
            "carriage alphabet;\nboard alpha;\npub fn v() -> i64 { alpha.v() + 11 }\n")
        (src / "alph.carriage").write_text(
            "carriage alph;\nboard alpha;\npub fn v() -> i64 { alpha.v() + 23 }\n")
        self.main.write_text(
            "board alphabet;\nboard alph;\nboard alpha;\n"
            "depart { say(alphabet.v() + alph.v() + alpha.v()); }\n")
        self.assertEqual(self.run_train("depart", "--backend", "native", "-q").stdout, b"55\n")
        self.assertEqual(self.train("depart", "-q").stdout, b"55\n")
        records = self.records()
        self.assertEqual(self.train("depart", "-q").stdout, b"55\n")
        self.assertEqual(records, self.records())
        (src / "alpha.carriage").write_text(
            "carriage alpha;\npub fn v() -> i64 { 9 }\n")
        self.assertEqual(self.train("depart", "-q").stdout, b"61\n")
        self.assertEqual(self.run_train("depart", "--backend", "native", "-q").stdout, b"61\n")

    def test_resolution_changes_without_editing_boarding_source(self):
        # Old graph files can remain byte-identical while a newly created
        # closer or platform-specific module changes what the same board means.
        src = self.project / "src"
        nested = src / "nested"
        nested.mkdir()
        self.main.write_text("board nested.entry;\ndepart { say(entry.v()); }\n")
        (nested / "entry.carriage").write_text(
            "carriage nested.entry;\nboard value;\npub fn v() -> i64 { value.n() }\n")
        root_value = src / "value.carriage"
        root_value.write_text("carriage value;\npub fn n() -> i64 { 1 }\n")
        def expect(n):
            want = f"{n}\n".encode()
            self.assertEqual(self.train("depart", "-q").stdout, want)
            self.assertEqual(self.run_train("depart", "--backend", "native", "-q").stdout, want)
            before = self.records()
            self.assertEqual(self.train("depart", "-q").stdout, want)
            self.assertEqual(before, self.records())
        expect(1)
        closer = nested / "value.carriage"
        closer.write_text("carriage value;\npub fn n() -> i64 { 2 }\n")
        expect(2)
        variant = nested / "value.linux.carriage"
        variant.write_text("carriage value;\npub fn n() -> i64 { 3 }\n")
        expect(3)
        variant.unlink()
        expect(2)
        closer.unlink()
        expect(1)
        root_value.unlink()
        inc = self.train("inspect", "--message-format", "json", success=False)
        cold = self.run_train("inspect", "--backend", "native", "--message-format", "json", success=False)
        self.assertNotEqual(inc.returncode, 0)
        self.assertEqual((inc.returncode, inc.stdout, inc.stderr),
                         (cold.returncode, cold.stdout, cold.stderr))

    def test_corruption_and_symlink_fifo_hardlink(self):
        self.train("inspect", "-q")
        before = self.records()
        key = next(iter(before))
        record = self.cache / key
        expected = before[key][1]
        record.write_bytes(b"short")
        self.train("inspect", "-q")
        self.assertEqual(record.read_bytes(), expected)
        outside = self.root / "sentinel"
        outside.write_bytes(b"must survive")
        outside.chmod(0o600)
        for kind in ("symlink", "hardlink", "fifo"):
            record.unlink()
            if kind == "symlink":
                record.symlink_to(outside)
            elif kind == "hardlink":
                os.link(outside, record)
            else:
                os.mkfifo(record, 0o600)
            self.train("inspect", "-q")
            self.assertEqual(outside.read_bytes(), b"must survive")
            self.assertEqual(self.records()[key][1], expected)
        record.chmod(0o644)
        self.train("inspect", "-q")
        self.assertEqual(self.records()[key][1], expected)

    def test_redirected_cache_directory(self):
        target = self.root / "outside"
        target.mkdir(mode=0o700)
        sentinel = target / "keep"
        sentinel.write_bytes(b"outside")
        self.cache.parent.mkdir()
        self.cache.symlink_to(target, target_is_directory=True)
        self.train("inspect", "-q")
        self.assertEqual(list(target.iterdir()), [sentinel])
        self.assertEqual(sentinel.read_bytes(), b"outside")
        self.cache.unlink()
        self.cache.mkdir(mode=0o755)
        self.train("inspect", "-q")
        self.assertEqual(list(self.cache.iterdir()), [])
        self.cache.rmdir()
        self.cache.parent.rmdir()
        self.cache.parent.symlink_to(target, target_is_directory=True)
        self.train("inspect", "-q")
        self.assertEqual(list(target.iterdir()), [sentinel])

    def test_affected_source_and_unknown_fallback(self):
        util = self.project / "src/util.carriage"
        util.write_text("carriage util;\npub fn three() -> i32 { 3 }\n")
        (self.project / "tests/a.ticket").write_text("board util;\ndepart { assert(util.three() == 3); }\n")
        (self.project / "tests/b.ticket").write_text("depart { assert(2 + 2 == 4); }\n")
        result = self.train("test", "--affected-source", "src/util.carriage")
        self.assertIn(b"Checking 1 test(s)", result.stderr)
        self.assertIn(b"a.ticket", result.stderr)
        self.assertNotIn(b"b.ticket", result.stderr)
        for unknown in ("src/missing.carriage", "src/main.train"):
            result = self.train("test", "--affected-source", unknown)
            self.assertIn(b"Checking 2 test(s)", result.stderr)
        # Failed graph must fall back, and no result is cached.
        util.write_text("carriage util;\npub fn three() -> i32 { \"x\" }\n")
        result = self.train("test", "--affected-source", "src/util.carriage", success=False)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn(b"b.ticket", result.stderr)
        # No ticket-entry scratch file should be created or modified.
        entry = self.project / "src/ticket-entry.train"
        entry.write_text("a user's actual file")
        util.write_text("carriage util;\npub fn three() -> i32 { 3 }\n")
        self.train("test")
        self.assertEqual(entry.read_text(), "a user's actual file")

    def test_test_results_never_cached(self):
        (self.project / "tests/change.ticket").write_text("depart { loop {} }\n")
        # Runs must execute afresh; timeout changed but compile inputs do not.
        for timeout in ("1", "2"):
            result = self.train("test", "--timeout", timeout, success=False)
            self.assertNotEqual(result.returncode, 0)
            self.assertIn(("timed out after " + timeout + "s").encode(), result.stderr)

    def test_parallel_record_writes(self):
        cmd = [str(BIN / "train"), "inspect", "--backend", "native", "--incremental", "-q"]
        children = [subprocess.Popen(cmd, cwd=self.project, env=self.env,
                                     stdout=subprocess.PIPE, stderr=subprocess.PIPE) for _ in range(4)]
        for child in children:
            _, err = child.communicate(timeout=45)
            self.assertEqual(child.returncode, 0, err)
        self.assertEqual(len(self.records()), 1)

if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bin", type=Path)
    args, other = cli.parse_known_args()
    BIN = args.bin.resolve()
    unittest.main(argv=[__file__, *other])
