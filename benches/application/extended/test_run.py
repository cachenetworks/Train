import json
from pathlib import Path
import tempfile
import unittest
from types import SimpleNamespace

import run
from utf8 import generate
from pool import oracle

class RunnerTest(unittest.TestCase):
    def test_oracles(self):
        self.assertEqual(generate.expected(generate.corpus()), "131072 614348685")
        self.assertEqual(oracle.expected(), "294912 98304 834272504")

    def test_embedded_corpus(self):
        with tempfile.TemporaryDirectory() as directory:
            dest = Path(directory)
            generate.write_corpus(dest)
            source = (dest / "input.train").read_text()
            token = source.removeprefix('fn corpus() -> String { String.from(').removesuffix(') }\n')
            self.assertEqual(json.loads(token).encode(), (dest / "input.tsv").read_bytes())
            self.assertTrue(all(len(c.encode()) in (1, 2, 3, 4)
                                for c in generate.corpus()))
            self.assertEqual({len(c.encode()) for c in generate.corpus()}, {1, 2, 3, 4})

    def test_borrowed_scanner_body_matches_original(self):
        # Deliberately compare the checked loops, excluding signatures and entry points.
        import textwrap
        orig = (run.ROOT / "utf8/scan.train").read_text().split("fn scan(s: String) -> u64 {\n")[1].split("\n}\ndepart")[0]
        borrowed = (run.ROOT / "utf8/scan_borrowed.train").read_text().split("fn scan(&self) -> u64 {\n")[1].split("\n    }\n}\ndepart")[0]
        self.assertEqual(textwrap.dedent(orig), textwrap.dedent(borrowed).replace("self.data.", "s."))

    def test_hash_collisions(self):
        n = 16384
        keys = [i * 7 + 3 for i in range(8192)]
        homes = {(key * key + key * 17 + 31337) % n for key in keys}
        self.assertLess(len(homes), len(keys))

    def test_same_cohort_commands(self):
        commands = run.train_commands("new", "old", "input.train", ["--opt-level", "2"])
        self.assertEqual(commands["baseline-native"], ["old", "input.train", "--backend", "native"])
        self.assertEqual(commands["train-native"], ["new", "input.train", "--backend", "native"])
        self.assertEqual(commands["baseline-clang"][1:], commands["train-clang"][1:])
        self.assertNotIn("baseline-clang", run.train_commands("new", None, "input.train", []))

    def test_helpers(self):
        self.assertEqual(run.rotate(["a", "b", "c"], 4), ["b", "c", "a"])
        self.assertEqual(run.p95(list(range(1, 21))), 19)
        self.assertEqual(run.heap_usage("total heap usage: 1,234 allocs, 1,233 frees, 56,789 bytes allocated"),
                         {"allocs": 1234, "frees": 1233, "bytes_allocated": 56789})
        with self.assertRaises(ValueError):
            run.heap_usage("no heap report")
        with self.assertRaises(ValueError):
            run.verify(SimpleNamespace(stdout="incorrect"), "expected")

if __name__ == "__main__":
    unittest.main()
