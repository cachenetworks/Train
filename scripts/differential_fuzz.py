#!/usr/bin/env python3
"""Differential fuzzing: random valid programs through every compiler.

    python3 scripts/differential_fuzz.py TRAINSELF [--trainc EXE] [--count N]
        [--seed N] [--jobs N] [--keep DIR] [--minimise]

Writes random programs that use integers of every width, floats, bools, chars,
Strings, Vecs, arrays, structs, enums, generics, methods, loops and matches,
builds each with TRAINSELF's clang and native back ends (and with trainc when
given), runs them, and compares the output, the exit status and the panic
message. Values are printed all along, so a wrong one shows. A program may end
in a panic (an overflow, a bad index); then all must panic alike. A program of
the Train runtime must also own nothing at a normal end.

Every program is valid by construction, so one that a compiler refuses is a
finding too: a mistake here or in the compiler.

Program number I of seed S is always the same text. A failing program is kept
in --keep (default target/differential-fuzz); --minimise shortens it first.
The exit status is 1 when anything differed.
"""
import argparse
import concurrent.futures
import os
import random
import re
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
INTS = ["i8", "i16", "i32", "i64", "u8", "u16", "u32", "u64"]
SCALARS = INTS + ["bool", "f64", "f32", "char"]


def bounds(t):
    bits = int(t[1:])
    return (0, 2**bits - 1) if t[0] == "u" else (-(2 ** (bits - 1)), 2 ** (bits - 1) - 1)


