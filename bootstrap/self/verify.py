"""Exercise the Train compiler, then use its successor for every test."""
from pathlib import Path
import os
import resource
import subprocess
import sys
import tempfile
import unittest

from build import SOURCE, compile_c, install, rebuild

FIXTURES = SOURCE.parents[2] / "tests" / "bootstrap"
TRAINC = Path(sys.argv.pop(1)).resolve()


class Bootstrap(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tmp = tempfile.TemporaryDirectory()
        cls.addClassCleanup(cls.tmp.cleanup)
        cls.work = Path(cls.tmp.name)
        cls.compiler = cls.work / "train-self"
        install(rebuild(TRAINC, cls.work), cls.compiler)

    def run_source(self, text, data=b""):
        src = self.work / "input.train"
        src.write_text(text)
        compile_c(self.compiler, src, self.work)
        return subprocess.run([self.work / "program"], input=data, capture_output=True, timeout=10)

    def test_lexer_and_precedence(self):
        definitions = SOURCE.read_text().rsplit("depart {", 1)[0]
        unit = """depart {
            rt.set(1,100); rt.set(9,1);
            let mut p = 100;
            let mut c = rt.read();
            while c >= 0 { rt.set(p,c); p = p + 1; c = rt.read(); }
            rt.set(p,-1);
            next();
            say(word()); say(endpos()); say(rt.get(2)); say(rt.get(3));
            next(); say(rt.get(2)); say(priority(rt.get(2)));
            next(); say(number()); say(rt.get(2));
        }"""
        out = self.run_source(definitions + unit, b"// a\nName_2 <= 42")
        self.assertEqual(out.returncode, 0, out.stderr)
        self.assertEqual(out.stdout.splitlines(), b"105 111 300 2 258 1 42 0".split())

    def test_native_parity(self):
        for name in ("self/main", "math", "overflow", "zero",
                     "self/scalars_bool", "self/scalars_integers", "self/scalars_widths",
                     "self/scalars_overflow", "self/strings", "self/vectors",
                     "self/owned_calls", "self/owned_flow", "self/vector_pop", "self/vector_index"):
            with self.subTest(name=name):
                src = FIXTURES / (name + ".train")
                module = src.with_name("arithmetic.carriage") if name == "self/main" else None
                native = self.work / "native"
                subprocess.run([TRAINC, src, "-o", native], check=True)
                compile_c(self.compiler, src, self.work, module)
                reference = subprocess.run([native], capture_output=True, timeout=10)
                actual = subprocess.run([self.work / "program"], capture_output=True, timeout=10)
                self.assertEqual(actual.returncode, reference.returncode)
                self.assertEqual(actual.stdout, reference.stdout)
                if module:
                    self.assertEqual(actual.stdout, b"48\n14\n")

    def test_rejections(self):
        cases = [
            ("depart {\n say(missing);\n}", "line 2, bytes 14..21: undefined name"),
            ("depart { /* /* */", "unterminated block comment"),
            ("depart { if 1 {} }", "condition requires a comparison"),
            ("depart { let x = 1; x = 2; }", "immutable binding"),
            ("depart { let x = 1 < 2; }", "expected i64"),
            ("depart { if 1==1 {let x=1;} say(x); }", "undefined name"),
            ("fn f(x:i64)->i64{return x;} depart {say(f());}", "expected expression"),
            ("fn f()->i64{} depart {}", "missing final return"),
            ("depart { say(9223372036854775808); }", "integer out of range"),
            ("depart {} tail", "unexpected token"),
            ("board rt; depart {rt.unknown();}", "unknown runtime function"),
            ("board other; depart {}", "module name mismatch"),
            ("depart { say(" + "-" * 70 + "1); }", "nesting limit"),
            ("fn f(x: i32) -> i32 { return x; } depart { let u: u64 = 1; say(f(u)); }", "type mismatch"),
            ("depart { let x: i32 = 1; let y: i64 = 2; say(x + y); }", "type mismatch"),
            ("depart { let x: i32 = 3; say(!x); }", "type mismatch"),
            ("depart { let x: bool = 5; say(x); }", "type mismatch"),
            ("fn f() -> bool { return 1; } depart { say(f()); }", "type mismatch"),
            ("depart { let u: u64 = 1; let i: i32 = 2; say(u == i); }", "type mismatch"),
            ("depart { let mut x: i32 = 1; let y: i64 = 2; x = y; }", "type mismatch"),
            ("depart { let a: [bool; 2] = [true, 1]; say(a[0]); }", "type mismatch"),
            ("depart { let x: i32 = 0; say(0 - x); }", "type mismatch"),
            ("depart { let x: i32 = 3000000000; say(x); }", "integer out of range"),
            ("depart { let u: u64 = -1; say(u); }", "invalid operand type"),
            ("depart { let u: u64 = 1; say(-u); }", "invalid operand type"),
            ("depart { let x: i32 = 1; say(x as bool); }", "invalid operand type"),
            ("depart { let b: bool = true; say(b < false); }", "invalid operand type"),
            ("depart { let b: bool = true; say(b + 1); }", "invalid operand type"),
            ("depart { let x: i32 = 1; if x { say(1); } }", "condition requires a comparison"),
            # Owned String and Vec: unsupported forms are diagnosed, never miscompiled.
            ("depart { let v: Vec<i64> = Vec.new(); say(v); }", "cannot display a Vec"),
            ("depart { let v = Vec.new(); say(v.len()); }", "cannot infer the element type"),
            ("depart { let s = String.from(\"a\"); say(s[0]); }", "unsupported String or Vec operation"),
            ("depart { let s = String.new(); say(s.slice(0, 0)); }", "unsupported String or Vec operation"),
            ("depart { let mut s = String.new(); s.push('a'); }", "unsupported String or Vec operation"),
            ("depart { let s = String.new(); let t = s.push_str(\"x\"); }", "unsupported String or Vec operation"),
            ("depart { let v: Vec<i64> = Vec.new(); let t = v.push(1); }", "unsupported String or Vec operation"),
            ("depart { let s = String.new(); let x = Vec.from(s); }", "unsupported String or Vec operation"),
            ("depart { let v: Vec<i64> = Vec.new(); for x in v { say(x); } }", "owned value is not scalar"),
            ("depart { let s = String.new(); let n: i64 = s.len(); }", "type mismatch"),
            ("depart { let s = String.new(); say(s == \"a\"); }", "type mismatch"),
            ("depart { let s = String.new(); say(s < s); }", "invalid operand type"),
            ("depart { let v: Vec<i64> = Vec.new(); say(v == v); }", "invalid operand type"),
            ("depart { let s = String.new(); say(-s); }", "invalid operand type"),
            ("depart { let s = String.from(\"a\"); say(s as i64); }", "invalid operand type"),
            ("depart { let s: String = \"abc\"; say(s); }", "type mismatch"),
            ("depart { let s: str = \"x{1}\"; say(s); }", "stored interpolation needs an explicit String type"),
            ("depart { let v: Vec<str> = Vec.new(); say(v.len()); }", "owned value is not scalar"),
            ("depart { let s = String.new(); let a = [s]; }", "owned values cannot be array elements"),
            ("depart { let s = String.new(); s.push_str(\"x\"); }", "cannot assign immutable binding"),
            ("depart { let v: Vec<i64> = Vec.new(); v.push(1); }", "cannot assign immutable binding"),
            ("depart { let v: Vec<i64> = Vec.new(); v[0] = 2; }", "cannot assign immutable binding"),
            ("depart { let mut s = String.new(); s += String.from(\"a\"); }", "unsupported String or Vec operation"),
            ("depart { let mut s = String.new(); s.push_str(5); }", "expected i64 expression"),
            ("fn f(v: Vec<String>) -> i64 { return 1; } depart { say(1); }", "owned value is not scalar"),
            ("depart { let v: Vec<i64> = Vec.new(); say(\"{v}\"); }", "cannot display a Vec"),
        ]
        env = dict(os.environ, TRAIN_BOOT_MODULE=str(FIXTURES / "self/arithmetic.carriage"))
        for src, diagnostic in cases:
            with self.subTest(src=src):
                result = subprocess.run([self.compiler], input=src.encode(), capture_output=True,
                                        timeout=10, env=env)
                self.assertEqual(result.returncode, 101, result.stderr)
                self.assertIn(diagnostic.encode(), result.stderr)

    def test_bounds(self):
        result = self.run_source("depart { let mut a = [0; 2]; say(a[2]); }")
        self.assertEqual(result.returncode, 101)
        self.assertIn(b"index out of bounds", result.stderr)

    def test_allocation_failure(self):
        # Growing a Vec past the address-space limit must panic with status 101.
        self.run_source("depart { let mut v: Vec<i64> = Vec.new(); let mut i: i64 = 0; "
                        "while i < 10000000 { v.push(i); i = i + 1; } say(v.len()); }")

        def limit():
            resource.setrlimit(resource.RLIMIT_AS, (64 << 20, 64 << 20))

        result = subprocess.run([self.work / "program"], capture_output=True, timeout=60,
                                preexec_fn=limit)
        self.assertEqual(result.returncode, 101, result.stderr)
        self.assertIn(b"train: panic: allocation failed", result.stderr)


if __name__ == "__main__":
    unittest.main()
