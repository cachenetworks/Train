"""Focused tests for the optional manual checked Rust benchmark gate."""
import unittest
import run

PROFILE = "trainself, clang -O3"
RUST = "rust -O (overflow-checks=on)"


def row(name, profile, elapsed, ok=True):
    return name, profile, 0, elapsed, elapsed, None, 0, ok


class GateTest(unittest.TestCase):
    def setUp(self):
        self.rows = [r for n in run.EXPECTED for r in (row(n, PROFILE, 1), row(n, RUST, 2))]

    def test_typed_and_legacy_profile_flags(self):
        for level in range(4):
            self.assertEqual(run.trainself_flags(level), ["--opt-level", str(level)])
            self.assertEqual(run.trainself_flags(level, True), ["--link", f"-O{level}"])

    def test_every_workload(self):
        self.assertEqual(run.checked_rust_gate(self.rows, PROFILE), [])
        self.assertEqual(run.checked_rust_gate(self.rows[2:], PROFILE), ["fib"])

    def test_no_ties_or_loss(self):
        for t in (2, 3):
            self.rows[0] = row("fib", PROFILE, t)
            self.assertEqual(run.checked_rust_gate(self.rows, PROFILE), ["fib"])

    def test_checksum_and_profile(self):
        self.rows[0] = row("fib", PROFILE, 0.5, False)
        self.assertEqual(run.checked_rust_gate(self.rows, PROFILE), ["fib"])
        self.assertEqual(run.checked_rust_gate(self.rows, "trainself, clang -O2"), list(run.EXPECTED))

    def test_unchecked_rust_cannot_substitute(self):
        self.rows[1] = row("fib", "rust -O (overflow-checks=off)", 2)
        self.assertEqual(run.checked_rust_gate(self.rows, PROFILE), ["fib"])

    def test_duplicate_rows_rejected(self):
        self.rows.append(self.rows[0])
        self.assertEqual(run.checked_rust_gate(self.rows, PROFILE), ["fib"])


if __name__ == "__main__":
    unittest.main()