class Maker:
    """One random program. A type is a string for a scalar, "String" or a
    struct or enum's name, or a tuple ("arr", t, n), ("vec", t), ("opt", t),
    ("res", t, e) or ("pair", a, b)."""

    def __init__(self, seed):
        self.r = random.Random(seed)
        self.structs = {}
        self.enums = {}
        self.methods = {}  # struct -> [(name, mutates, argument types, result)]
        self.funcs = []  # (name, argument types, result, cost)
        self.names = 0
        self.cost = 1  # how often the code being written runs, about
        self.spent = 0
        self.limit = 0
        self.result = None
        self.loop = 0

    def name(self, head):
        self.names += 1
        return f"{head}{self.names}"

    def text(self, t):
        if isinstance(t, str):
            return t
        if t[0] == "arr":
            return f"[{self.text(t[1])}; {t[2]}]"
        head = {"vec": "Vec", "opt": "Option", "res": "Result", "pair": "Pair"}[t[0]]
        return f"{head}<{', '.join(self.text(part) for part in t[1:])}>"

    def type(self, depth=0):
        r = self.r.random()
        if depth > 1 or r < 0.5:
            return self.r.choice(SCALARS + INTS)
        if r < 0.6:
            return "String"
        if r < 0.72 and self.structs:
            return self.r.choice(list(self.structs))
        if r < 0.8 and self.enums:
            return self.r.choice(list(self.enums))
        if r < 0.88:
            return ("arr", self.type(depth + 1), self.r.randint(1, 5))
        if r < 0.96:
            return ("vec", self.type(depth + 1))
        if r < 0.98:
            return ("opt", self.type(depth + 1))
        return (self.r.choice(["pair", "res"]), self.type(depth + 1), self.type(depth + 1))

    # ---- expressions: always in parentheses where precedence could matter ----

    def literal(self, t):
        if t == "bool":
            return self.r.choice(["true", "false"])
        if t == "char":
            return self.r.choice(["'a'", "'Z'", "'0'", "'é'", "'€'", "'🚂'"])
        if t in ("f64", "f32"):
            return self.r.choice(["0.0", "1.0", "0.5", "2.25", "1024.0", "(-3.75)", "0.1", "1.0e10"])
        low, high = bounds(t)
        n = self.r.choice([0, 1, 2, 3, 5, 7, 8, 10, 16, 63, 100, self.r.randint(0, 127), high, high - 1, low, low + 1])
        if t[0] == "u" or n >= 0:
            return str(n)
        # The minimum has no literal of its own in every position.
        return f"(-{-n})" if n > low else f"(-{high} - 1)"

    def small(self, t, scope, depth):
        """An integer that cannot make the arithmetic around it overflow."""
        k = {8: 5, 16: 90, 32: 20000, 64: 1000003}[int(t[1:])]
        return f"({self.expr(t, scope, depth)} % {self.r.choice([k, k, 3, 2, 4])})"

    def index(self, scope, depth, n):
        t = self.r.choice(INTS)
        if self.r.random() < 0.03:
            return self.typed(t, scope, depth)
        if t[0] == "u":
            return f"({self.typed(t, scope, depth)} % {n})"
        # The remainder is above -n, so this is from 0 to n - 1; in i64, which holds it.
        return f"((({self.typed(t, scope, depth)} as i64) % {n} + {n}) % {n})"

    def places(self, t, scope, mutable=False):
        """Paths to values of type `t` reachable from the variables."""
        found = []

        def walk(path, have, depth):
            if have == t:
                found.append(path)
            if depth == 0:
                return
            if isinstance(have, str) and have in self.structs:
                for f, ft in self.structs[have]:
                    walk(f"{path}.{f}", ft, depth - 1)
            elif have[0] == "arr" and not isinstance(have, str):
                walk(f"{path}[{self.r.randrange(have[2])}]", have[1], depth - 1)
            elif have[0] == "pair" and not isinstance(have, str):
                walk(f"{path}.a", have[1], depth - 1)
                walk(f"{path}.b", have[2], depth - 1)

        for name, (have, can) in scope.items():
            if can or not mutable:
                walk(name, have, 2)
        return found

    def expr(self, t, scope, depth):
        places = self.places(t, scope)
        if places and self.r.random() < (0.45 if depth > 0 else 0.85):
            return self.r.choice(places)
        if depth <= 0:
            return self.leaf(t, scope)
        pick = self.r.random()
        if pick < 0.08:
            return f"(if {self.expr('bool', scope, depth - 1)} {{ {self.expr(t, scope, depth - 1)} }} else {{ {self.expr(t, scope, depth - 1)} }})"
        if pick < 0.2:
            call = self.call(t, scope, depth)
            if call:
                return call
        if pick < 0.27:
            name = self.name("t")
            inner = self.type(1)
            value = self.typed(inner, scope, depth - 1)
            return f"{{ let {name}: {self.text(inner)} = {value}; {self.expr(t, {**scope, name: (inner, False)}, depth - 1)} }}"
        if pick < 0.33:
            arrays = [(n, h) for n, (h, _) in scope.items() if not isinstance(h, str) and h[0] == "arr" and h[1] == t]
            if arrays:
                n, h = self.r.choice(arrays)
                return f"{n}[{self.index(scope, depth - 1, h[2])}]"
        if pick < 0.38 and self.enums:
            enum = self.r.choice(list(self.enums))
            return "(" + self.match(enum, scope, depth - 1, lambda inner: self.expr(t, inner, depth - 2)) + ")"
        if pick < 0.42:
            return f"pick({self.expr('bool', scope, depth - 1)}, {self.typed(t, scope, depth - 1)}, {self.typed(t, scope, depth - 1)})"
        return self.operation(t, scope, depth)

    def typed(self, t, scope, depth):
        """An expression whose type does not have to be guessed from its place."""
        name = self.name("t")
        return f"{{ let {name}: {self.text(t)} = {self.expr(t, scope, depth)}; {name} }}"

    def leaf(self, t, scope):
        if t in SCALARS:
            return self.literal(t)
        if t == "String":
            return f"String.from({self.r.choice(['\"\"', '\"a\"', '\"train\"', '\"voie ferrée\"', '\"🚂 €\"'])})"
        if t in self.structs:
            return f"{t} {{ {', '.join(f'{f}: {self.expr(ft, scope, 0)}' for f, ft in self.structs[t])} }}"
        if t in self.enums:
            v, fields = self.r.choice(self.enums[t])
            return f"{t}.{v}" + (f"({', '.join(self.expr(ft, scope, 0) for ft in fields)})" if fields else "")
        if t[0] == "arr":
            if self.r.random() < 0.3:
                return f"[{self.expr(t[1], scope, 0)}; {t[2]}]"
            return f"[{', '.join(self.expr(t[1], scope, 0) for _ in range(t[2]))}]"
        if t[0] == "vec":
            n = self.r.randint(0, 4)
            return "Vec.new()" if n == 0 else f"Vec.from([{', '.join(self.expr(t[1], scope, 0) for _ in range(n))}])"
        if t[0] == "pair":
            return f"Pair {{ a: {self.expr(t[1], scope, 0)}, b: {self.expr(t[2], scope, 0)} }}"
        if t[0] == "res":
            ok = self.r.random() < 0.7
            return f"Result.{'Ok' if ok else 'Err'}({self.expr(t[1 if ok else 2], scope, 0)})"
        return "Option.None" if self.r.random() < 0.3 else f"Option.Some({self.expr(t[1], scope, 0)})"

    def operation(self, t, scope, depth):
        d = depth - 1
        r = self.r.random()
        if t in INTS:
            if r < 0.5:
                op = self.r.choice(["+", "-", "*"])
                a, b = self.small(t, scope, d), self.small(t, scope, d)
                if op == "-" and t[0] == "u":
                    return f"({a} + {b})"
                return f"({a} {op} {b})"
            if r < 0.6:
                return f"({self.expr(t, scope, d)} {self.r.choice(['/', '%'])} {self.r.choice(['2', '3', '7', '8', '10', '64', '100'])})"
            if r < 0.64:
                return f"({self.expr(t, scope, d)} {self.r.choice(['+', '-', '*', '/', '%'])} {self.expr(t, scope, d)})"
            if r < 0.68 and t[0] == "i":
                return f"(-{self.small(t, scope, d)})"
            if r < 0.86:
                other = self.r.choice(INTS)
                low, high = bounds(t)
                from_low, from_high = bounds(other)
                if self.r.random() < 0.04 or (low <= from_low and from_high <= high):
                    return f"({self.typed(other, scope, d)} as {t})"
                inner = self.typed(other, scope, d)
                value = f"({inner} % 100)" if from_low == 0 else f"(({inner} % 50 + 50) % 50)"
                return f"({value} as {t})"
            if r < 0.9:
                return f"({self.typed('bool', scope, d)} as {t})"
            if r < 0.95 and t in ("u32", "i32", "i64", "u64"):
                return f"({self.typed('char', scope, d)} as {t})"
            if t in ("i64", "i32") and self.r.random() < 0.4:
                have = self.r.choice(["bool", "i64", "u8", "String"] + list(self.structs))
                return f"({{ let q: {have} = {self.expr(have, scope, d)}; q.weigh({self.expr('i32', scope, d)} % 100) }} as {t})"
            if t == "u8" and self.r.random() < 0.5:
                return f"{{ let q: String = {self.expr('String', scope, d)}; if q.len() > 2 {{ q.byte({self.expr('u64', scope, d)} % 3) }} else {{ 1 }} }}"
            if t == "u64":
                if self.r.random() < 0.5:
                    return f"{{ let s: String = {self.expr('String', scope, d)}; s.len() }}"
                vec = ("vec", self.type(1))
                name = self.name("t")
                return f"{{ let {name}: {self.text(vec)} = {self.expr(vec, scope, d)}; {name}.len() }}"
            return self.literal(t)
        if t == "bool":
            if r < 0.5:
                i = self.r.choice(INTS + ["f64", "f32"])
                return f"({self.typed(i, scope, d)} {self.r.choice(['==', '!=', '<', '<=', '>', '>='])} {self.expr(i, scope, d)})"
            if r < 0.75:
                return f"({self.expr('bool', scope, d)} {self.r.choice(['&&', '||'])} {self.expr('bool', scope, d)})"
            if r < 0.87:
                return f"(!{self.expr('bool', scope, d)})"
            return f"{{ let l: String = {self.expr('String', scope, d)}; let r: String = {self.expr('String', scope, d)}; l {self.r.choice(['==', '!='])} r }}"
        if t in ("f64", "f32"):
            if r < 0.65:
                return f"({self.expr(t, scope, d)} {self.r.choice(['+', '-', '*', '/'])} {self.expr(t, scope, d)})"
            if r < 0.75:
                return f"(-{self.expr(t, scope, d)})"
            other = self.r.choice(INTS + ["f64", "f32"])
            return f"({self.typed(other, scope, d)} as {t})"
        if t == "char":
            return f"(({self.typed('u8', scope, d)} % 26 + 97) as char)"
        if t == "String":
            # Only a short text grows. In a loop `v = v + v` would otherwise
            # double it each time and need more memory than there is.
            if r < 0.5:
                name = self.name("t")
                parts = "".join(
                    f" if {name}.len() < 400 {{ {name}.{self.r.choice(['push_str(' + self.expr('String', scope, d - 1) + ')', 'push(' + self.expr('char', scope, d - 1) + ')'])}; }}"
                    for _ in range(self.r.randint(1, 3))
                )
                return f"{{ let mut {name}: String = {self.expr('String', scope, d)};{parts} {name} }}"
            names, lets = [], ""
            for _ in range(self.r.randint(1, 3)):
                part = self.r.choice(SCALARS + ["String"])
                n = self.name("t")
                if part == "String":
                    lets += f"let mut {n}: String = {self.expr(part, scope, d)}; if {n}.len() > 400 {{ {n} = String.new(); }} "
                else:
                    lets += f"let {n}: {part} = {self.expr(part, scope, d)}; "
                names.append(n)
            n = self.name("t")
            return f"{{ {lets}let {n}: String = \"<{' '.join('{' + x + '}' for x in names)}>\"; {n} }}"
        return self.leaf(t, scope)

    def call(self, t, scope, depth):
        found = [f for f in self.funcs if f[2] == t and self.affordable(f[3])]
        if found and self.r.random() < 0.7:
            name, args, _, cost = self.r.choice(found)
            self.spent += self.cost * cost
            return f"{name}({', '.join(self.expr(a, scope, depth - 1) for a in args)})"
        found = []
        for s, methods in self.methods.items():
            for m in methods:
                if m[3] == t and not m[1]:
                    found += [(p, m) for p in self.places(s, scope)]
        if found:
            place, m = self.r.choice(found)
            return f"{place}.{m[0]}({', '.join(self.expr(a, scope, depth - 1) for a in m[2])})"
        return None

    def affordable(self, cost):
        return self.spent + self.cost * cost <= self.limit

    def match(self, enum, scope, depth, body):
        arms = []
        variants = self.enums[enum]
        rest = self.r.random() < 0.3 and len(variants) > 1
        for v, fields in variants[:-1] if rest else variants:
            inner, names = dict(scope), []
            for ft in fields:
                if self.r.random() < 0.2:
                    names.append("_")
                    continue
                n = self.name("m")
                names.append(n)
                inner[n] = (ft, False)
            head = f"{enum}.{v}" + (f"({', '.join(names)})" if fields else "")
            arms.append(f"{head} => {{ {body(inner)} }}")
        if rest:
            arms.append(f"_ => {{ {body(scope)} }}")
        return f"match {self.typed(enum, scope, depth)} {{ {', '.join(arms)} }}"

    # ---- statements --------------------------------------------------------

    def show(self, value, t, depth=0):
        """Statements that print all of `value`, a path."""
        if t in SCALARS or t == "String":
            return [f"say({value});"]
        if t in self.structs:
            return [line for f, ft in self.structs[t] for line in self.show(f"{value}.{f}", ft, depth + 1)]
        if t in self.enums:
            arms = []
            for i, (v, fields) in enumerate(self.enums[t]):
                names = [self.name("m") for _ in fields]
                inner = " ".join([f'say("{v}");'] + [l for n, ft in zip(names, fields) for l in self.show(n, ft, depth + 1)])
                arms.append(f"{t}.{v}" + (f"({', '.join(names)})" if fields else "") + f" => {{ {inner} }}")
            return [f"match {value} {{ {', '.join(arms)} }}"]
        n = self.name("e")
        inner = " ".join(self.show(n, t[1], depth + 1))
        if t[0] == "pair":
            return self.show(f"{value}.a", t[1], depth + 1) + self.show(f"{value}.b", t[2], depth + 1)
        if t[0] == "res":
            m = self.name("e")
            bad = " ".join(self.show(m, t[2], depth + 1))
            return [f'match {value} {{ Result.Ok({n}) => {{ {inner} }}, Result.Err({m}) => {{ say("err"); {bad} }} }}']
        if t[0] == "vec" and self.r.random() < 0.3:
            return [f"for {n} in {value}.slice({value}.len() / 3, {value}.len()) {{ {inner} }}"]
        if t[0] == "opt":
            return [f'match {value} {{ Option.Some({n}) => {{ {inner} }}, Option.None => {{ say("none"); }} }}']
        return [f"for {n} in {value} {{ {inner} }}"]

    def block(self, scope, depth, count):
        """The lines of a block; what it declares ends with it."""
        scope = dict(scope)
        out = []
        for _ in range(count):
            out += self.statement(scope, depth)
        return out

    def indented(self, lines):
        return ["    " + line for line in lines]

    def repeated(self, times, write):
        before, loop = self.cost, self.loop
        self.cost *= times
        self.loop += 1
        lines = write()
        self.cost, self.loop = before, loop
        return lines

    def statement(self, scope, depth):
        r = self.r.random()
        self.spent += self.cost
        few = self.r.randint(1, 3)
        if r < 0.3 or not scope:
            t, n, mutable = self.type(), self.name("v"), self.r.random() < 0.6
            line = f"let {'mut ' if mutable else ''}{n}: {self.text(t)} = {self.expr(t, scope, 3)};"
            scope[n] = (t, mutable)
            return [line]
        if r < 0.48:
            t = self.r.choice([h for h, _ in scope.values()] + INTS)
            places = self.places(t, scope, True)
            if not places:
                return []
            place = self.r.choice(places)
            if t in INTS and self.r.random() < 0.5:
                if self.r.random() < 0.9:
                    # Kept small first, so that it seldom overflows in a loop.
                    return [f"{place} = {place} % {self.r.choice([3, 5, 50])};", f"{place} {self.r.choice(['+=', '*='])} {self.expr(t, {}, 1)} % 2;"]
                return [f"{place} {self.r.choice(['+=', '-=', '*='])} {self.expr(t, scope, 1)};"]
            return [f"{place} = {self.expr(t, scope, 3)};"]
        if r < 0.56:
            found = []
            for n, (h, can) in scope.items():
                if can and not isinstance(h, str) and h[0] == "vec":
                    found.append((n, h))
            if not found:
                return []
            n, h = self.r.choice(found)
            change = self.r.random()
            if change < 0.55:
                return [f"if {n}.len() < 40 {{ {n}.push({self.expr(h[1], scope, 2)}); }}"]
            if change < 0.75:
                return [f"if {n}.len() > 0 {{ {n}.pop(); }}"]
            return [f"if {n}.len() > 0 {{ {n}[{self.expr('u64', scope, 1)} % {n}.len()] = {self.expr(h[1], scope, 2)}; }}"]
        if r < 0.62:
            found = [(p, m) for s, ms in self.methods.items() for m in ms if m[1] for p in self.places(s, scope, True)]
            if not found:
                return []
            place, m = self.r.choice(found)
            return [f"{place}.{m[0]}({', '.join(self.expr(a, scope, 1) for a in m[2])});"]
        if r < 0.72:
            n = self.r.choice(list(scope))
            return self.show(n, scope[n][0]) if self.affordable(5) else []
        if depth <= 0:
            return []
        if r < 0.82:
            lines = [f"if {self.expr('bool', scope, 2)} {{"] + self.indented(self.block(scope, depth - 1, few))
            if self.r.random() < 0.6:
                lines += ["} else {"] + self.indented(self.block(scope, depth - 1, few))
            return lines + ["}"]
        times = self.r.choice([2, 3, 5, 9])
        if not self.affordable(times * 10):
            return []
        if r < 0.9:
            t, n = self.r.choice(INTS), self.name("i")
            low = self.r.randint(0, 3)
            if t[0] == "i" and self.r.random() < 0.3:
                low = -low
            head = f"for {n} in {low}..{low + times}" if self.r.random() < 0.6 else f"for {n} in {low}..={low + times - 1}"
            a = f"let {n}: {t} = {n}x as {t};"
            head = head.replace(f"for {n} ", f"for {n}x ")
            return [head + " {", "    " + a] + self.indented(
                self.repeated(times, lambda: self.block({**scope, n: (t, False)}, depth - 1, few + 1))
            ) + ["}"]
        if r < 0.95:
            n = self.name("w")
            t = self.r.choice(["u8", "i32", "u64", "i64"])
            jump = [f"if {self.expr('bool', scope, 1)} {{ {self.r.choice(['break', 'continue'])}; }}"] if self.r.random() < 0.5 else []
            return [f"let mut {n}: {t} = 0;", f"while {n} < {times} {{", f"    {n} += 1;"] + self.indented(
                self.repeated(times, lambda: self.block({**scope, n: (t, False)}, depth - 1, few) + jump + self.block(scope, depth - 1, 1))
            ) + ["}"]
        if self.result is not None and not isinstance(self.result, str) and self.result[0] == "res" and self.r.random() < 0.6:
            t, n = self.type(1), self.name("v")
            line = f"let {n}: {self.text(t)} = {{ let q: {self.text(('res', t, self.result[2]))} = {self.expr(('res', t, self.result[2]), scope, 2)}; q }}?;"
            scope[n] = (t, False)
            return [line]
        if self.result is not None and self.r.random() < 0.4:
            return [f"if {self.expr('bool', scope, 2)} {{ return {self.expr(self.result, scope, 2)}; }}"]
        if self.enums:
            enum = self.r.choice(list(self.enums))
            return [self.match(enum, scope, 1, lambda inner: " ".join(self.block(inner, 0, 2))) ]
        return []

    # ---- the program --------------------------------------------------------

    def function(self, head, args, result, receiver=None):
        """A function or method with a body; returns its lines and its cost."""
        scope = {}
        words = []
        if receiver:
            words.append(receiver[1])
            scope["self"] = (receiver[0], receiver[1] == "&mut self")
        for t in args:
            n = self.name("p")
            mutable = self.r.random() < 0.2
            scope[n] = (t, mutable)
            words.append(f"{'mut ' if mutable else ''}{n}: {self.text(t)}")
        self.result, self.cost, self.spent, self.limit = result, 1, 0, 400
        body = []
        for _ in range(self.r.randint(1, 6)):
            body += self.statement(scope, 2)
        tail = [self.typed(result, scope, 3)] if result else []
        self.result = None
        arrow = f" -> {self.text(result)}" if result else ""
        return [f"{head}({', '.join(words)}){arrow} {{"] + self.indented(body + tail) + ["}"], self.spent + 1

    def program(self):
        out = [
            "fn pick<T>(first: bool, a: T, b: T) -> T { if first { a } else { b } }",
            "struct Pair<A, B> { a: A, b: B }",
            "trait Weigh { fn base(&self) -> i32; fn weigh(&self, by: i32) -> i32 { self.base() * 3 + by } }",
            "impl Weigh for bool { fn base(&self) -> i32 { if self { 1 } else { 2 } } }",
            "impl Weigh for i64 { fn base(&self) -> i32 { (self % 1000) as i32 } fn weigh(&self, by: i32) -> i32 { by - self.base() } }",
            "impl Weigh for u8 { fn base(&self) -> i32 { self as i32 } }",
            "impl Weigh for String { fn base(&self) -> i32 { (self.len() % 1000) as i32 } }",
        ]
        for _ in range(self.r.randint(0, 3)):
            n = self.name("S")
            fields = [(f"f{i}", self.type(1)) for i in range(self.r.randint(1, 5))]
            out.append(f"struct {n} {{ {', '.join(f'{f}: {self.text(t)}' for f, t in fields)} }}")
            self.structs[n] = fields
        for _ in range(self.r.randint(0, 2)):
            n = self.name("E")
            variants = [(f"V{i}", [self.type(1) for _ in range(self.r.randint(0, 3))]) for i in range(self.r.randint(1, 4))]
            out.append("enum " + n + " { " + ", ".join(v + (f"({', '.join(self.text(t) for t in ts)})" if ts else "") for v, ts in variants) + " }")
            self.enums[n] = variants
        for s in self.structs:
            out.append(f"impl Weigh for {s} {{ fn base(&self) -> i32 {{ {self.r.randint(0, 99)} }} }}")
        for s in self.structs:
            lines, methods = [], []
            for _ in range(self.r.randint(0, 2)):
                mutates = self.r.random() < 0.5
                args = [self.type(1) for _ in range(self.r.randint(0, 2))]
                result = None if mutates else self.type(1)
                n = self.name("go")
                body, _ = self.function(f"fn {n}", args, result, (s, "&mut self" if mutates else "&self"))
                lines += self.indented(body)
                methods.append((n, mutates, args, result))
            if lines:
                out += [f"impl {s} {{"] + lines + ["}"]
            self.methods[s] = methods
        for _ in range(self.r.randint(1, 5)):
            args = [self.type() for _ in range(self.r.randint(0, 4))]
            result = self.type() if self.r.random() < 0.85 else ("res", self.type(1), self.r.choice(["u8", "String", "i64"]))
            n = self.name("fun")
            body, cost = self.function(f"fn {n}", args, result)
            out += body
            self.funcs.append((n, args, result, cost))
        self.cost, self.spent, self.limit = 1, 0, 20000
        scope, body = {}, []
        for _ in range(self.r.randint(6, 16)):
            body += self.statement(scope, 3)
        for n, (t, _) in scope.items():
            body += self.show(n, t)
        return "\n".join(out + ["depart {"] + self.indented(body) + ["}"]) + "\n"


