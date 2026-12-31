import sys
from pathlib import Path
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import run_blood


class BloodRunnerTests(unittest.TestCase):
    def test_all_independent_references_present(self):
        for name in run_blood.EXPECTED:
            for path in (run_blood.BENCH / "blood" / (name + ".blood"),
                         run_blood.BENCH / (name + ".train"),
                         run_blood.BENCH / "reference" / (name + ".rs")):
                self.assertTrue(path.is_file(), path)

    def test_nearest_rank_p95(self):
        self.assertEqual(run_blood.p95([5, 1, 3, 2, 4]), 5)
        self.assertEqual(run_blood.p95(list(range(1, 21))), 19)

    def test_allocations(self):
        self.assertEqual(run_blood.allocation_stats("==1== total heap usage: 1,234 allocs, 1,233 frees, 9,999 bytes allocated"),
                         {"allocations": 1234, "frees": 1233, "allocated_bytes": 9999})
        self.assertIsNone(run_blood.allocation_stats("no metrics"))

    def test_failed_checksum(self):
        with self.assertRaisesRegex(RuntimeError, "expected"):
            run_blood.checked([sys.executable, "-c", "print('wrong')"], "right")

    def test_checked_subprocess(self):
        self.assertGreater(run_blood.checked([sys.executable, "-c", "print('right')"], "right"), 0)

    def test_failed_process(self):
        with self.assertRaisesRegex(RuntimeError, "exit 3"):
            run_blood.checked([sys.executable, "-c", "raise SystemExit(3)"], "")


if __name__ == "__main__":
    unittest.main()
