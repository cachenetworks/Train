import tempfile
from pathlib import Path
import unittest
from run import fixture, edit, SCENARIOS

class FixtureTests(unittest.TestCase):
    def test_deterministic_and_edits(self):
        with tempfile.TemporaryDirectory() as td:
            base = Path(td)
            first, second = base/'first', base/'second'
            a, b = fixture(first), fixture(second)
            self.assertEqual(a, 1176)
            self.assertEqual(a, b)
            def files(root):
                return {str(p.relative_to(root)): p.read_bytes() for p in root.rglob('*') if p.is_file()}
            baseline = files(first)
            self.assertEqual(baseline, files(second))
            for scenario in SCENARIOS:
                path = base/scenario
                self.assertEqual(fixture(path), a)
                value = edit(path, scenario, 48, a)
                changed = {name for name, content in files(path).items() if content != baseline[name]}
                self.assertEqual(value, a+1 if scenario=='transitive-body' else a)
                self.assertEqual(len(changed), 0 if scenario in ('clean','no-op','toolchain') else 1)

if __name__=='__main__':
    unittest.main()