def run(args, seconds=60, **more):
    try:
        done = subprocess.run(args, stdin=subprocess.DEVNULL, capture_output=True, timeout=seconds, **more)
    except subprocess.TimeoutExpired:
        return None, "", f"no end after {seconds} s"
    return done.returncode, done.stdout.decode("utf-8", "replace"), done.stderr.decode("utf-8", "replace")


def compilers(args):
    trainself = os.path.abspath(args.trainself)
    found = {b: [trainself, "--backend", b] for b in args.backends.split(",")}
    if args.trainc:
        found["trainc"] = [os.path.abspath(args.trainc)]
    return found


def judge(source, tools, work):
    """What is wrong with the program, as (kind, details); (None, end) if nothing."""
    path = os.path.join(work, "case.train")
    with open(path, "w", encoding="utf-8") as f:
        f.write(source)
    seen = {}
    for name, command in tools.items():
        exe = os.path.join(work, f"case-{name}")
        code, out, err = run([command[0], path, "-o", exe, *command[1:]], 120)
        if code != 0:
            why = re.findall(r"T\d{4}", out + err)
            seen[name] = ("refused", tuple(why) or (out + err)[:500])
            if code not in (1, 2):
                panic = re.findall(r"panic: ([a-z ]+)", err) or [f"exit {code}"]
                return f"{name} crashed ({panic[0]})", f"{out}{err}"[:3000]
            continue
        code, out, err = run([exe], env={**os.environ, "TRAIN_STATS": "1"})
        os.remove(exe)
        panic = re.findall(r"train: panic: .*", err)
        if name != "trainc" and code == 0 and "live strings=0 vecs=0 boxes=0" not in err:
            return f"{name} leaks", err
        # A position in a message names the file as the compiler was given it.
        seen[name] = (code, out, [os.path.basename(p) if "/" in p else p for p in panic])
    first, *others = seen.items()
    for other in others:
        if other[1] != first[1]:
            a, b = first[1], other[1]
            detail = f"{first[0]}: {str(a)[:1500]}\n{other[0]}: {str(b)[:1500]}"
            for (name, one), (_, two) in ((first, other), (other, first)):
                if one[0] == "refused" and two[0] != "refused":
                    return f"only {name} refuses it: {one[1][0]}", detail
            what = "refusal" if a[0] == "refused" else "exit status" if a[0] != b[0] else "output" if a[1] != b[1] else "panic"
            return f"{first[0]} and {other[0]} differ in {what}", detail
    if first[1][0] == "refused":
        return "refused by all", str(first[1][1])
    if first[1][0] not in (0, 101):
        return f"exit status {first[1][0]}", ""
    return None, first[1][0]


def groups(text):
    """The balanced (...), {...} and [...] of `text`, longest first."""
    found, open_at = [], []
    for i, c in enumerate(text):
        if c in "({[":
            open_at.append(i)
        elif c in ")}]" and open_at:
            found.append((open_at.pop(), i + 1))
    return sorted(found, key=lambda g: g[0] - g[1])


def minimise(source, kind, tools, work):
    """Shorten the program while the same thing is wrong with it."""

    def still(text):
        return judge(text, tools, work)[0] == kind

    before = None
    while before != source:
        before = source
        lines = source.split("\n")
        size = max(1, len(lines) // 2)
        while size >= 1:
            at = 0
            while at < len(lines):
                less = lines[:at] + lines[at + size:]
                if still("\n".join(less)):
                    lines = less
                else:
                    at += 1 if size < 4 else size // 2
            size //= 2
        source = "\n".join(lines)
        # An expression becomes a constant, or the last expression inside it.
        done = 0
        while True:
            for n, (start, end) in enumerate(groups(source)):
                if n < done or end - start < 4:
                    continue
                inside = source[start + 1:end - 1]
                parts = [inside, *(inside[a:b] for a, b in groups(inside)[:3])]
                for new in ["", "0", "true", "0.0", "()", "{}", "Option.None", "Vec.new()", *parts]:
                    less = source[:start] + new + source[end:]
                    if len(new) < end - start and still(less):
                        source = less
                        break
                else:
                    done = n + 1
                    continue
                break
            else:
                break
    return source


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("trainself")
    parser.add_argument("--trainc")
    parser.add_argument("--backends", default="clang,native")
    parser.add_argument("--count", type=int, default=200)
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--first", type=int, default=0, help="number of the first program")
    parser.add_argument("--jobs", type=int, default=min(8, os.cpu_count() or 1))
    parser.add_argument("--keep", default=os.path.join(ROOT, "target", "differential-fuzz"))
    parser.add_argument("--minimise", action="store_true")
    parser.add_argument("--print", action="store_true", help="print the programs instead")
    args = parser.parse_args()
    tools = compilers(args)
    numbers = range(args.first, args.first + args.count)
    if args.print:
        for i in numbers:
            print(Maker(f"{args.seed}:{i}").program())
        return 0

    def one(i):
        source = Maker(f"{args.seed}:{i}").program()
        with tempfile.TemporaryDirectory() as work:
            kind, detail = judge(source, tools, work)
            if kind and args.minimise:
                source = minimise(source, kind, tools, work)
                detail = judge(source, tools, work)[1]
        return i, kind, detail, source

    ends = {0: 0, 101: 0}
    failed = 0
    with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
        for i, kind, detail, source in pool.map(one, numbers):
            if kind is None:
                ends[detail] += 1
                continue
            failed += 1
            os.makedirs(args.keep, exist_ok=True)
            path = os.path.join(args.keep, f"{args.seed}-{i}.train")
            with open(path, "w", encoding="utf-8") as f:
                f.write(source)
            print(f"FAIL {path}: {kind}\n{detail}\n", flush=True)
    print(f"{args.count} programs: {ends[0]} ended normally, {ends[101]} panicked alike, {failed} failed")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
