//! The self-hosted LLVM IR backend (`selfhost/src/llvm.carriage`, D-065)
//! against `trainc`. Each program is compiled by the self-hosted LLVM driver to
//! textual IR and built with clang together with the runtime in
//! `selfhost/rt`: `rt.carriage` (Train, compiled to IR by this same backend in
//! library mode) and the IR files `arith.ll`, `mem.ll`, `exit.ll` and one
//! platform file. No C is compiled for the programs under test. Each one is
//! run and compared with the same
//! program compiled by `trainc`: identical stdout and exit status (and, for
//! panics, the same message). The ownership programs also run under
//! `TRAIN_STATS` and must end with no live strings, vecs or boxes.
//!
//! A program the backend does not port yet is rejected by the driver with
//! `T0099` and no IR; it is counted as rejected, never as passed. clang is
//! found through `TRAIN_CLANG`, then `clang` on `PATH`, then
//! `C:\Program Files\LLVM\bin\clang.exe`; without it the test prints
//! `skipped: clang not found` and returns.
use std::io::Write;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

// Program corpora copied from selfhost.rs, selfhost_ownership.rs,
// selfhost_generics.rs and selfhost_traits.rs.
const SCALAR_PROGRAMS: &[&str] = &[
        "fn fib(n:i64)->i64 { if n<2 {n} else {fib(n-1)+fib(n-2)} } depart { say(fib(10)); }",
        "depart { let mut x=4; { let a=&mut x; a*=3; } let b=move x; say(b); say(false && 1/0==0); }",
        "depart { let x = -9223372036854775808; say(x); say(x-1); }",
        "depart { say(9223372036854775807 * 2); }",
        "depart { say(1 / 0); }",
        "depart { let mut i=0; let mut s=0; while i<10 { s+=i; i+=1; } say(s); }",
        "depart { let mut i=1; let mut f=1; while i<=10 { f*=i; i+=1; } say(f); }",
        "depart { let mut i=0; loop { i+=1; if i>=5 { break; } } say(i); }",
        "depart { let mut i=0; let mut s=0; loop { i+=1; if i>10 { break; } if i==3 { continue; } s+=i; } say(s); }",
        "depart { let c: char = 'A'; say(c); say(c == 'z'); say('z' == 'z'); }",
        "depart { say('é'); say('π'); say('🚀'); }",
        "struct P { x: i64, y: i64 } depart { let mut p = P { y: 2, x: 1 }; p.x += 40; say(p.x); say(p.y); }",
        "struct A { n: i64 } struct B { a: A, m: i64 } depart { let b = B { a: A { n: 5 }, m: 7 }; say(b.a.n); say(b.m); say(b.a.n * b.m); }",
        "struct P { x: i64, flag: bool } fn mk(v: i64) -> P { P { x: v, flag: v > 0 } } depart { let p = mk(41); say(p.x); say(p.flag); }",
        "enum E { A, B } depart { let e = E.B; let n = match e { E.A => 10, E.B => 20 }; say(n); }",
        "enum E { N, S(i64) } depart { let e = E.S(7); let n = match e { E.N => 0, E.S(v) => v * 2 }; say(n); }",
        "depart { let x = 3; let n = match x { 1 => 100, _ => 200 }; say(n); }",
        "depart { let b = false; let n = match b { true => 1, false => 0 }; say(n); }",
        "enum E { P(i64, bool) } depart { let e = E.P(5, true); let n = match e { E.P(a, flag) => { if flag { a } else { 0 } } }; say(n); }",
        r#"depart { say("hello"); }"#,
        r#"depart { let x = 7; let b = true; say("x={x} b={b}"); }"#,
        r#"depart { let mut s = String.new(); s.push_str("ab"); s.push_str("cd"); say(s); say(s.len()); }"#,
        r#"depart { let mut s = String.from("a"); s.push('z'); s.push('!'); say(s); }"#,
        r#"depart { let a = String.from("x"); say(a == String.from("x")); say(a == String.from("y")); }"#,
        r#"depart { let c = 'Q'; let s = String.from("hi"); say("c={c} s={s}"); }"#,
        "depart { say(\"caf\u{e9} \u{2615}\"); }",
        "depart { let v = Vec.from([10, 20, 30]); say(v.len()); say(v[0]); say(v[2]); }",
        "depart { let mut v = Vec.from([1]); v.push(2); v.push(3); say(v.len()); say(v[1]); }",
        "depart { let mut v: Vec<i64> = Vec.new(); v.push(5); v.push(7); say(v[0] + v[1]); }",
        "depart { let mut v = Vec.from([1, 2, 3]); v[1] = 9; v[2] += 10; say(v[0]); say(v[1]); say(v[2]); }",
        "depart { let v = Vec.from([true, false]); say(v[0]); say(v[1]); }",
        "depart { let mut v = Vec.from([10, 20, 30]); let a = v.pop(); let b = v.pop(); say(a); say(b); say(v.len()); }",
        "depart { let mut s = 0; for i in 0..5 { s += i; } say(s); }",
        "depart { let mut s = 0; for i in 1..=4 { s += i; } say(s); }",
        "depart { let mut s = 0; for i in 0..5 { if i == 3 { break; } s += i; } say(s); }",
        "depart { let mut s = 0; for i in 0..5 { if i == 2 { continue; } s += i; } say(s); }",
        "depart { let n = 4; let mut p = 1; for _ in 0..n { p *= 2; } say(p); }",
        "depart { let mut s = 0; for i in 2..2 { s += i; } say(s); }",
        r#"struct C { n: i64 } impl C { fn new(n: i64) -> C { Self { n: n } } fn get(&self) -> i64 { self.n } fn bump(&mut self, d: i64) { self.n += d; } fn take(self) -> i64 { self.n * 2 } } depart { let mut c = C.new(1); c.bump(2); say(c.get()); say(c.take()); }"#,
        r#"struct W { c: i64 } struct O { w: W, k: i64 } impl W { fn inc(&mut self, by: i64) { self.c += by; } fn val(&self) -> i64 { self.c } } depart { let mut o = O { w: W { c: 1 }, k: 5 }; o.w.inc(10); o.w.inc(o.k); say(o.w.val()); say(o.k); }"#,
        r#"struct P { x: i64, y: i64 } impl P { fn sum(&self) -> i64 { self.x + self.y } fn shift(&mut self, d: i64) { self.x += d; self.y += d; } fn twice(&mut self) { self.shift(1); self.shift(1); } fn mk(a: i64) -> Self { P { x: a, y: a } } } fn sum(p: i64) -> i64 { p + 100 } depart { let mut p = P.mk(3); p.twice(); say(p.sum()); say(sum(1)); }"#,
        r#"struct S { n: i64 } impl S { fn bad(&self) -> i64 { 1 / (self.n - self.n) } } depart { let s = S { n: 1 }; say(s.bad()); }"#,
        "depart { let v = Vec.from([1, 2, 3, 4]); let s = v.slice(1, 3); say(s.len()); say(s[0]); say(s[1]); }",
        "depart { let mut v = Vec.from([1, 2, 3]); let s = v.slice(0, 3); v[0] = 9; v.push(4); say(s[0]); say(s.len()); say(v.len()); }",
        "depart { let v = Vec.from([5, 6, 7]); let mut t = 0; for x in v.slice(0, v.len()) { t += x; } say(t); say(v.len()); }",
        "depart { let v = Vec.from([5, 6, 7]); let mut t = 0; for x in v { if x == 6 { continue; } t += x; } say(t); }",
        "depart { let mut v = Vec.from([1, 2]); let mut n = 0; for x in v { v.push(x); n += 1; } say(n); say(v.len()); }",
        "depart { let v = Vec.from([1, 2, 3]); let s = v.slice(1, 1); say(s.len()); for x in s { say(x); } }",
        "depart { let v = Vec.from([true, false]); for b in v.slice(0, 2) { say(b); } }",
        "depart { let v = Vec.from(['a', 'b', 'c']); for c in v.slice(1, 3) { say(c); } }",
        r#"depart { let s = String.from("hello"); say(s.slice(1, 4)); say(s.slice(0, 0).len()); say(s.slice(2, 5)); }"#,
        r#"depart { let s = String.from("café!"); say(s.slice(0, 3)); say(s.slice(5, 6)); }"#,
        r#"depart { let mut v: Vec<String> = Vec.new(); v.push(String.from("ab")); v.push(String.from("cd")); say(v[1]); say(v.len()); let t = v.pop(); say(t); }"#,
        r#"depart { let v = Vec.from([String.from("x"), String.from("yy")]); for s in v { say(s); say(s.len()); } }"#,
        r#"depart { let v = Vec.from([String.from("x"), String.from("yy"), String.from("z")]); let w = v.slice(1, 3); say(w.len()); say(w[0]); for s in w { say(s); } }"#,
        "struct P { x: i64, y: i64 } depart { let mut v: Vec<P> = Vec.new(); v.push(P { x: 1, y: 2 }); v.push(P { x: 3, y: 4 }); let p = v[1]; say(p.x + p.y); say(v.len()); }",
        "struct P { x: i64, y: i64 } depart { let v = Vec.from([P { x: 1, y: 2 }, P { x: 5, y: 6 }]); let mut t = 0; for p in v.slice(0, 2) { t += p.x * p.y; } say(t); }",
        "struct P { x: i64 } depart { let mut v = Vec.from([P { x: 1 }]); v[0] = P { x: 8 }; let p = v.pop(); say(p.x); say(v.len()); }",
        "enum E { A, B(i64) } depart { let v = Vec.from([E.B(4), E.A, E.B(9)]); let mut t = 0; for e in v { t += match e { E.A => 100, E.B(n) => n }; } say(t); }",
        "fn mk() -> Vec<i64> { Vec.from([7, 8]) } depart { let v = mk(); say(v[1]); }",
        r#"fn names() -> Vec<String> { Vec.from([String.from("p"), String.from("q")]) } depart { let v = names(); say(v[1]); }"#,
        "fn total(s: Slice<i64>) -> i64 { let mut t = 0; for x in s { t += x; } t } depart { let v = Vec.from([1, 2, 3]); say(total(v.slice(0, 3))); }",
        "depart { let v = Vec.from([1, 2, 3]); let s: Slice<i64> = v.slice(0, 2); say(s.len()); }",
        "enum K { Z, V(i64, i64) } depart { let k = K.V(1, 2); say(k == K.V(1, 2)); say(k == K.V(1, 3)); say(k != K.Z); say(K.Z == K.Z); }",
        "struct P { x: i64, y: bool } struct Q { p: P, c: char } depart { let q = Q { p: P { x: 1, y: true }, c: 'z' }; say(q == Q { p: P { x: 1, y: true }, c: 'z' }); say(q != Q { p: P { x: 2, y: true }, c: 'z' }); }",
        "enum K { Z, V(i64) } struct R { k: K, n: i64 } depart { let r = R { k: K.V(1), n: 0 }; say(r == R { k: K.V(1), n: 0 }); say(r == R { k: K.V(2), n: 0 }); say(r == R { k: K.Z, n: 0 }); }",
        "depart { let x: u8 = 200; let y: u8 = 55; say(x + y); say(x - y); say(x * 1); say(x / 7); say(x % 7); }",
        "depart { let x: u8 = 200; say(x + 100); }",
        "depart { let x: u8 = 3; say(x - 4); }",
        "depart { let x: u8 = 16; say(x * x); }",
        "depart { let x: u8 = 15; say(x * x); say(x * 17); }",
        "depart { let x: u8 = 5; say(x / 0); }",
        "depart { let x: u8 = 5; say(x % 0); }",
        "depart { let x: i8 = -128; say(x); say(x + 127); say(x / 2); }",
        "depart { let x: i8 = -128; say(-x); }",
        "depart { let x: i8 = -128; say(x / -1); }",
        "depart { let x: i8 = -128; say(x - 1); }",
        "depart { let x: i8 = 127; say(x + 1); }",
        "depart { let x: i16 = 100; say(x * x); say(-x); }",
        "depart { let x: i16 = 200; say(x * x); }",
        "depart { let x: u16 = 65535; say(x); say(x - 65535); say(x + 1); }",
        "depart { let x: i32 = 46340; say(x * x); say(x * -x); }",
        "depart { let x: i32 = 46341; say(x * x); }",
        "depart { let x: i32 = -2147483648; say(x); say(x % 3); say(x % -1); }",
        "depart { let x: u32 = 65535; say(x * x); say(x * x - 4294836225); }",
        "depart { let x: u32 = 65536; say(x * x); }",
        "depart { let x: u32 = 4294967295; say(x); say(x / 2); say(x - x); say(x + 1); }",
        "depart { let x: u64 = 18446744073709551615; say(x); say(x / 3); say(x % 10); say(x - 1); say(\"x={x}\"); }",
        "depart { let x: u64 = 18446744073709551615; say(x + 1); }",
        "depart { let x: u64 = 1; say(x - 2); }",
        "depart { let x: u64 = 4294967296; say(x * 4294967295); say(x * 4294967296); }",
        "depart { let x: u64 = 9223372036854775808; say(x); say(x > 5); say(5 < x); say(x >= x); say(x <= 3); say(x == x); say(x != 9223372036854775808); }",
        "depart { let a: u64 = 0; let b: u64 = 18446744073709551615; say(a < b); say(b < a); say(a <= a); say(b >= a); say(b > a); }",
        "depart { let x: u64 = 10; say(x / 0); }",
        "depart { let x: u64 = 10; say(x % 0); }",
        "depart { let x: i64 = 255; say(x as u8); say(x as i8 as i64); }",
        "depart { let x: i64 = 127; say(x as i8); say(x as u16); say(x as u64); say(x as i32 as i64); }",
        "depart { let x: i64 = 128; say(x as i8); }",
        "depart { let x: i64 = -1; say(x as u64); }",
        "depart { let x: i64 = -129; say(x as i8); }",
        "depart { let x: u64 = 18446744073709551615; say(x as i64); }",
        "depart { let x: u64 = 9223372036854775807; say(x as i64); say(x as u64); say(x as u32); }",
        "depart { let x: u64 = 18446744073709551615; say(x as u64); say(x as u32); }",
        "depart { let x: i32 = -5; say(x as i64); say(x as u32); }",
        "depart { let x: i32 = 70000; say(x as u16); }",
        "depart { let x: u32 = 4294967295; say(x as i32); }",
        "depart { let x: u32 = 4294967295; say(x as i64); say(x as u64); }",
        "fn shrink(v: i32) -> u8 { v as u8 } depart { say(shrink(255)); say(shrink(256)); }",
        "depart { say(true as u8); say(false as i64); say('a' as u32); say('a' as u8); say('\u{3b1}' as u8); }",
        "depart { say(65 as u32 as char); let b: u8 = 200; say(b as char); say(128642 as u32 as char); }",
        "depart { say(55296 as u32 as char); }",
        "depart { say(1114112 as u32 as char); }",
        "depart { let mut s = String.new(); s.push(233 as u32 as char); s.push(9731 as u32 as char); say(s); }",
        "struct P { a: u8, b: i32, c: u64 } depart { let mut p = P { a: 250, b: -7, c: 18446744073709551615 }; say(p.a); say(p.b); say(p.c); p.a += 5; say(p.a); p.b *= 3; say(p.b); p.c -= 1; say(p.c); }",
        "struct P { a: u8 } depart { let mut p = P { a: 250 }; p.a += 6; }",
        "struct P { a: u8 } depart { let mut p = P { a: 2 }; p.a -= 3; }",
        "struct P { a: u16, b: u64 } fn mk(x: u16) -> P { P { a: x, b: x as u64 * 100000 } } depart { let p = mk(65000); say(p.a); say(p.b); say(\"{p.a}/{p.b}\"); }",
        "fn add3(a: u8, b: u8, c: u8) -> u8 { a + b + c } depart { say(add3(100, 100, 55)); say(add3(100, 100, 56)); }",
        "fn half(n: u64) -> u64 { n / 2 } depart { say(half(18446744073709551615)); }",
        "fn neg(n: i16) -> i16 { -n } depart { say(neg(5)); say(neg(-32768)); }",
        "fn tri(n: u32) -> u32 { if n == 0 { 0 } else { n + tri(n - 1) } } depart { say(tri(100)); }",
        "enum E { A(u8), B(u64) } depart { let e = E.B(18446744073709551615); let n = match e { E.A(v) => v as u64, E.B(w) => w }; say(n); let f = E.A(250); let m = match f { E.A(v) => v + 5, E.B(_) => 0 }; say(m); }",
        "enum E { A(u8) } depart { let e = E.A(250); let m = match e { E.A(v) => v + 6 }; say(m); }",
        "depart { let x: u8 = 200; let n = match x { 200 => 1, _ => 2 }; say(n); let y: i8 = -5; let m = match y { -5 => 10, _ => 20 }; say(m); let z: u64 = 18446744073709551615; let k = match z { 18446744073709551615 => 7, _ => 8 }; say(k); }",
        "depart { let mut v: Vec<u8> = Vec.new(); v.push(200); v.push(55); say(v[0] + v[1]); say(v[0] + v[1] + 1); }",
        "depart { let v: Vec<u64> = Vec.from([18446744073709551615, 1]); let a: u64 = v[0]; say(a); say(v[1] + 1); say(v.len()); }",
        "depart { let mut v: Vec<i16> = Vec.new(); v.push(-3); v.push(40); v[1] += 100; say(v[0]); say(v[1]); say(v.pop()); say(v.len()); }",
        "depart { let mut v: Vec<u32> = Vec.new(); v.push(4294967295); v[0] += 1; }",
        "depart { let v: Vec<u64> = Vec.from([3, 1, 4, 1, 5, 9, 2, 6]); let mut i: u64 = 0; let mut s: u64 = 0; while i < v.len() { s += v[i]; i += 1; } say(s); say(i); }",
        "depart { let mut v: Vec<u8> = Vec.new(); let mut i: u8 = 0; while i < 10 { v.push(i * 20); i += 1; } let mut j: u64 = 0; while j < v.len() { say(v[j]); j += 1; } }",
        "depart { let v: Vec<u64> = Vec.from([5, 6]); let mut i: u64 = 0; while i <= v.len() { say(v[i]); i += 1; } }",
        "depart { let lo: u8 = 250; let hi: u8 = 255; for i in lo..=hi { say(i); } let mut n: u8 = 0; for i in lo..hi { n += 1; say(i); } say(n); }",
        "depart { let lo: i8 = -128; let hi: i8 = -126; for i in lo..=hi { say(i); } }",
        "depart { let lo: u64 = 18446744073709551613; let hi: u64 = 18446744073709551615; for i in lo..=hi { say(i); } for i in lo..hi { say(i); } }",
        "depart { let lo: u64 = 5; let hi: u64 = 3; for i in lo..=hi { say(i); } for i in lo..hi { say(i); } say(0); }",
        "depart { let mut s: u32 = 0; for i in 0..100 { if i == 50 { continue; } s += i as u32; } say(s); let a: u8 = 250; let b: u8 = 255; for k in a..=b { if k == 252 { continue; } say(k); } }",
        "depart { let x: u8 = 7; say(\"x={x} y={x + 1} c={x as char == 'a'}\"); let big: u64 = 18446744073709551615; say(\"{big}\"); }",
        "struct C { n: u8 } impl C { fn bump(&mut self, d: u8) { self.n += d; } fn get(&self) -> u8 { self.n } } depart { let mut c = C { n: 250 }; c.bump(5); say(c.get()); c.bump(1); }",
        "struct C { n: u64 } impl C { fn half(&self) -> u64 { self.n / 2 } } depart { let c = C { n: 18446744073709551615 }; say(c.half()); }",
        "depart { let v: Vec<u8> = Vec.from([200, 50, 5]); let mut t: u8 = 0; for x in v.slice(0, 3) { t += x; } say(t); }",
        "depart { let v: Vec<u8> = Vec.from([200, 50, 6]); let mut t: u8 = 0; for x in v { t += x; } say(t); }",
        "depart { let v: Vec<u64> = Vec.from([18446744073709551615, 2]); let s = v.slice(0, 2); say(s[0]); say(s[1] + 1); }",
        "struct P { a: u64, b: u8 } depart { let p = P { a: 18446744073709551615, b: 3 }; say(p == P { a: 18446744073709551615, b: 3 }); say(p == P { a: 1, b: 3 }); say(p != P { a: 18446744073709551615, b: 4 }); }",
        r#"unsafe extern "C" fn abs(x: i32) -> i32; depart { let a = unsafe("libc") { abs(-5) }; say(a); }"#,
        r#"unsafe extern "C" fn putchar(c: i32) -> i32; depart { unsafe("libc") { putchar(65); putchar(10); }; say(1); }"#,
        r#"unsafe extern "C" fn llabs(x: i64) -> i64; depart { say(unsafe("libc") { llabs(-7) }); }"#,
        r#"unsafe extern "C" fn srand(s: u32); depart { unsafe("libc") { srand(1); }; say(2); }"#,
        r#"unsafe fn g() -> i64 { 4 } depart { say(unsafe("g") { g() }); }"#,
        r#"unsafe extern "C" fn abs(x: i32) -> i32; depart { unsafe("a") { let f = { abs(-1) }; say(f); }; }"#,
        "fn half(n: i64) -> Option<i64> { if n % 2 == 0 { Option.Some(n / 2) } else { Option.None } } depart { match half(8) { Option.Some(v) => say(v), Option.None => say(0) } match half(3) { Option.Some(v) => say(v), Option.None => say(-1) } }",
        "fn div(a: i64, b: i64) -> Result<i64, bool> { if b == 0 { Result.Err(false) } else { Result.Ok(a / b) } } depart { match div(9, 3) { Result.Ok(v) => say(v), Result.Err(e) => say(e) } match div(1, 0) { Result.Ok(v) => say(v), Result.Err(e) => say(e) } }",
        "enum Option { A, B } depart { let x = Option.A; say(1); }",
        "depart { let x: Option<i64> = Option.None; let y = Option.Some(3); say(x == Option.None); say(y == Option.Some(3)); }",
        r#"fn apply(f: fn(i64) -> i64, x: i64) -> i64 { f(x) } fn double(x: i64) -> i64 { x * 2 } depart { say(apply(|x| x + 1, 2)); say(apply(double, 4)); }"#,
        r#"fn adder(n: i64) -> fn(i64) -> i64 { |x| x + n } depart { let a = adder(5); say(a(10)); }"#,
        r#"fn adder(n: i64) -> fn(i64) -> i64 { |x| x + n } depart { let a = adder(5); let b = adder(50); say(a(1)); say(b(1)); say(a(2)); }"#,
        r#"fn adder(n: i64) -> fn(i64) -> i64 { |x| x + n } fn double(x: i64) -> i64 { x * 2 } fn compose(f: fn(i64) -> i64, g: fn(i64) -> i64) -> fn(i64) -> i64 { |x| g(f(x)) } depart { let h = compose(adder(1), double); say(h(20)); let k = compose(h, h); say(k(1)); }"#,
        r#"depart { let n = 3; let f = |x: i64| x * n; say(f(4)); say(f(5)); }"#,
        r#"depart { let mut n = 5; let f: fn(i64) -> i64 = |x| x + n; n = 9; say(f(1)); say(n); }"#,
        r#"depart { let b = true; let c = 'q'; let f: fn(i64) -> bool = |x| b && x > 2; let g: fn() -> char = || c; say(f(3)); say(f(1)); say(g()); }"#,
        r#"depart { let f: fn(i64) -> i64 = |x| if x > 0 { x } else { 0 - x }; say(f(5)); say(f(-7)); }"#,
        r#"depart { let f: fn(i64) -> i64 = |x| { let y = x * 2; let z = y + 1; z }; say(f(3)); }"#,
        r#"fn count_if(v: Vec<i64>, keep: fn(i64) -> bool) -> i64 { let mut n = 0; for x in v { if keep(x) { n += 1; } } n } depart { let limit = 3; say(count_if(Vec.from([1, 5, 2, 8, 3]), |x| x > limit)); }"#,
        r#"fn greet(name: String) -> fn(String) -> String { |g| { let mut s = String.from("");  s.push_str(g); s.push_str(", "); s.push_str(name); s } } depart { let hello = greet(String.from("Train")); say(hello(String.from("Hello"))); }"#,
        r#"struct P { x: i64, y: i64 } fn app(f: fn(P) -> i64, p: P) -> i64 { f(p) } depart { say(app(|q| q.x + q.y, P { x: 4, y: 5 })); }"#,
        r#"struct P { x: i64, y: i64 } fn mk() -> fn(i64) -> P { |n| P { x: n, y: n * 2 } } depart { let f = mk(); let p = f(7); say(p.x); say(p.y); }"#,
        r#"struct P { x: i64 } depart { let base = P { x: 10 }; let f: fn(i64) -> i64 = |n| base.x + n; say(f(5)); }"#,
        r#"enum E { A, B(i64) } fn pick() -> fn(E) -> i64 { |e| match e { E.A => 100, E.B(n) => n } } depart { let f = pick(); say(f(E.B(4))); say(f(E.A)); }"#,
        r#"depart { let a = 1; let f: fn(i64) -> fn(i64) -> i64 = |x| |y| x + y + a; let g = f(10); say(g(100)); }"#,
        r#"fn twice(f: fn(i64) -> i64, x: i64) -> i64 { f(f(x)) } depart { let k = 3; say(twice(|v| v * k, 2)); }"#,
        r#"depart { let f: fn(i64) = |x| { say(x); say(x + 1); }; f(1); f(5); }"#,
        r#"depart { let mut f: fn(i64) -> i64 = |x| x; f = |y| y + 7; say(f(1)); }"#,
        r#"depart { let mut s = 0; for i in 0..4 { let f: fn(i64) -> i64 = |x| x * i; s += f(2); } say(s); }"#,
        r#"struct S { n: i64 } impl S { fn run(&self, f: fn(i64) -> i64) -> i64 { f(self.n) } fn mk(&self) -> fn(i64) -> i64 { |x| x * 2 } } depart { let s = S { n: 3 }; say(s.run(|x| x * 2)); let g = s.mk(); say(g(21)); }"#,
        r#"struct S { n: i64 } impl S { fn adder(&self) -> fn(i64) -> i64 { let m = self.n; |x| x + m } } depart { let s = S { n: 3 }; let g = s.adder(); say(g(4)); }"#,
        r#"depart { let s = String.from("ab"); let f: fn(String) -> String = |t| { let mut r = String.from(""); r.push_str(s); r.push_str(t); r }; say(f(String.from("cd"))); }"#,
        r#"depart { let mut s = String.from("ab"); let f: fn(String) -> String = |t| { let mut r = String.from(""); r.push_str(s); r.push_str(t); r }; s.push('z'); say(f(String.from("cd"))); say(f(String.from("!"))); say(s); }"#,
        r#"depart { let mut v = Vec.from([1, 2]); let f: fn(i64) -> i64 = |i| v[1] + i; v.push(9); say(f(1)); say(v.len()); }"#,
        r#"fn mk(n: String) -> fn(String) -> String { |g| { let mut s = String.from(""); s.push_str(g); s.push_str(n); s } } depart { let a = mk(String.from("x")); let b = mk(String.from("y")); say(a(String.from("1"))); say(b(String.from("2"))); say(a(String.from("3"))); }"#,
    "depart { let a = [1, 2, 3]; say(a.len()); say(a[1]); }",
    "depart { let mut a = [0; 4]; a[2] = 7; say(a[2]); say(a[0]); }",
    "depart { let a = [10, 20, 30]; let mut t = 0; for x in a { t = t + x; } say(t); }",
    "depart { let a = [1, 2]; let b = a; say(a == b); say(a != [1, 3]); }",
    "depart { let g = [[1, 2], [3, 4]]; say(g[1][0]); }",
    "fn first(a: [i64; 3]) -> i64 { a[0] } depart { say(first([5, 6, 7])); }",
    "fn mk() -> [i64; 2] { [8, 9] } depart { let a = mk(); say(a[1]); }",
    "struct B { v: [i64; 2] } depart { let b = B { v: [1, 2] }; say(b.v[1]); }",
    "depart { let s: str = \"hi\"; say(s); }",
    "fn half(v: i64) -> Result<i64, String> { if v < 0 { return Result.Err(String.from(\"neg\")); } Result.Ok(v / 2) } fn go(v: i64) -> Result<i64, String> { let h = half(v)?; Result.Ok(h + 1) } depart { match go(8) { Result.Ok(x) => say(x), Result.Err(e) => say(e) } match go(-1) { Result.Ok(x) => say(x), Result.Err(e) => say(e) } }",
];

const PANIC_PROGRAMS: &[&str] = &[
    "depart { let v = Vec.from([1, 2]); let s = v.slice(1, 3); say(s.len()); }",
    "depart { let v = Vec.from([1, 2]); let s = v.slice(2, 1); say(s.len()); }",
    "depart { let v = Vec.from([1, 2]); let s = v.slice(0, 2); say(s[2]); }",
    r#"depart { let s = String.from("café"); say(s.slice(0, 4)); }"#,
    r#"depart { let s = String.from("abc"); say(s.slice(2, 5)); }"#,
    "depart { let f: fn(i64) -> i64 = |x| x * 9223372036854775807; say(f(2)); }",
    "depart { let a = [1, 2, 3]; let i = a.len(); say(a[i]); }",
    "depart { let x: i64 = -9223372036854775807 - 1; say(-x); }",
];

const OWNERSHIP_PROGRAMS: &[&str] = &[
    // let b = a copies.
    r#"depart { let a = String.from("x"); let mut b = a; b.push('y'); say(a); say(b); }"#,
    r#"depart { let mut a = String.from("x"); let b = a; a.push('y'); say(a); say(b); }"#,
    // Vec copy.
    "depart { let a = Vec.from([1, 2]); let mut b = a; b.push(3); say(a.len()); say(b.len()); }",
    // Struct literal field takes a copy of a String and of a Vec.
    r#"struct S { n: String } depart { let mut s0 = String.from("a"); let p = S { n: s0 }; s0.push('z'); say(p.n); say(s0); }"#,
    r#"struct S { n: String } depart { let s0 = String.from("a"); let mut p = S { n: s0 }; { let mut t = p.n; t.push('z'); p.n = t; } say(p.n); say(s0); }"#,
    // Function arguments are copies.
    r#"fn grow(s: String) -> String { let mut t = s; t.push('!'); t } depart { let a = String.from("hi"); let b = grow(a); say(a); say(b); }"#,
    r#"fn total(v: Vec<i64>) -> i64 { let mut w = v; w.push(100); w[2] } depart { let a = Vec.from([1, 2]); say(total(a)); say(a.len()); }"#,
    // Vec element reads and writes.
    r#"depart { let v = Vec.from([String.from("p"), String.from("q")]); let mut t = v[0]; t.push('!'); say(v[0]); say(t); }"#,
    r#"depart { let mut v = Vec.from([String.from("p")]); let mut a = String.from("n"); v[0] = a; a.push('x'); say(v[0]); say(a); }"#,
    r#"depart { let mut v: Vec<String> = Vec.new(); let mut a = String.from("n"); v.push(a); a.push('x'); say(v[0]); say(a); }"#,
    r#"depart { let mut v: Vec<String> = Vec.new(); v.push(String.from("a")); let w = v; v.push(String.from("b")); say(w.len()); say(v.len()); }"#,
    // Strings nested in structs and enums.
    r#"struct S { n: String, k: i64 } depart { let p = S { n: String.from("a"), k: 1 }; let mut q = p; { let mut t = q.n; t.push('z'); q.n = t; } say(p.n); say(q.n); say(q.k); }"#,
    r#"enum E { A(String), B } depart { let s = String.from("a"); let e = E.A(s); let mut t = s; t.push('b'); match e { E.A(x) => { say(x); }, E.B => {} } say(t); }"#,
    r#"struct S { n: String } depart { let v = Vec.from([S { n: String.from("a") }]); let mut p = v[0]; { let mut t = p.n; t.push('q'); p.n = t; } say(v[0].n); say(p.n); }"#,
    r#"struct S { n: String } depart { let mut v: Vec<S> = Vec.new(); let mut p = S { n: String.from("a") }; v.push(p); { let mut t = p.n; t.push('q'); p.n = t; } say(v[0].n); say(p.n); }"#,
    r#"struct S { v: Vec<i64> } depart { let a = S { v: Vec.from([1]) }; let mut b = a; { let mut t = b.v; t.push(2); b.v = t; } say(a.v.len()); say(b.v.len()); }"#,
    r#"struct S { n: String } depart { let mut v = Vec.from([S { n: String.from("a") }, S { n: String.from("b") }]); v[0] = S { n: String.from("c") }; for p in v { say(p.n); } let mut w = v; let t = w.pop(); say(t.n); say(w.len()); say(v.len()); }"#,
    r#"struct S { n: String } fn find(v: Vec<S>, k: i64) -> String { let mut i = 0; while i < 5 { let tag: String = "t{i}"; for p in v { if i == k { return tag; } } i += 1; } String.new() } depart { say(find(Vec.from([S { n: String.from("a") }]), 3)); say(find(Vec.new(), 3)); }"#,
    r#"enum E { A(String), B } fn mk(n: i64) -> E { if n > 0 { return E.A(String.from("pos")); } E.B } depart { match mk(1) { E.A(s) => { say(s); }, E.B => { say(0); } } match mk(0) { E.A(s) => { say(s); }, E.B => { say(0); } } }"#,
    r#"depart { let y = String.from("m"); let c = 1; if c == 1 { let t = move y; say(t); } let z = String.from("z"); say(z); }"#,
    r#"enum K { N, S(String) } struct H { k: K, tag: String } depart { let h = H { k: K.S(String.from("in")), tag: String.from("t") }; let g = h; say(g.tag); match g.k { K.S(s) => { say(s); }, K.N => {} } say(h.tag); }"#,
    r#"depart { let mut parts: Vec<String> = Vec.new(); let mut i = 0; while i < 4 { let s: String = "p{i}"; parts.push(s); i += 1; } let t = parts[2]; say(t); parts[2] = String.new(); parts[1] = t; say(parts[1]); say(parts[2].len()); say(parts[3]); }"#,
    // pop and slice return independent values.
    r#"depart { let mut v = Vec.from([String.from("a"), String.from("b")]); let mut t = v.pop(); t.push('z'); say(t); say(v.len()); let w = v.slice(0, 1); say(w[0]); }"#,
    // move transfers without copying; reassigning a moved name is fine.
    r#"depart { let mut a = String.from("a"); let mut b = move a; b.push('b'); a = String.from("c"); say(a); say(b); }"#,
    r#"struct S { n: String } depart { let mut p = S { n: String.from("a") }; let q = move p; p = S { n: String.from("b") }; say(q.n); say(p.n); }"#,
    // Assignment overwrites (and frees) the old value.
    r#"depart { let mut a = String.from("a"); let b = String.from("b"); a = b; a.push('!'); say(a); say(b); }"#,
    r#"struct S { n: String } depart { let mut p = S { n: String.from("a") }; let t = String.from("t"); p.n = t; { let mut u = p.n; u.push('!'); p.n = u; } say(p.n); say(t); }"#,
    // Loops, early exits, branches and match arms.
    r#"depart { let mut i = 0; while i < 3 { let s: String = "n{i}"; let t = s; say(t); i += 1; } }"#,
    r#"fn f(n: i64) -> String { let s: String = "a{n}"; if n > 1 { return s; } let t = String.from("b"); t } depart { say(f(0)); say(f(5)); }"#,
    r#"depart { let mut i = 0; loop { let s: String = "x{i}"; if i == 2 { break; } i += 1; say(s); } }"#,
    r#"depart { let v = Vec.from([String.from("a"), String.from("b"), String.from("c")]); for s in v { if s == String.from("b") { continue; } say(s); } }"#,
    r#"fn first(v: Vec<String>) -> String { for s in v { return s; } String.new() } depart { say(first(Vec.from([String.from("p"), String.from("q")]))); }"#,
    r#"enum E { A(String), B } depart { let e = E.A(String.from("q")); let n = match e { E.A(s) => { let t = s; say(t); 1 }, E.B => 0 }; say(n); say(match e { E.A(s) => s, E.B => String.new() }); }"#,
    r#"struct C { name: String } impl C { fn new(s: String) -> C { C { name: s } } fn get(&self) -> String { self.name } fn take(self) -> String { self.name } } depart { let c = C.new(String.from("zz")); let a = c.get(); say(a); say(c.take()); }"#,
    r#"struct C { v: Vec<i64> } impl C { fn add(&mut self, n: i64) { let mut t = self.v; t.push(n); self.v = t; } } depart { let mut c = C { v: Vec.new() }; c.add(1); c.add(2); say(c.v.len()); }"#,
    r#"struct W<T> { v: T } fn mk<T>(x: T) -> W<T> { W { v: x } } depart { let a = mk(String.from("hi")); let b = a; say(a.v); say(b.v); let c = mk(Vec.from([1, 2])); say(c.v.len()); }"#,
    r#"fn pick<T>(a: T, b: T, first: bool) -> T { if first { a } else { b } } depart { let x = String.from("l"); let y = String.from("r"); say(pick(x, y, false)); say(x); say(y); }"#,
    r#"enum Option<T> { Some(T), None } depart { let o = Option.Some(String.from("s")); match o { Option.Some(s) => { say(s); }, Option.None => { say(0); } } let p: Option<String> = Option.None; match p { Option.Some(s) => { say(s); }, Option.None => { say(1); } } }"#,
    // Struct and enum payloads in enums (boxed), nested Vecs, struct- and
    // enum-valued `if`/`match`, and assignment through element paths.
    include_str!("ownership/enum_payloads.train"),
    include_str!("ownership/nested_vec.train"),
    include_str!("ownership/aggregate_branches.train"),
    include_str!("ownership/element_paths.train"),
];

const LEAK_FREE_PROGRAMS: &[&str] = &[
    r#"depart { let mut i = 0; let mut n = 0; while i < 20000 { let mut s = String.from("abcdefgh"); s.push_str(s); let x: String = "x{i}"; let v = Vec.from([x, s]); n += 1; i += 1; } say(n); }"#,
    r#"struct P { n: String, v: Vec<i64> } depart { let mut i = 0; let mut t = 0; while i < 5000 { let mut p = P { n: String.from("k"), v: Vec.new() }; { let mut t = p.v; t.push(i); p.v = t; } let q = p; let mut w: Vec<P> = Vec.new(); w.push(q); w.push(P { n: String.new(), v: Vec.from([1]) }); t += 1; i += 1; } say(t); }"#,
];

const GENERIC_PROGRAMS: &[&str] = &[
    r#"fn id<T>(x: T) -> T { x } depart { say(id(5)); say(id(true)); say(id('c')); say(id(String.from("hi"))); say(id(id(-3))); }"#,
    "fn pick<T>(first: bool, a: T, b: T) -> T { if first { a } else { b } } depart { say(pick(true, 1, 2)); say(pick(false, 1, 2)); say(pick(false, true, false)); say(pick(true, 'x', 'y')); }",
    "struct Point { x: i64, y: i64 } fn pick<T>(first: bool, a: T, b: T) -> T { if first { a } else { b } } depart { let p = pick(false, Point { x: 1, y: 2 }, Point { x: 3, y: 4 }); say(p.x); say(p.y); }",
    "struct Pair<A, B> { first: A, second: B } depart { let p = Pair { first: 7, second: true }; say(p.first); say(p.second); let q = Pair { first: 'z', second: p.first }; say(q.first); say(q.second); }",
    "struct Pair<A, B> { first: A, second: B } fn swap<A, B>(p: Pair<A, B>) -> Pair<B, A> { Pair { first: p.second, second: p.first } } depart { let q = swap(Pair { first: 1, second: true }); say(q.first); say(q.second); let r = swap(q); say(r.first); say(r.second); }",
    "struct Pair<A, B> { first: A, second: B } depart { let n = Pair { first: Pair { first: 1, second: false }, second: 9 }; say(n.first.first); say(n.first.second); say(n.second); }",
    "struct Holder { p: Pair<i64, bool>, n: i64 } struct Pair<A, B> { first: A, second: B } depart { let h = Holder { p: Pair { first: 4, second: true }, n: 5 }; say(h.p.first); say(h.p.second); say(h.n); }",
    "enum Opt<T> { Nothing, Just(T) } fn unwrap_or<T>(o: Opt<T>, d: T) -> T { match o { Opt.Just(v) => v, Opt.Nothing => d } } depart { say(unwrap_or(Opt.Just(3), 9)); let n: Opt<i64> = Opt.Nothing; say(unwrap_or(n, 9)); let e: Opt<bool> = Opt.Nothing; say(unwrap_or(e, true)); say(unwrap_or(Opt.Just('q'), 'r')); }",
    "enum Opt<T> { Nothing, Just(T) } fn find(x: i64) -> Opt<i64> { if x > 2 { return Opt.Just(x * 2); } Opt.Nothing } fn show(o: Opt<i64>) -> i64 { match o { Opt.Just(v) => v, Opt.Nothing => 0 - 1 } } depart { say(show(find(5))); say(show(find(1))); }",
    "enum Opt<T> { Nothing, Just(T) } fn nothing<T>() -> Opt<T> { Opt.Nothing } fn unwrap_or<T>(o: Opt<T>, d: T) -> T { match o { Opt.Just(v) => v, Opt.Nothing => d } } depart { let n: Opt<i64> = nothing(); say(unwrap_or(n, 3)); let b: Opt<bool> = nothing(); say(unwrap_or(b, false)); }",
    "enum Either<A, B> { Left(A), Right(B) } fn describe<A, B>(e: Either<A, B>) -> i64 { match e { Either.Left(_) => 1, Either.Right(_) => 2 } } depart { let a: Either<i64, bool> = Either.Left(5); let b: Either<i64, bool> = Either.Right(true); say(describe(a)); say(describe(b)); match b { Either.Left(x) => say(x), Either.Right(y) => say(y) } }",
    "fn count<T>(x: T, n: i64) -> i64 { if n == 0 { 0 } else { 1 + count(x, n - 1) } } depart { say(count(true, 5)); say(count('c', 3)); }",
    "fn first<T>(v: Vec<T>) -> T { v[0] } depart { let v = Vec.from([true, false]); say(first(v)); let w = Vec.from([10, 20]); say(first(w)); }",
    "fn twice<T>(x: T) -> T { id(id(x)) } fn id<T>(x: T) -> T { x } depart { say(twice(8)); say(twice(false)); say(id(twice('k'))); }",
    "struct Wrap<T> { v: T } fn unwrap<T>(w: Wrap<T>) -> T { w.v } depart { say(unwrap(Wrap { v: 41 }) + 1); say(unwrap(Wrap { v: String.from(\"s\") })); let w: Wrap<bool> = Wrap { v: true }; say(w.v); }",
    "struct Wrap<T> { v: T } fn make<T>(x: T) -> Wrap<T> { Wrap { v: x } } depart { let a = make(1); let b = make(true); let c = make(make(2)); say(a.v); say(b.v); say(c.v.v); }",
    "struct Holder<T> { items: Vec<T> } depart { let h = Holder { items: Vec.from([true, false]) }; say(h.items.len()); say(h.items[0]); say(h.items[1]); }",
    "enum Opt<T> { Nothing, Just(T) } depart { let a = Opt.Just(1); let b = Opt.Just(true); let c = match a { Opt.Just(v) => v + 1, Opt.Nothing => 0 }; let d = match b { Opt.Just(v) => v, Opt.Nothing => false }; say(c); say(d); }",
    "fn keep3<T>(a: T, b: T, c: T) -> T { if true { a } else { if false { b } else { c } } } depart { say(keep3(1, 2, 3)); say(keep3(false, true, true)); let x = keep3(String.from(\"a\"), String.from(\"b\"), String.from(\"c\")); say(x); }",
    "fn keep<T>(a: T, b: T) -> T { let mut best = a; let mut i = 0; while i < 3 { best = b; i += 1; } best } depart { say(keep(1, 2)); say(keep(true, false)); }",
    "struct Pair<A, B> { first: A, second: B } depart { let p: Pair<u8, bool> = Pair { first: 200, second: true }; say(p.first); say(p.first + 55); }",
    "struct Pair<A, B> { first: A, second: B } depart { let p: Pair<u8, bool> = Pair { first: 200, second: true }; say(p.first + 56); }",
    "fn id<T>(x: T) -> T { x } depart { let a: u8 = 250; let b: u64 = 18446744073709551615; say(id(a)); say(id(b)); say(id(a) + 5); say(id(b) / 3); }",
    "fn id<T>(x: T) -> T { x } depart { let a: u8 = 250; say(id(a) + 6); }",
];

// Methods with their own type parameters (monomorphised per instance), in
// plain and generic impls, with bounds, closures and function values.
// Every program must pass through LLVM, none may be rejected.
const GENERIC_METHOD_PROGRAMS: &[&str] = &[
    r##"struct Pair<A, B> { a: A, b: B } struct C { n: u32 } impl C { fn tag<T>(&self, v: T) -> Pair<u32, T> { Pair { a: self.n, b: v } } } depart { let c = C { n: 3 }; let t = c.tag(false); say(t.a); say(t.b); let u = c.tag(String.from("s")); say(u.b); let w = c.tag(c.tag('k')); say(w.b.b); }"##,
    r##"struct Pair<A, B> { a: A, b: B } struct Bx<T> { v: T } impl<T> Bx<T> { fn with<U>(self, u: U) -> Pair<T, U> { Pair { a: self.v, b: u } } fn swap_in<U>(&self, u: U) -> Bx<U> { Bx { v: u } } } depart { let b = Bx { v: 3 }; let n = b.swap_in(true); say(n.v); let p = b.with('x'); say(p.a); say(p.b); let q = n.swap_in(String.from("deep")).with(7); say(q.a); say(q.b); }"##,
    r##"struct C { n: i64 } struct Pair<A, B> { a: A, b: B } struct Bx<T> { v: T } impl C { fn id<U>(u: U) -> U { u } fn first<U>(v: Vec<U>) -> U { v[0] } } impl<T> Bx<T> { fn pack<U>(t: T, u: U) -> Pair<Bx<T>, U> { Pair { a: Bx { v: t }, b: u } } } depart { say(C.id('q')); let z: u8 = C.id(250); say(z); say(C.first(Vec.from([true, false]))); say(C.first(Vec.from([String.from("a")]))); let p = Bx.pack(5, false); say(p.a.v); say(p.b); }"##,
    r##"trait Show { fn show(&self) -> i64; fn twice(&self) -> i64 { self.show() * 2 } } struct A { n: i64 } struct B { m: i64 } impl Show for A { fn show(&self) -> i64 { self.n } } impl Show for B { fn show(&self) -> i64 { self.m + 100 } fn twice(&self) -> i64 { 0 } } impl Show for i64 { fn show(&self) -> i64 { 7 } } struct Acc { total: i64 } impl Acc { fn note<S: Show>(&mut self, s: S) { self.total += s.show() + s.twice(); } fn peek<S: Show>(&self, s: S) -> i64 { s.show() + self.total } } depart { let mut acc = Acc { total: 0 }; acc.note(A { n: 2 }); say(acc.total); acc.note(B { m: 1 }); say(acc.total); acc.note(5); say(acc.total); say(acc.peek(A { n: 1 })); }"##,
    r##"struct Pair<A, B> { a: A, b: B } struct C { n: i64 } fn ident<T>(t: T) -> T { t } impl C { fn keep<U>(&self, u: U) -> U { ident(u) } fn both<U, V>(&self, u: U, v: V) -> Pair<V, U> { Pair { a: self.keep(v), b: self.keep(u) } } fn rep<U>(&self, u: U, n: u64) -> Vec<U> { let mut out: Vec<U> = Vec.new(); let mut i: u64 = 0; while i < n { out.push(u); i += 1; } out } } fn via<T>(c: C, t: T) -> T { c.keep(t) } depart { let c = C { n: 1 }; let p = c.both(1, true); say(p.a); say(p.b); let v = c.rep(String.from("ab"), 3); say(v.len()); say(v[2]); let w = c.rep(c.both('a', 2), 2); say(w[1].a); say(via(c, 9)); }"##,
    r##"struct Pair<A, B> { a: A, b: B } enum Shape { Dot, Line(i64) } impl Shape { fn tag<U>(&self, u: U) -> Pair<i64, U> { match self { Shape.Dot => Pair { a: 0, b: u }, Shape.Line(n) => Pair { a: n, b: u } } } } depart { let t = Shape.Line(6).tag('q'); say(t.a); say(t.b); let d = Shape.Dot; let x: u8 = 200; let t2 = d.tag(x); say(t2.b + 55); let y: u64 = 18446744073709551615; say(d.tag(y).b / 3); say(d.tag(1.5).b); }"##,
    r##"struct N { name: String } struct C { n: i64 } impl C { fn pick<U>(&self, first: bool, a: U, b: U) -> U { if first { a } else { b } } } depart { let c = C { n: 0 }; say(c.pick(true, 1, 2)); say(c.pick(false, true, false)); say(c.pick(false, String.from("a"), String.from("b"))); let v = c.pick(true, Vec.from([1, 2, 3]), Vec.new()); say(v.len()); let n = c.pick(false, N { name: String.from("x") }, N { name: String.from("y") }); say(n.name); let i: i8 = c.pick(true, -128, 0); say(i); }"##,
    r##"enum Opt<T> { No, Yes(T) } impl<T> Opt<T> { fn none() -> Opt<T> { Opt.No } fn wrap(t: T) -> Opt<T> { Opt.Yes(t) } fn set<U>(&self, u: U) -> Opt<U> { Opt.wrap(u) } fn has(&self) -> bool { match self { Opt.Yes(_) => true, Opt.No => false } } } depart { let a: Opt<i64> = Opt.none(); say(a.has()); let b = a.set('c'); say(b.has()); let c: Opt<bool> = Opt.none(); say(c.set(1).has()); }"##,
];

// As above with closures and function values as arguments.
const GENERIC_METHOD_FN_PROGRAMS: &[&str] = &[
    // A free function whose type parameter appears only in a `fn(..)` parameter.
    r##"struct P { a: i64, b: bool } fn apply<U>(n: i64, f: fn(i64) -> U) -> U { f(n) } fn dbl(x: i64) -> i64 { x * 2 } fn mk(x: i64) -> P { P { a: x, b: true } } depart {     say(apply(4, dbl));     say(apply(4, |x: i64| x > 2));     let p = apply(4, mk);     say("{p.a} {p.b}");     let q = apply(4, |x: i64| P { a: x + 1, b: false });     say("{q.a} {q.b}");     let s = apply(4, |x: i64| { let t: String = "s{x}"; t });     say(s); }"##,
    r##"struct P { a: i64, b: bool } struct C { n: i64 } impl C { fn map<U>(&self, f: fn(i64) -> U) -> U { f(self.n) } } fn dbl(x: i64) -> i64 { x * 2 } fn mk(x: i64) -> P { P { a: x, b: true } } depart { let c = C { n: 4 }; say(c.map(dbl)); say(c.map(|x: i64| x > 2)); let p = c.map(mk); say(p.a); say(p.b); let q = c.map(|x: i64| P { a: x + 1, b: false }); say(q.a); let k = 10; say(c.map(|x: i64| x + k)); let r: bool = c.map(|x| x == 4); say(r); let f: f64 = c.map(|x| x as f64 / 8.0); say(f); }"##,
    r##"enum Opt<T> { No, Yes(T) } struct Pair<A, B> { a: A, b: B } impl<T> Opt<T> { fn map<U>(self, f: fn(T) -> U) -> Opt<U> { match self { Opt.Yes(v) => Opt.Yes(f(v)), Opt.No => Opt.No } } fn zip<U>(self, o: Opt<U>) -> Opt<Pair<T, U>> { match self { Opt.Yes(a) => match o { Opt.Yes(b) => Opt.Yes(Pair { a: a, b: b }), Opt.No => Opt.No }, Opt.No => Opt.No } } fn or(self, d: T) -> T { match self { Opt.Yes(v) => v, Opt.No => d } } } depart { let o: Opt<i64> = Opt.Yes(20); say(o.map(|x: i64| x > 3).or(false)); let n: Opt<i64> = Opt.No; say(n.map(|x: i64| x + 1).or(-1)); let a: Opt<u8> = Opt.Yes(9); let b: Opt<char> = Opt.Yes('z'); match a.zip(b) { Opt.Yes(p) => { say(p.a); say(p.b); }, Opt.No => say(0) } }"##,
    r##"struct Log { lines: Vec<String> } impl Log { fn add<U>(&mut self, tag: U, line: String) -> U { self.lines.push(line); tag } fn fold<U>(&self, init: U, f: fn(U, String) -> U) -> U { let mut cur = init; for l in self.lines { cur = f(cur, l); } cur } } fn lenplus(n: i64, s: String) -> i64 { n + (s.len() as i64) } depart { let mut log = Log { lines: Vec.new() }; say(log.add(1, String.from("one"))); say(log.add('t', String.from("three"))); say(log.fold(0, lenplus)); say(log.fold(String.new(), |a: String, l: String| { let mut t = a; t.push_str(l); t.push(';'); t })); }"##,
];

// f32 and f64 (D-068): literals, arithmetic, comparisons, shortest printing, structs, enums, vectors, generics, traits and closures. Every program must pass through LLVM, none may be rejected.
const FLOAT_PROGRAMS: &[&str] = &[
    r##"depart { say(0.1 + 0.2); say(1.5); say(3.0); say(-0.25); say(1e21); say(2.5e-8); say(1.0 / 3.0); say(2.0 * 3.5 - 1.0); say(10.0 / 4.0); say(1e15 + 0.5); say(123456789.125); }"##,
    r##"depart { say(100000.0); say(1000000.0); say(123456.0); say(1234567.0); say(0.0001); say(0.00001); say(1e100); say(1.7976931348623157e308); say(5e-324); say(1e-320); say(4.9e-324); say(2.2250738585072014e-308); }"##,
    r##"depart { say(1_000.5); say(1E3); say(2.5e+3); say(0.000001); say(1e22); say(1e23); say(9007199254740993.0); say(0.1e1); say(00012.50); say(1.0e0); say(5.0e-1); say(123456789012345678901234567890.0); }"##,
    r##"depart { let a: f32 = 0.1; let b: f32 = 0.2; say(a + b); say(a * b); say(a / b); say(a - b); let c: f32 = 16777216.0; say(c + 1.0); say(c); let d: f32 = 3.4028235e38; say(d); let e: f32 = 1e-45; say(e); say(e / 2.0); }"##,
    r##"depart { let x: f32 = 1.0 / 3.0; say(x); let y: f32 = 2.0 / 3.0; say(y); let z: f32 = 100.0 / 7.0; say(z); say("{x} {y} {z}"); let w: f32 = 0.3; say(w); }"##,
    r##"depart { let zero = 0.0; say(1.0 / zero); say(-1.0 / zero); say(zero / zero); say(-zero); say(-(zero / zero)); let big = 1e308; say(big * 10.0); say(-big * 10.0); let neg_zero = -0.0; say(neg_zero); say(neg_zero == 0.0); say(zero / neg_zero); }"##,
    r##"depart { let nan = 0.0 / 0.0; say(nan == nan); say(nan != nan); say(nan < 1.0); say(nan > 1.0); say(nan <= nan); say(nan >= nan); say(1.0 < 2.0); say(2.0 <= 2.0); say(3.0 > 2.5); say(2.5 >= 2.5); say(-0.0 == 0.0); say(1.0 != 1.0); let inf = 1.0 / 0.0; say(inf > 1e308); say(-inf < -1e308); }"##,
    r##"depart { let a: f32 = 1.5; let b: f32 = 2.5; say(a < b); say(a == b); say(a != b); say(a >= b); let nan: f32 = 0.0 / 0.0; say(nan == nan); say(nan != nan); say(nan < a); }"##,
    r##"depart { let mut acc = 0.0; let mut i = 0; while i < 10 { acc += 0.1; i += 1; } say(acc); acc -= 0.5; say(acc); acc *= 3.0; say(acc); acc /= 4.0; say(acc); let mut f: f32 = 1.0; f += 0.1; f *= 1.1; f -= 0.01; f /= 3.0; say(f); }"##,
    r##"depart { let mut acc = 0.0; for i in 0..4 { acc += i as f64 * 0.5; } say("acc = {acc}"); let mut s: f32 = 0.0; for i in 1..=5 { s += 1.0 / (i as f32); } say(s); }"##,
    r##"depart { let c = true; let x = if c { 1.5 } else { 2.5 }; say(x); let y: f32 = if c { 1.5 } else { 2.5 }; say(y); let z = match 3 { 1 => 0.5, 2 => 1.5, _ => 9.25 }; say(z); let b = { let t = 2.0; t * t }; say(b); }"##,
    r##"fn dist2(a: f64, b: f64, c: f64, d: f64) -> f64 { let dx = a - c; let dy = b - d; dx * dx + dy * dy } fn half(x: f32) -> f32 { x / 2.0 } fn neg(x: f64) -> f64 { -x } depart { say(dist2(0.0, 0.0, 3.0, 4.0)); say(half(5.0)); say(neg(2.5)); say(neg(neg(1.25))); say(half(half(1.0))); }"##,
    r##"fn sqrt(n: f64) -> f64 { let mut x = n; let mut i = 0; while i < 30 { x = (x + n / x) / 2.0; i += 1; } x } fn fact(n: i64) -> f64 { if n <= 1 { 1.0 } else { n as f64 * fact(n - 1) } } depart { say(sqrt(2.0)); say(sqrt(144.0)); say(fact(20)); say(fact(25)); say(fact(170)); say(fact(171)); }"##,
    r##"fn fib(n: i64) -> f64 { if n < 2 { n as f64 } else { fib(n - 1) + fib(n - 2) } } fn pow(b: f64, e: i64) -> f64 { let mut r = 1.0; let mut i = 0; while i < e { r *= b; i += 1; } r } depart { say(fib(20)); say(pow(2.0, 10)); say(pow(1.1, 10)); say(pow(10.0, 22)); say(pow(10.0, 23)); }"##,
    r##"struct Point { x: f64, y: f64 } fn dist2(a: Point, b: Point) -> f64 { let dx = a.x - b.x; let dy = a.y - b.y; dx * dx + dy * dy } depart { say(dist2(Point { x: 0.0, y: 0.0 }, Point { x: 3.0, y: 4.0 })); let mut p = Point { x: 1.5, y: 2.5 }; p.x += 1.0; p.y *= 2.0; say(p.x); say(p.y); say("{p.x},{p.y}"); }"##,
    r##"struct P { x: f32, y: f64, n: i32, ok: bool } depart { let p = P { x: 0.1, y: 0.1, n: 3, ok: true }; say(p.x); say(p.y); say(p.n); say(p.ok); let q = P { x: p.x * 2.0, y: p.y * 2.0, n: p.n * 2, ok: false }; say(q.x); say(q.y); say(q.n); }"##,
    r##"struct P { x: f64, y: f64 } depart { say(P { x: 1.0, y: 2.0 } == P { x: 1.0, y: 2.0 }); say(P { x: 1.0, y: 2.0 } != P { x: 1.0, y: 2.5 }); say(P { x: 0.0, y: 0.0 } == P { x: -0.0, y: 0.0 }); let nan = 0.0 / 0.0; say(P { x: nan, y: 0.0 } == P { x: nan, y: 0.0 }); say(P { x: nan, y: 0.0 } != P { x: nan, y: 0.0 }); }"##,
    r##"struct Q { a: f32, b: u8 } struct R { q: Q, w: f64 } depart { let r = R { q: Q { a: 0.5, b: 7 }, w: 8.25 }; say(r.q.a + 1.0); say(r.w); say(r.q.b); let s = R { q: Q { a: 0.5, b: 7 }, w: 8.25 }; say(r.q == s.q); }"##,
    r##"struct C { v: f64 } impl C { fn new(v: f64) -> C { C { v: v } } fn get(&self) -> f64 { self.v } fn scale(&mut self, k: f64) { self.v *= k; } fn half(self) -> f64 { self.v / 2.0 } } depart { let mut c = C.new(3.0); c.scale(1.5); say(c.get()); say(c.half()); }"##,
    r##"struct C { v: f32 } impl C { fn add(&mut self, d: f32) { self.v += d; } fn get(&self) -> f32 { self.v } } depart { let mut c = C { v: 0.0 }; let mut i = 0; while i < 7 { c.add(0.1); i += 1; } say(c.get()); }"##,
    r##"enum Reading { Missing, Value(f32) } depart { let r = Reading.Value(2.5); match r { Reading.Value(v) => say(v * 2.0), Reading.Missing => say("none") } let m = Reading.Missing; match m { Reading.Value(v) => say(v), Reading.Missing => say("none") } }"##,
    r##"enum Shape { Circle(f64), Rect(f64, f64), Unit } fn area(s: Shape) -> f64 { match s { Shape.Circle(r) => 3.14159 * r * r, Shape.Rect(w, h) => w * h, Shape.Unit => 1.0 } } depart { say(area(Shape.Circle(2.0))); say(area(Shape.Rect(3.0, 4.5))); say(area(Shape.Unit)); }"##,
    r##"enum E { A(f64), B(f32, i64) } depart { say(E.A(1.5) == E.A(1.5)); say(E.A(1.5) == E.A(2.5)); say(E.B(0.5, 1) == E.B(0.5, 1)); say(E.B(0.5, 1) != E.B(0.5, 2)); let nan = 0.0 / 0.0; say(E.A(nan) == E.A(nan)); say(E.A(1.0) == E.B(1.0, 0)); say(E.A(0.0) == E.A(-0.0)); }"##,
    r##"fn half(n: f64) -> Option<f64> { if n > 0.0 { Option.Some(n / 2.0) } else { Option.None } } depart { match half(5.0) { Option.Some(v) => say(v), Option.None => say("none") } match half(-1.0) { Option.Some(v) => say(v), Option.None => say("none") } }"##,
    r##"fn div(a: f64, b: f64) -> Result<f64, String> { if b == 0.0 { Result.Err(String.from("div by zero")) } else { Result.Ok(a / b) } } depart { match div(1.0, 4.0) { Result.Ok(v) => say(v), Result.Err(e) => say(e) } match div(1.0, 0.0) { Result.Ok(v) => say(v), Result.Err(e) => say(e) } }"##,
    r##"struct P { x: f64 } enum E { A(P), B } struct S { e: E, p: P } depart { let nan = 0.0 / 0.0; say(E.A(P { x: nan }) == E.A(P { x: nan })); say(E.A(P { x: 0.0 }) == E.A(P { x: -0.0 })); say(S { e: E.B, p: P { x: nan } } == S { e: E.B, p: P { x: nan } }); say(S { e: E.A(P { x: 0.0 }), p: P { x: 0.0 } } == S { e: E.A(P { x: -0.0 }), p: P { x: 0.0 } }); say(S { e: E.B, p: P { x: 0.0 } } == S { e: E.B, p: P { x: -0.0 } }); say(P { x: 1.5 } == P { x: 1.5 }); }"##,
    r##"struct In { a: f32 } struct Mid { i: In, b: f64 } enum E { M(Mid), N(f32) } depart { let nan = 0.0 / 0.0; let z: f32 = 0.0; let nz: f32 = -0.0; say(E.M(Mid { i: In { a: z }, b: 1.0 }) == E.M(Mid { i: In { a: nz }, b: 1.0 })); say(E.N(z) == E.N(nz)); say(Mid { i: In { a: z }, b: nan } == Mid { i: In { a: z }, b: nan }); say(Mid { i: In { a: z }, b: 2.0 } == Mid { i: In { a: nz }, b: 2.0 }); }"##,
    r##"depart { let mut v: Vec<f64> = Vec.new(); v.push(1.5); v.push(2.25); v.push(-3.0); let mut sum = 0.0; for x in v { sum += x; } say(sum); say(v[1]); say(v.len()); v[0] += 10.0; say(v[0]); v[2] = 0.5; say(v[2]); }"##,
    r##"depart { let v = Vec.from([0.5, 1.5, 2.5]); let mut t = 0.0; let mut i: u64 = 0; while i < v.len() { t += v[i]; i += 1; } say(t); let w: Vec<f32> = Vec.from([0.1, 0.2, 0.3]); say(w[0] + w[1]); say(w[2]); }"##,
    r##"fn total(s: Slice<f64>) -> f64 { let mut t = 0.0; for x in s { t += x; } t } depart { let v = Vec.from([1.5, 2.5, 3.5, 4.5]); say(total(v.slice(1, 3))); say(total(v.slice(0, 4))); }"##,
    r##"depart { let mut v: Vec<f64> = Vec.new(); let mut i = 0; while i < 5 { v.push(i as f64 / 4.0); i += 1; } let mut j: u64 = 0; while j < v.len() { say(v[j]); j += 1; } let last = v.pop(); say(v.len()); }"##,
    r##"struct P { x: f64 } depart { let mut v: Vec<P> = Vec.new(); v.push(P { x: 1.5 }); v.push(P { x: 2.5 }); let mut t = 0.0; for p in v { t += p.x; } say(t); say(v[1].x); }"##,
    r##"fn id<T>(x: T) -> T { x } depart { say(id(1.5)); let a: f32 = 0.1; say(id(a)); say(id(id(-2.25))); say(id(3)); say(id(0.1 + 0.2)); }"##,
    r##"fn pick<T>(first: bool, a: T, b: T) -> T { if first { a } else { b } } depart { say(pick(true, 1.5, 2.5)); say(pick(false, 1.5, 2.5)); let x: f32 = 0.1; let y: f32 = 0.7; say(pick(false, x, y)); say(pick(true, 1, 2)); }"##,
    r##"struct Pair<A, B> { first: A, second: B } fn swap<A, B>(p: Pair<A, B>) -> Pair<B, A> { Pair { first: p.second, second: p.first } } depart { let q = swap(Pair { first: 1.5, second: true }); say(q.first); say(q.second); let r = swap(Pair { first: 0.1, second: 7 }); say(r.first); say(r.second); let s: Pair<f32, f64> = Pair { first: 0.1, second: 0.1 }; say(s.first); say(s.second); }"##,
    r##"enum Opt<T> { Nothing, Just(T) } fn unwrap_or<T>(o: Opt<T>, d: T) -> T { match o { Opt.Just(v) => v, Opt.Nothing => d } } depart { say(unwrap_or(Opt.Just(2.5), 9.0)); let n: Opt<f64> = Opt.Nothing; say(unwrap_or(n, 9.5)); let f: Opt<f32> = Opt.Just(0.1); say(unwrap_or(f, 1.0)); }"##,
    r##"struct W<T> { v: T } fn mk<T>(x: T) -> W<T> { W { v: x } } depart { let a = mk(1.5); say(a.v); let b = mk(0.25); say(a.v + b.v); let c: W<f32> = W { v: 0.1 }; say(c.v); }"##,
    r##"trait Area { fn area(&self) -> f64; } struct Sq { s: f64 } struct Rect { w: f64, h: f64 } impl Area for Sq { fn area(&self) -> f64 { self.s * self.s } } impl Area for Rect { fn area(&self) -> f64 { self.w * self.h } } fn total<A: Area, B: Area>(a: A, b: B) -> f64 { a.area() + b.area() } depart { say(total(Sq { s: 1.5 }, Rect { w: 2.0, h: 4.25 })); }"##,
    r##"trait Scale { fn scale(&self, k: f32) -> f32; } struct S { v: f32 } impl Scale for S { fn scale(&self, k: f32) -> f32 { self.v * k } } fn go<T: Scale>(x: T) -> f32 { x.scale(3.0) } depart { say(go(S { v: 0.1 })); }"##,
    r##"fn apply(f: fn(f64) -> f64, x: f64) -> f64 { f(x) } depart { say(apply(|x| x * 2.0, 1.25)); let k = 0.5; say(apply(|x| x + k, 1.0)); }"##,
    r##"fn adder(n: f64) -> fn(f64) -> f64 { |x| x + n } depart { let a = adder(0.1); say(a(0.2)); let b = adder(-1.5); say(b(1.5)); say(a(b(0.0))); }"##,
    r##"fn twice(f: fn(f32) -> f32, x: f32) -> f32 { f(f(x)) } fn dbl(x: f32) -> f32 { x * 2.0 } depart { say(twice(dbl, 0.1)); let s: f32 = 0.7; say(twice(|v| v + s, 0.1)); }"##,
    r##"fn pick() -> fn(i64) -> f64 { |n| n as f64 / 8.0 } depart { let f = pick(); say(f(1)); say(f(7)); }"##,
    r##"depart { let a = 1.5; let b: f32 = 0.1; let c = 0.0 / 0.0; let d = 1.0 / 0.0; say("a={a} b={b} c={c} d={d} e={-d}"); let s: String = "{a}{b}"; say(s); say(s.len()); }"##,
    r##"depart { assert(0.1 + 0.2 != 0.3); assert(0.5 + 0.25 == 0.75); let x = 2.0; assert(x * x == 4.0); say("ok"); }"##,
    r##"depart { let a: f32 = 3.4028235e38; let b: f32 = 3.4028234e38; say(a); say(b); let c: f32 = 1e-46; say(c); let d: f32 = 1.00000001; say(d); let e: f32 = 16777217.0; say(e); let f: f64 = 1e-400; say(f); }"##,
    r##"depart { say(1e-323); say(2.4703282292062327e-324); say(2.4703282292062328e-324); say(2.5e-324); say(1e-325); say(0.0); say(0e10); say(0.000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001); }"##,
    r##"depart { say(0.30000000000000004 == 0.1 + 0.2); say(1e16 + 1.0); say(1e16 + 2.0); say(4503599627370496.5); say(4503599627370497.5); say(8.5); say(0.5); say(1.0000000000000002); say(0.9999999999999999); }"##,
    r##"depart { let x: f64 = 2.0; let y = x * x; let z: f32 = 1.5; let w = z * z; say(y); say(w); say(y + 1.0); say(w + 1.0); let t = -x; say(t); let u = -z; say(u); }"##,
    r##"fn f(x: f64, y: f32, n: i32, b: bool, c: char) -> f64 { if b { x + y as f64 + n as f64 } else { -x } } depart { say(f(1.5, 2.5, 3, true, 'a')); say(f(1.5, 2.5, 3, false, 'a')); }"##,
    r##"depart { let mut best = 0.0; let vals = Vec.from([3.5, 9.25, 1.0, 9.0]); for v in vals { if v > best { best = v; } } say(best); let mut n = 0; for v in vals { if v >= 3.5 { n += 1; } } say(n); }"##,
];

// `as` between integers, floats, `char` and `bool`, with trainc's range panics and messages, and checked negation (D-068).
const CAST_PROGRAMS: &[&str] = &[
    r##"depart { let a: i8 = -128; let b: i16 = -32768; let c: i32 = -2147483648; let d: i64 = -9223372036854775807 - 1; say(a as f64); say(b as f64); say(c as f64); say(d as f64); say(a as f32); say(b as f32); say(c as f32); say(d as f32); }"##,
    r##"depart { let a: u8 = 255; let b: u16 = 65535; let c: u32 = 4294967295; let d: u64 = 18446744073709551615; say(a as f64); say(b as f64); say(c as f64); say(d as f64); say(a as f32); say(b as f32); say(c as f32); say(d as f32); }"##,
    r##"depart { let n: i32 = 16777217; say(n as f32); say(n as f64); let m: i64 = 9007199254740993; say(m as f64); say(m as f32); let k: u64 = 9223372036854775809; say(k as f64); say(k as f32); say(7 as f64 / 2.0); say(1 as f32); }"##,
    r##"depart { say(-7.9 as i32); say(7.9 as i32); say(255.9 as u8); say(0.9 as u8); say(-0.5 as u8); say(-0.0 as u8); say(127.99 as i8); say(-128.99 as i8); say(32767.5 as i16); say(-32768.5 as i16); say(65535.99 as u16); say(2147483647.5 as i32); say(-2147483648.9 as i32); say(4294967295.5 as u32); }"##,
    r##"depart { say(9223372036854774784.0 as i64); say(-9223372036854775808.0 as i64); say(18446744073709549568.0 as u64); say(1e18 as i64); say(1e18 as u64); say(12345.678 as u64); say(0.0 as i64); let x: f32 = 16777216.0; say(x as i32); let y: f32 = 1.9; say(y as u8); let z: f32 = -2.9; say(z as i8); }"##,
    r##"depart { let a = 3.99; let b: f32 = -3.99; say(a as i64); say(b as i64); say(a as u8); say((a * 100.0) as i32); say((b * 100.0) as i32); say(1e9 as u32); say(4e9 as u32); }"##,
    r##"depart { let a: f32 = 0.1; say(a as f64); let b = 0.1; say(b as f32); say((b as f32) as f64); let c: f32 = 3.4028235e38; say(c as f64); let d = 1e300; say(d as f32); say(-d as f32); let e = 1e-300; say(e as f32); let f = 5e-324; say(f as f32); let g: f64 = 1.0; say(g as f64); let h: f32 = 1.5; say(h as f32); }"##,
    r##"depart { let n = 0.0 / 0.0; say(n as f32); let m: f32 = 0.0 / 0.0; say(m as f64); let i = 1.0 / 0.0; say(i as f32); let j: f32 = -1.0 / 0.0; say(j as f64); }"##,
    r##"depart { let zero = 0.0; let nan = zero / zero; say(2.9 as i32); say(nan as i32); }"##,
    r##"depart { let x = 2147483648.0; say(x as i32); }"##,
    r##"depart { let x = -2147483649.0; say(x as i32); }"##,
    r##"depart { let x = -1.0; say(x as u8); }"##,
    r##"depart { let x = 256.0; say(x as u8); }"##,
    r##"depart { let x = 1e19; say(x as i64); }"##,
    r##"depart { let x = 9223372036854775808.0; say(x as i64); }"##,
    r##"depart { let x = 18446744073709551616.0; say(x as u64); }"##,
    r##"depart { let x: f32 = 0.0 / 0.0; say(x as u8); }"##,
    r##"depart { let x: f32 = 1.0 / 0.0; say(x as u64); }"##,
    r##"depart { let x: f32 = -1.0 / 0.0; say(x as i64); }"##,
    r##"depart { let x: f32 = 3e9; say(x as i32); }"##,
    r##"depart { let x: f32 = 65536.0; say(x as u16); }"##,
    r##"depart { let a: u8 = 200; say(a as i64 + 1000); let n: i32 = -5; say(n as i64); say(true as u8 + 1); let big: u64 = 255; say(big as u8); let m: i8 = -128; say(m as i16 * 2); let k: i16 = 7; say(-k as i32 * 2); say(false as i64); say(true as u64); say(true as i8); }"##,
    r##"depart { let a: i32 = 65; say(a as u8); say(a as u16); say(a as i64); say(a as u64); say(a as i8); say(a as u32); say(a as i16); let b: u64 = 4294967296; say(b as u64); say(b as i64); say(255 as u8 as i32); say(127 as i8 as i64); }"##,
    r##"depart { say(97 as u8 as char); say(955 as u32 as char); say(128640 as u32 as char); say('a' as u32); say('λ' as u32); say('a' as u8); say('a' as i64); say('€' as u32); say('a' as char); say(('a' as u32 + 1) as char); say(true as i32); }"##,
    r##"depart { let c = '€'; say(c as u8); }"##,
    r##"depart { let n: u32 = 55296; say(n as char); }"##,
    r##"depart { let n: u32 = 1114112; say(n as char); }"##,
    r##"depart { let n: i32 = -1; say(n as u32); }"##,
    r##"depart { let n: i8 = -1; say(n as u64); }"##,
    r##"depart { let n: i64 = -1; say(n as u8); }"##,
    r##"depart { let n: u64 = 9223372036854775808; say(n as i64); }"##,
    r##"depart { let n: u64 = 18446744073709551615; say(n as u32); }"##,
    r##"depart { let n: i64 = 4294967296; say(n as u32); }"##,
    r##"depart { let n: i64 = 128; say(n as i8); }"##,
    r##"depart { let n: u16 = 300; say(n as u8); }"##,
    r##"depart { let n: i16 = -129; say(n as i8); }"##,
    r##"depart { let n: i32 = 32768; say(n as i16); }"##,
    r##"depart { let n: u32 = 4294967295; say(n as i32); }"##,
    r##"depart { let n: u8 = 255; say(n as i8); }"##,
    r##"depart { let n: i64 = -1; say(n as u64); }"##,
    r##"depart { let n: i8 = -128; say(n as u8); }"##,
    r##"fn neg(a: i16) -> i16 { -a } depart { say(neg(5)); say(neg(-5)); say(neg(32767)); say(neg(-32768)); }"##,
    r##"fn neg(a: i8) -> i8 { -a } depart { say(neg(-128)); }"##,
    r##"fn neg(a: i32) -> i32 { -a } depart { say(neg(2147483647)); say(neg(-2147483648)); }"##,
    r##"fn neg(a: i64) -> i64 { -a } depart { say(neg(9223372036854775807)); say(neg(-9223372036854775807 - 1)); }"##,
    r##"depart { let a: i64 = 5; say(-a); say(-(a + 1)); say(- -a); let b: i8 = -127; say(-b); }"##,
];

const TRAIT_PROGRAMS: &[&str] = &[
    "trait Describe { fn code(&self) -> i64; fn weight(&self, loaded: bool) -> i64; }
trait Refuel { fn refuel(&mut self, amount: i64); }
struct Loco { id: i64, fuel: i64 }
struct Wagon { id: i64, cargo: i64 }
impl Describe for Loco { fn code(&self) -> i64 { 1000 + self.id } fn weight(&self, loaded: bool) -> i64 { if loaded { 90 + self.fuel } else { 90 } } }
impl Refuel for Loco { fn refuel(&mut self, amount: i64) { self.fuel += amount; } }
impl Describe for Wagon { fn code(&self) -> i64 { 2000 + self.id } fn weight(&self, loaded: bool) -> i64 { if loaded { 20 + self.cargo } else { 20 } } }
fn report<T: Describe>(item: T) -> i64 { say(\"unit {item.code()}\"); item.weight(true) } fn total<A: Describe, B: Describe>(a: A, b: B) -> i64 { a.weight(true) + b.weight(false) } fn service<T: Describe + Refuel>(mut item: T) -> i64 { item.refuel(5); item.weight(true) } depart { let loco = Loco { id: 7, fuel: 10 }; let wagon = Wagon { id: 3, cargo: 40 }; say(report(loco)); say(report(wagon)); say(total(loco, wagon)); say(service(loco)); say(wagon.code()); let mut m = loco; m.refuel(3); say(m.weight(true)); }",
    "trait D { fn code(&self) -> i64; fn label(&self) -> i64 { self.code() * 10 } fn twice(&self) -> i64 { self.label() + self.label() } } struct W { n: i64 } struct X { n: i64 } impl D for W { fn code(&self) -> i64 { self.n } } impl D for X { fn code(&self) -> i64 { 1 } fn label(&self) -> i64 { 7 } } fn show<T: D>(x: T) -> i64 { x.twice() } depart { let w = W { n: 4 }; say(w.label()); say(show(w)); let x = X { n: 0 }; say(show(x)); say(x.code()); }",
    "trait Merge { fn merge(self, other: Self) -> Self; } struct W { load: i64 } impl Merge for W { fn merge(self, other: Self) -> Self { Self { load: self.load + other.load } } } fn combine<T: Merge>(x: T, y: T, z: T) -> T { x.merge(y).merge(z) } depart { let w = W { load: 4 }; say(combine(W { load: 1 }, W { load: 2 }, w).load); }",
    "trait Scale { fn scale(&self, k: i64) -> i64; } struct A { v: i64 } struct B { v: i64 } impl Scale for A { fn scale(&self, k: i64) -> i64 { self.v * k } } impl Scale for B { fn scale(&self, k: i64) -> i64 { self.v + k } } fn both<T: Scale, U: Scale>(t: T, u: U, k: i64) -> i64 { t.scale(k) + u.scale(k) } depart { say(both(A { v: 3 }, B { v: 4 }, 5)); say(both(B { v: 1 }, B { v: 2 }, 0)); say(both(A { v: 2 }, A { v: 2 }, 2)); }",
    "trait Count { fn bump(&mut self) -> i64; } struct C { n: i64 } impl Count for C { fn bump(&mut self) -> i64 { self.n += 1; self.n } } fn twice<T: Count>(mut c: T) -> i64 { c.bump(); c.bump() } depart { say(twice(C { n: 10 })); let mut c = C { n: 0 }; c.bump(); say(c.bump()); }",
    "trait Flag { fn on(&self) -> bool; } struct F { b: bool } impl Flag for F { fn on(&self) -> bool { self.b } } fn pick<T: Flag>(x: T, a: i64, b: i64) -> i64 { if x.on() { a } else { b } } depart { say(pick(F { b: true }, 1, 2)); say(pick(F { b: false }, 1, 2)); }",
    "trait Shape { fn area(&self) -> i64; fn name(&self) -> String; } struct Sq { s: i64 } impl Shape for Sq { fn area(&self) -> i64 { self.s * self.s } fn name(&self) -> String { String.from(\"sq\") } } fn show<T: Shape>(x: T) { say(x.name()); say(x.area()); } depart { show(Sq { s: 3 }); let q = Sq { s: 2 }; say(q.name()); }",
    "trait D { fn code(&self) -> i64; } struct W { n: i64 } impl D for W { fn code(&self) -> i64 { self.n } } fn inner<T: D>(x: T) -> i64 { x.code() + 1 } fn outer<T: D>(x: T) -> i64 { inner(x) * 2 } depart { say(outer(W { n: 5 })); }",
    "trait D { fn code(&self) -> i64; } struct W { n: i64 } impl D for W { fn code(&self) -> i64 { self.n } } impl W { fn double(&self) -> i64 { self.code() * 2 } } depart { let w = W { n: 8 }; say(w.double()); }",
    r#"trait Score { fn score(&self) -> i64; fn bump(&mut self, n: i64); }
enum Light { Red, Green, Amber(i64) }
impl Score for Light {
    fn score(&self) -> i64 { match self { Light.Red => 1, Light.Green => 2, Light.Amber(n) => n } }
    fn bump(&mut self, n: i64) { self = Light.Amber(n); }
}
impl Light { fn is_red(&self) -> bool { match self { Light.Red => true, _ => false } } fn make(n: i64) -> Light { Light.Amber(n) } }
fn total<T: Score>(a: T, b: T) -> i64 { a.score() + b.score() }
depart { let mut l = Light.Green; say(l.score()); l.bump(9); say(l.score()); say(l.is_red()); say(total(Light.Red, Light.make(5))); let r = Light.Red; say(r.is_red()); }"#,
    r#"trait Twice { fn twice(&self) -> i64; fn inc(&mut self); }
impl Twice for i64 { fn twice(&self) -> i64 { self * 2 } fn inc(&mut self) { self += 1; } }
impl Twice for bool { fn twice(&self) -> i64 { if self { 2 } else { 0 } } fn inc(&mut self) { self = true; } }
fn go<T: Twice>(mut x: T) -> i64 { x.inc(); x.twice() }
depart { let mut n: i64 = 5; n.inc(); say(n.twice()); say(go(10)); say(go(false)); let b = true; say(b.twice()); }"#,
    r#"enum Maybe<T> { Nothing, Just(T) }
trait Has { fn has(&self) -> bool; }
impl<T> Has for Maybe<T> { fn has(&self) -> bool { match self { Maybe.Nothing => false, Maybe.Just(_) => true } } }
impl<T> Maybe<T> { fn wrap(x: T) -> Maybe<T> { Maybe.Just(x) } fn none() -> Maybe<T> { Maybe.Nothing } }
struct Box2<T> { v: T }
impl<T> Box2<T> { fn get(&self) -> T { self.v } fn set(&mut self, x: T) { self.v = x; } fn make(v: T) -> Self { Box2 { v: v } } }
fn check<T: Has>(x: T) -> bool { x.has() }
depart { let m = Maybe.wrap(5); say(m.has()); let n: Maybe<i64> = Maybe.none(); say(check(n)); say(check(m));
  let mut b = Box2.make(3); say(b.get()); b.set(8); say(b.get()); let c = Box2.make(true); say(c.get()); }"#,
    r#"trait Name { fn name(&self) -> u8; fn twice(&self) -> u8 { self.name() + self.name() } }
impl Name for u8 { fn name(&self) -> u8 { self } }
impl Name for i32 { fn name(&self) -> u8 { 9 } fn twice(&self) -> u8 { 1 } }
impl Name for char { fn name(&self) -> u8 { 65 } }
depart { let a: u8 = 4; let b: i32 = 7; say(a.twice()); say(b.twice()); say(b.name()); say('x'.name()); let c = 'q'; say(c.twice()); }"#,
    include_str!("../../../tests/run-pass/traits.train"),
    include_str!("../../../tests/run-pass/trait_defaults.train"),
];

// Tasks, async functions, futures and signals (D-071): OS threads with a
// per-thread runtime state. `llvm_tasks_stress_runs` repeats the stress programs
// to shake out races.
const TASK_PROGRAMS: &[&str] = &[
    "async fn sq(n: i64) -> i64 { n * n } depart { say(await sq(7)); }",
    "async fn sq(n: i64) -> i64 { n * n } depart { let h = spawn sq(6); say(await h); }",
    "async fn sq(n: i64) -> i64 { n * n } depart { let h = spawn sq(6); cancel h; say(\"cancelled\"); }",
    "async fn add(a: u8, b: u8) -> u8 { a + b } depart { track { let x = add(1, 2); let y = add(250, 5); } say(x); say(y); }",
    "async fn flip(b: bool) -> bool { !b } async fn up(c: char) -> char { if c == 'a' { 'A' } else { c } } depart { say(await flip(true)); say(await up('a')); say(await up('b')); }",
    "signal s: i64; depart { emit s(1); emit s(2); say(listen s()); say(listen s()); }",
    "signal s: bool; signal t: u32; depart { emit t(4294967295); emit s(true); say(listen s()); say(listen t()); }",
    "signal s: i32; depart { emit s(-7); say(listen s()); }",
    "signal a: i64; signal b: i64; async fn p() -> i64 { emit a(1); emit b(2); 0 } async fn q() -> i64 { let y = listen b(); let x = listen a(); x * 10 + y } depart { track { let u = q(); let v = p(); } say(u); say(v); }",
    "async fn worker(n: i64) -> i64 { let mut s = String.new(); for _ in 0..n { s.push('a'); } let v = Vec.from([String.from(\"x\"), s]); v[1].len() as i64 } depart { let h = spawn worker(5); say(await h); say(await worker(2)); }",
    "async fn loopy(n: i64) -> i64 { let mut c = 0; while !cancelled() && c < n { c += 1; } c } depart { let h = spawn loopy(100); say(await h); say(await loopy(0)); }",
    "async fn spin() -> i64 { while !cancelled() { } 0 } depart { let h = spawn spin(); let g = spawn spin(); cancel h; cancel g; say(\"done\"); }",
    include_str!("../../../tests/run-pass/tasks_scalars.train"),
    include_str!("../../../tests/run-pass/tasks_spawn.train"),
    include_str!("../../../tests/run-pass/tasks_handles.train"),
    include_str!("../../../tests/run-pass/signals_fifo.train"),
    include_str!("../../../tests/run-pass/tasks_stress.train"),
    // Workers and signals over floats.
    include_str!("../../../tests/run-pass/tasks_floats.train"),
    "async fn half(x: f64) -> f64 { x / 2.0 } depart { say(await half(5.0)); let h = spawn half(0.5); say(await h); }",
    "async fn neg(x: f32) -> f32 { -x } depart { track { let a = neg(1.5); let b = neg(-0.0); } say(a); say(b); }",
    "signal s: f64; signal t: f32; depart { emit s(1.5); emit t(2.5); emit s(-0.0); say(listen s()); say(listen t()); say(listen s()); }",
];

// A `spawn` handle taken over by a local closure (D-071 follow-up). The
// closure's environment block is never freed (D-059), so no leak check.
const TASK_CLOSURE_PROGRAMS: &[&str] = &[
    include_str!("../../../tests/run-pass/tasks_closure_handle.train"),
    "async fn sq(n: i64) -> i64 { n * n } depart { let h = spawn sq(6); let f = || await h; say(f()); }",
    "async fn sq(n: i64) -> i64 { n * n } depart { let h = spawn sq(6); let f = |x: i64| x + await h; if true { say(f(1)); } else { say(f(2)); } }",
    "async fn sq(n: i64) -> i64 { n * n } depart { let h = spawn sq(6); let g = spawn sq(2); let f = || (await h) + (await g); say(f()); }",
    "async fn sq(n: i64) -> i64 { n * n } fn ap(f: fn() -> i64) -> i64 { f() } depart { say(ap(|| { let h = spawn sq(2); await h })); say(ap(|| await sq(3))); }",
];

// `==` and `!=` on arrays whose elements are structs, enums, floats or
// arrays, alone and inside structs and enum payloads.
const ARRAY_EQUALITY_PROGRAMS: &[&str] = &[
    include_str!("../../../tests/run-pass/array_eq_aggregates.train"),
    "struct P { x: i64, y: i64 } depart { let a = [P { x: 1, y: 2 }, P { x: 3, y: 4 }]; let b = [P { x: 1, y: 2 }, P { x: 3, y: 4 }]; let c = [P { x: 1, y: 2 }, P { x: 3, y: 5 }]; say(a == b); say(a != b); say(a == c); say(a != c); }",
    "enum E { A, B(i64), C(bool, char) } depart { let a = [E.A, E.B(2), E.C(true, 'x')]; let b = [E.A, E.B(2), E.C(true, 'x')]; let c = [E.A, E.B(2), E.C(true, 'y')]; say(a == b); say(a == c); say(a != c); }",
    "depart { let z = 0.0; let nan = z / z; say([0.0, 1.0] == [-0.0, 1.0]); say([nan] == [nan]); say([nan] != [nan]); let f: [f32; 2] = [1.5, 2.5]; let g: [f32; 2] = [1.5, 2.5]; say(f == g); }",
    "struct P { x: i64 } depart { let a = [[P { x: 1 }], [P { x: 2 }]]; let b = [[P { x: 1 }], [P { x: 2 }]]; let c = [[P { x: 1 }], [P { x: 3 }]]; say(a == b); say(a == c); let n = [[1, 2], [3, 4]]; say(n == [[1, 2], [3, 4]]); say(n != [[1, 2], [3, 5]]); }",
    "struct P { x: i64 } struct S { a: [P; 2], n: u8 } enum G { X([P; 2]), Y } depart { let s = S { a: [P { x: 1 }, P { x: 2 }], n: 1 }; let t = S { a: [P { x: 1 }, P { x: 2 }], n: 1 }; let u = S { a: [P { x: 1 }, P { x: 9 }], n: 1 }; say(s == t); say(s == u); let g = G.X([P { x: 1 }, P { x: 2 }]); let h = G.X([P { x: 1 }, P { x: 2 }]); say(g == h); say(g != G.Y); }",
    "struct F { v: [f64; 2] } enum E { C([f64; 1]), D(F) } depart { let z = 0.0; let nan = z / z; let f = F { v: [0.0, nan] }; say(f == f); say(F { v: [0.0, 1.0] } == F { v: [-0.0, 1.0] }); say(E.C([nan]) == E.C([nan])); say(E.C([0.0]) == E.C([-0.0])); say(E.D(F { v: [nan, 0.0] }) == E.D(F { v: [nan, 0.0] })); say(E.D(F { v: [0.0, 0.0] }) == E.D(F { v: [-0.0, 0.0] })); say([F { v: [0.0, 1.0] }] == [F { v: [-0.0, 1.0] }]); say([E.C([0.0])] == [E.C([-0.0])]); }",
    "struct W<T> { v: T } depart { let a = [W { v: 1 }, W { v: 2 }]; let b = [W { v: 1 }, W { v: 2 }]; say(a == b); let c: [Option<i64>; 2] = [Option.Some(1), Option.None]; let d: [Option<i64>; 2] = [Option.Some(1), Option.None]; let e: [Option<i64>; 2] = [Option.Some(2), Option.None]; say(c == d); say(c != e); }",
];

// C imports with float parameters and results; these four are in the C
// library itself on every platform, so nothing extra is linked.
const FOREIGN_PROGRAMS: &[&str] = &[
    include_str!("../../../tests/run-pass/foreign_floats.train"),
    include_str!("../../../tests/run-pass/foreign.train"),
    r#"unsafe extern "C" fn ldexp(x: f64, e: i32) -> f64; depart { say(unsafe("total") { ldexp(0.75, 3) }); let z = 0.0; say(unsafe("total") { ldexp(z / z, 1) }); say(unsafe("total") { ldexp(1.0, 2000) }); }"#,
    r#"unsafe extern "C" fn copysignf(x: f32, y: f32) -> f32; unsafe extern "C" fn copysign(x: f64, y: f64) -> f64; depart { let a: f32 = 2.5; let b: f32 = -0.0; say(unsafe("total") { copysignf(a, b) }); say(unsafe("total") { copysign(1.0e300, -1.0) }); }"#,
    r#"unsafe extern "C" fn atof(s: str) -> f64; fn parse(s: str) -> f64 { unsafe("reads a terminated literal") { atof(s) } } depart { say(parse("0.1") + parse("0.2")); say(parse("-1e3") as i64); }"#,
];

// Programs that are valid in trainc and were once misparsed or misjudged.
const PARSE_PROGRAMS: &[&str] = &[
    include_str!("../../../tests/run-pass/cast_compare.train"),
    include_str!("../../../tests/run-pass/interpolation_typed.train"),
    "depart { let x = 3; let y: i64 = 5; say(x as i64 < y); let o: Option<u8>= Option.Some(1); match o { Option.Some(v) => say(v), Option.None => say(0) } }",
];

// A task that panics ends the process with status 101 and one whole message.
const TASK_PANIC_PROGRAMS: &[&str] = &[
    include_str!("../../../tests/run-fail/tasks_panic_overflow.train"),
    include_str!("../../../tests/run-fail/tasks_panic_index.train"),
    include_str!("../../../tests/run-fail/concurrent_panic.train"),
    "async fn add(a: u8, b: u8) -> u8 { a + b } depart { say(await add(250, 6)); }",
    "async fn bad(d: i64) -> i64 { 10 / d } depart { track { let a = bad(1); let b = bad(0); } say(a + b); }",
    "signal s: i64; async fn waits() -> i64 { listen s() } async fn dies() -> i64 { assert(false); 0 } depart { track { let a = waits(); let b = dies(); } say(a); }",
];

// First-class function values and closures: `fn` values in `Vec`s, arrays,
// struct fields and enum payloads (generic ones too), function types taken
// from context (`if`/`match` branches, returns, generic arguments, earlier
// elements) and the local-expansion form `let f = |x| ...;`, lowered by the
// parser as trainc lowers it. Every program must pass through LLVM and end
// with no live strings, vecs or boxes: an environment block is counted and
// freed, with the copies it captured, by its last holder.
const CLOSURE_PROGRAMS: &[&str] = &[
    include_str!("../../../tests/run-pass/closures_first_class.train"),
    include_str!("../../../tests/run-pass/closures_generic.train"),
    include_str!("../../../tests/run-pass/closures_stored.train"),
    include_str!("../../../tests/run-pass/closures_contextual.train"),
    include_str!("../../../tests/run-pass/closures_local_expansion.train"),
    "fn dbl(x: i64) -> i64 { x * 2 } depart { let f = dbl; let g = f; let h: fn(i64) -> i64 = g; say(h(f(g(1)))); }",
    "fn mk(s: String, v: Vec<String>) -> fn(u64) -> String { |i| { let mut o = s; o.push_str(v[i]); o } } depart { let mut fs: Vec<fn(u64) -> String> = Vec.new(); for i in 0..50 { let f = mk(String.from(\"k\"), Vec.from([String.from(\"a\"), String.from(\"b\")])); if i % 2 == 0 { fs.push(f); } } let g = fs[3]; say(g(1)); fs[0] = mk(String.from(\"z\"), Vec.from([String.from(\"q\")])); let z = fs[0]; say(z(0)); say(fs.len()); }",
    "struct P { name: String, xs: Vec<i64> } struct H { f: fn(i64) -> String, tag: String } fn show(p: P) -> fn(i64) -> String { |n| { let mut o = p.name; if n + p.xs[0] > 3 { o.push('!'); } o } } depart { let h = H { f: show(P { name: String.from(\"pn\"), xs: Vec.from([2]) }), tag: String.from(\"t\") }; let h2 = h; let mut h3 = h2; h3.f = show(P { name: String.from(\"other\"), xs: Vec.from([9]) }); let a = h.f; let b = h3.f; say(a(1)); say(a(2)); say(b(0)); say(h2.tag); }",
    "enum Step { Go(fn(i64) -> i64), Twice(fn(i64) -> i64, fn(i64) -> i64), Halt } fn adder(n: i64) -> fn(i64) -> i64 { |x| x + n } fn run(steps: Vec<Step>, x: i64) -> i64 { let mut acc = x; for s in steps { match s { Step.Go(f) => { acc = f(acc); }, Step.Twice(f, g) => { acc = g(f(acc)); }, Step.Halt => { return acc; }, } } acc } depart { let k = 10; let steps = Vec.from([Step.Go(adder(1)), Step.Twice(|x| x * k, adder(k)), Step.Halt, Step.Go(adder(1000))]); say(run(steps, 1)); let again = steps; say(run(again, 2)); let mut st = steps; let last = st.pop(); match last { Step.Go(f) => say(f(0)), _ => say(0) } say(st.len()); }",
    "fn adder(n: i64) -> fn(i64) -> i64 { |x| x + n } fn twice(f: fn(i64) -> i64) -> fn(i64) -> i64 { |x| f(f(x)) } fn nest(d: i64) -> fn(i64) -> i64 { if d == 0 { adder(1) } else { twice(nest(d - 1)) } } depart { let f = nest(4); say(f(0)); let mut cur = adder(0); for i in 0..20 { let prev = cur; cur = |x| prev(x) + i; } say(cur(0)); }",
    "fn first<T>(v: Vec<T>) -> T { v[0] } fn keep<T>(v: Vec<T>, ok: fn(T) -> bool) -> Vec<T> { let mut out: Vec<T> = Vec.new(); for x in v { if ok(x) { out.push(x); } } out } fn fold<T, A>(v: Vec<T>, a: A, f: fn(A, T) -> A) -> A { let mut acc = a; for x in v { acc = f(acc, x); } acc } depart { let lim = 2; say(keep(Vec.from([1, 2, 3, 4]), |x| x > lim).len()); let names = keep(Vec.from([String.from(\"ab\"), String.from(\"c\")]), |s| s.len() > 1); say(names[0]); say(fold(Vec.from([1, 2, 3]), 10, |a, x| a + x)); let joined = fold(Vec.from([String.from(\"x\"), String.from(\"y\")]), String.new(), |a: String, s: String| { let mut o = a; o.push_str(s); o }); say(joined); let fs = keep(Vec.from([|x: i64| x + 1, |x: i64| x + 2]), |f| f(0) > 1); let f0 = first(fs); say(f0(10)); }",
    "depart { let base = String.from(\"b\"); let tag = |s| \"{base}{s}\"; let mut out = String.new(); for i in 0..3 { let t: String = tag(i); out.push_str(t); let u: String = tag(i > 0); out.push_str(u); } say(out); let pick = |v, i| v[i]; say(pick(Vec.from([1, 2]), 1)); say(pick(Vec.from([String.from(\"p\"), String.from(\"q\")]), 0)); let unused = |z| z.nope + missing(z); }",
    "fn dbl(x: i64) -> i64 { x * 2 } depart { let mut grid: Vec<Vec<fn(i64) -> i64>> = Vec.new(); for i in 0..3 { let mut row: Vec<fn(i64) -> i64> = Vec.new(); for j in 0..3 { row.push(|x| x * i + j); } grid.push(row); } let g2 = grid; let r = g2[2]; let f = r[1]; say(f(10)); let rep = [dbl; 3]; let r2 = rep; let s0 = r2[2]; say(s0(4)); let sl = g2[0].slice(1, 3); let s1 = sl[1]; say(s1(5)); let mut o: Option<Vec<fn(i64) -> i64>> = Option.Some(grid[1]); match o { Option.Some(v) => { let h = v[2]; say(h(1)); }, Option.None => say(0) } o = Option.None; match o { Option.Some(v) => say(1), Option.None => say(2) } }",
];

/// Minimum programs that must go through LLVM and match (a regression guard;
/// raise it as more of the backend is ported).
const MIN_PASSING_PROGRAMS: usize = 397 + 23 + 13 + 12 + 26;

fn find_clang() -> Option<PathBuf> {
    if let Ok(path) = std::env::var("TRAIN_CLANG") {
        if Path::new(&path).is_file() {
            return Some(PathBuf::from(path));
        }
    }
    let probe = |program: &Path| Command::new(program).arg("--version").output().is_ok_and(|o| o.status.success());
    if probe(Path::new("clang")) {
        return Some(PathBuf::from("clang"));
    }
    let fixed = PathBuf::from(r"C:\Program Files\LLVM\bin\clang.exe");
    if fixed.is_file() && probe(&fixed) {
        return Some(fixed);
    }
    None
}

struct Tools {
    dir: PathBuf,
    root: PathBuf,
    clang: PathBuf,
    /// Source on stdin, IR on stdout.
    compile: PathBuf,
    /// Entry path on stdin, IR on stdout.
    compile_paths: PathBuf,
    /// The runtime objects: `rt.carriage` compiled by the backend in library
    /// mode, and the IR files of `selfhost/rt`.
    runtime: Vec<PathBuf>,
}

fn build_tools(clang: PathBuf) -> Tools {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../selfhost");
    // Two tests in this file build tools at the same time.
    static NEXT: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
    let n = NEXT.fetch_add(1, std::sync::atomic::Ordering::SeqCst);
    let dir = std::env::temp_dir().join(format!("train-llvm-{}-{n}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    // The drivers' input shims are LLVM IR too (`io.ll` and the platform file).
    let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
    let ir_object = |path: &Path, name: &str| {
        let object = dir.join(format!("{name}.o"));
        let built = Command::new(&clang)
            .args(["-c", "-O1", "-Wno-override-module"])
            .arg(path)
            .arg("-o")
            .arg(&object)
            .output()
            .unwrap();
        assert!(
            built.status.success(),
            "clang rejected {}: {}",
            path.display(),
            String::from_utf8_lossy(&built.stderr)
        );
        object
    };
    let objects = [ir_object(&root.join("rt/io.ll"), "io"), ir_object(&root.join("rt").join(platform), "platform")];
    let build = |driver: &str, name: &str, links: &[&PathBuf]| {
        let exe = dir.join(locomotive::exe_name(name));
        let mut command = Command::new(env!("CARGO_BIN_EXE_trainc"));
        command.arg(root.join("src").join(driver));
        for object in links {
            command.arg("--link").arg(object);
        }
        let status = command.arg("-o").arg(&exe).status().unwrap();
        assert!(status.success(), "trainc could not build {driver}");
        exe
    };
    let compile = build("compile_llvm.train", "compile_llvm", &[&objects[0], &objects[1]]);
    let compile_paths = build("compile_paths_llvm.train", "compile_paths_llvm", &[&objects[0], &objects[1]]);
    // The runtime is Train source: compile it to IR with the library driver.
    let library = build("compile_lib_llvm.train", "compile_lib_llvm", &[&objects[0], &objects[1]]);
    let source = std::fs::read(root.join("rt/rt.carriage")).unwrap();
    let (status, ir) = run_driver(&library, &source, &root);
    assert_eq!(status, Some(0), "the runtime does not compile: {ir}");
    std::fs::write(dir.join("rt.ll"), &ir).unwrap();
    let runtime = vec![
        ir_object(&dir.join("rt.ll"), "runtime_rt"),
        ir_object(&root.join("rt/arith.ll"), "runtime_arith"),
        ir_object(&root.join("rt/mem.ll"), "runtime_mem"),
        ir_object(&root.join("rt/exit.ll"), "runtime_exit"),
        objects[1].clone(),
    ];
    Tools { dir, root, clang, compile, compile_paths, runtime }
}

/// Run a driver on `input`, from `railway` when the entry is a path.
fn run_driver(exe: &Path, input: &[u8], railway: &Path) -> (Option<i32>, String) {
    let mut child = Command::new(exe)
        .env("TRAIN_RAILWAY", railway)
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .unwrap();
    child.stdin.take().unwrap().write_all(input).unwrap();
    let out = child.wait_with_output().unwrap();
    (out.status.code(), String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"))
}

#[derive(Default)]
struct Tally {
    passed: usize,
    rejected: usize,
    failures: Vec<String>,
}

impl Tally {
    fn add(&mut self, label: &str, outcome: Outcome, source: &str) {
        match outcome {
            Outcome::Passed => self.passed += 1,
            Outcome::Rejected => self.rejected += 1,
            Outcome::Failed(why) => self.failures.push(format!("[{label}] {source}\n    {why}")),
        }
    }
}

enum Outcome {
    Passed,
    /// The driver reported T0099 and emitted no IR.
    Rejected,
    Failed(String),
}

/// Compile `ir` with clang, linked with the exported runtime, into `exe`.
fn build_ir(tools: &Tools, ir: &str, stem: &str) -> Result<PathBuf, String> {
    let ll = tools.dir.join(format!("{stem}.ll"));
    let exe = tools.dir.join(locomotive::exe_name(stem));
    std::fs::write(&ll, ir).unwrap();
    let built = Command::new(&tools.clang)
        .args(["-O1", "-Wno-override-module"])
        .arg(&ll)
        .args(&tools.runtime)
        // As trainself links a program that imports `printf` or a relative.
        .args(cfg!(target_env = "msvc").then_some("-llegacy_stdio_definitions"))
        .arg("-o")
        .arg(&exe)
        .output()
        .unwrap();
    if built.status.success() {
        Ok(exe)
    } else {
        Err(format!("clang rejected the IR: {}", String::from_utf8_lossy(&built.stderr)))
    }
}

fn panic_line(stderr: &str) -> String {
    stderr
        .lines()
        .find(|l| l.contains("panic:"))
        .and_then(|l| l.split("panic: ").nth(1))
        .unwrap_or("")
        .trim_end()
        .split(": the length")
        .next()
        .unwrap()
        .to_string()
}

/// One stdin program: LLVM driver, clang, run, compare with `trainc`.
fn check_program(tools: &Tools, source: &str, stem: &str, leak_check: bool) -> Outcome {
    let (status, ir) = run_driver(&tools.compile, source.as_bytes(), &tools.root);
    if status != Some(0) {
        return if ir.contains("T0099") {
            Outcome::Rejected
        } else {
            Outcome::Failed(format!("driver exit {status:?}: {ir}"))
        };
    }
    let exe = match build_ir(tools, &ir, stem) {
        Ok(exe) => exe,
        Err(e) => return Outcome::Failed(format!("{e}\n{ir}")),
    };
    let fixture = tools.dir.join(format!("{stem}.train"));
    let native = tools.dir.join(locomotive::exe_name(&format!("{stem}_ref")));
    std::fs::write(&fixture, source).unwrap();
    let reference = Command::new(env!("CARGO_BIN_EXE_trainc")).arg(&fixture).arg("-o").arg(&native).output().unwrap();
    if !reference.status.success() {
        return Outcome::Failed(format!("trainc rejects the program: {}", String::from_utf8_lossy(&reference.stderr)));
    }
    let expected = Command::new(&native).output().unwrap();
    let actual = Command::new(&exe).env("TRAIN_STATS", "1").output().unwrap();
    let (want_err, got_err) = (String::from_utf8_lossy(&expected.stderr), String::from_utf8_lossy(&actual.stderr));
    if actual.status.code() != expected.status.code() || actual.stdout != expected.stdout {
        return Outcome::Failed(format!(
            "expected {:?} {:?}, got {:?} {:?} {got_err}",
            expected.status.code(),
            String::from_utf8_lossy(&expected.stdout),
            actual.status.code(),
            String::from_utf8_lossy(&actual.stdout)
        ));
    }
    // Messages that name a source position or a runtime handle differ by design;
    // the arithmetic, `as` and negation panics must read exactly as trainc's.
    // An assertion names its file in trainc; the stdin driver has no file name,
    // so only `line:col` is compared. Workers of one group race to panic first,
    // so a task program's assertion is compared by kind only.
    let racing = stem.starts_with("task");
    let position = |line: String| match line.strip_prefix("assertion failed at ") {
        Some(_) if racing => "assertion failed at".to_string(),
        Some(at) => {
            let mut parts = at.rsplitn(3, ':');
            let (col, row) = (parts.next().unwrap_or(""), parts.next().unwrap_or(""));
            format!("assertion failed at {row}:{col}")
        }
        None => line,
    };
    let want_line = position(panic_line(&want_err));
    let comparable = [
        "assertion failed at",
        "index out of bounds",
        "pop from empty vector",
        "attempt to",
        "value out of range for",
        "invalid Unicode scalar",
        "slice out of bounds",
        "invalid UTF-8 boundary",
    ]
    .iter()
    .any(|p| want_line.starts_with(p));
    if expected.status.code() == Some(101) && comparable && want_line != position(panic_line(&got_err)) {
        return Outcome::Failed(format!("panic message differs: {want_err} / {got_err}"));
    }
    if leak_check && (!got_err.contains("live strings=0 vecs=0 boxes=0") || got_err.contains("task leak")) {
        return Outcome::Failed(format!("leak: {got_err}"));
    }
    Outcome::Passed
}

/// One `tests/` case: an entry path through the path driver.
fn check_case(tools: &Tools, id: &str, file: &Path) -> Outcome {
    let railway = tools.root.join("../railway");
    let path = file.to_string_lossy().replace('\\', "/");
    // The request: the entry path, no Railway line (the environment names
    // it), and the platform whose carriage variants are loaded (D-101).
    let request = format!("{path}\n\n!platform={}", locomotive::host_platform());
    let (status, ir) = run_driver(&tools.compile_paths, request.as_bytes(), &railway);
    if status != Some(0) {
        return if ir.contains("T0099") {
            Outcome::Rejected
        } else {
            Outcome::Failed(format!("driver exit {status:?}: {ir}"))
        };
    }
    let stem = id.replace('/', "_");
    let exe = match build_ir(tools, &ir, &stem) {
        Ok(exe) => exe,
        Err(e) => return Outcome::Failed(e),
    };
    let run = Command::new(&exe).env("TRAIN_STATS", "1").output().unwrap();
    let norm = |b: &[u8]| String::from_utf8_lossy(b).replace("\r\n", "\n");
    if id.starts_with("run-pass/") {
        let expected = norm(&std::fs::read(file.with_extension("out")).unwrap_or_default());
        if run.status.code() != Some(0) || norm(&run.stdout) != expected {
            return Outcome::Failed(format!("exit {:?}, output differs: {}", run.status.code(), norm(&run.stdout)));
        }
    } else {
        let first = std::fs::read_to_string(file).unwrap();
        let want = first.lines().next().and_then(|l| l.strip_prefix("// panic:")).unwrap_or("").trim().to_string();
        let err = norm(&run.stderr);
        if run.status.code() != Some(101) || !err.starts_with(&format!("train: panic: {want}")) {
            return Outcome::Failed(format!("exit {:?}, stderr {err}", run.status.code()));
        }
    }
    Outcome::Passed
}

fn baseline_cases() -> Vec<(String, PathBuf)> {
    let repo = Path::new(env!("CARGO_MANIFEST_DIR")).join("../..");
    let text = std::fs::read_to_string(repo.join("tests/parity-baseline.txt")).unwrap();
    let mut cases = Vec::new();
    for id in text.lines().map(str::trim).filter(|l| !l.is_empty() && !l.starts_with('#')) {
        if !(id.starts_with("run-pass/") || id.starts_with("run-fail/")) {
            continue;
        }
        let (kind, name) = id.split_once('/').unwrap();
        let single = repo.join("tests").join(kind).join(format!("{name}.train"));
        let file = if single.is_file() { single } else { repo.join("tests").join(kind).join(name).join("main.train") };
        cases.push((id.to_string(), file));
    }
    cases
}

#[test]
fn llvm_backend_matches_trainc() {
    let Some(clang) = find_clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG or install LLVM)");
        return;
    };
    let tools = build_tools(clang);
    let mut tally = Tally::default();
    let groups: [(&str, &[&str], bool); 17] = [
        ("tasks", TASK_PROGRAMS, true),
        ("task closures", TASK_CLOSURE_PROGRAMS, false),
        ("array equality", ARRAY_EQUALITY_PROGRAMS, true),
        ("foreign", FOREIGN_PROGRAMS, false),
        ("parsing", PARSE_PROGRAMS, false),
        ("closures", CLOSURE_PROGRAMS, true),
        ("task panics", TASK_PANIC_PROGRAMS, false),
        ("scalar", SCALAR_PROGRAMS, false),
        ("panic", PANIC_PROGRAMS, false),
        ("ownership", OWNERSHIP_PROGRAMS, true),
        ("leak-free", LEAK_FREE_PROGRAMS, true),
        ("generics", GENERIC_PROGRAMS, false),
        ("traits", TRAIT_PROGRAMS, false),
        ("generic methods", GENERIC_METHOD_PROGRAMS, true),
        ("generic method closures", GENERIC_METHOD_FN_PROGRAMS, true),
        ("floats", FLOAT_PROGRAMS, false),
        ("casts", CAST_PROGRAMS, false),
    ];
    for (label, programs, leak) in groups {
        let before = (tally.passed, tally.rejected);
        for (i, source) in programs.iter().enumerate() {
            let outcome = check_program(&tools, source, &format!("{label}_{i}"), leak);
            tally.add(label, outcome, source);
        }
        println!(
            "{label}: {} passed through LLVM, {} rejected (T0099)",
            tally.passed - before.0,
            tally.rejected - before.1
        );
        if ["floats", "casts", "closures", "task closures", "array equality", "foreign", "parsing"].contains(&label)
            || label.starts_with("generic method")
        {
            assert_eq!(tally.rejected - before.1, 0, "the {label} programs must all compile through LLVM");
        }
    }
    let before = (tally.passed, tally.rejected);
    for (id, file) in baseline_cases() {
        let outcome = check_case(&tools, &id, &file);
        tally.add("tests/", outcome, &id);
    }
    println!(
        "tests/ cases: {} passed through LLVM, {} rejected (T0099)",
        tally.passed - before.0,
        tally.rejected - before.1
    );
    let Tally { passed, rejected, failures } = tally;
    println!("LLVM backend total: {passed} passed, {rejected} rejected with T0099, {} failed", failures.len());
    let _ = std::fs::remove_dir_all(&tools.dir);
    assert!(failures.is_empty(), "{} failures:\n{}", failures.len(), failures.join("\n---\n"));
    assert!(passed >= MIN_PASSING_PROGRAMS, "only {passed} programs passed through LLVM");
}

/// A C import from a system library: `sqrt`, `pow` and `sqrtf` from libm,
/// linked with `-lm` here and `--link-lib m` for trainc. (On Windows they are
/// in the C runtime that is linked anyway; `sqrtf` stands for the `f32`
/// imports because the UCRT exports it, while `fabsf` is only an inline
/// function in its headers.)
#[test]
fn llvm_foreign_floats_from_libm() {
    let Some(clang) = find_clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG or install LLVM)");
        return;
    };
    let tools = build_tools(clang);
    let source = r#"unsafe extern "C" fn sqrt(x: f64) -> f64;
unsafe extern "C" fn pow(x: f64, y: f64) -> f64;
unsafe extern "C" fn sqrtf(x: f32) -> f32;
fn root(x: f64) -> f64 { unsafe("sqrt is total") { sqrt(x) } }
depart {
    say(root(2.0));
    say(root(-1.0));
    let e = 10.0;
    say(unsafe("pow is total") { pow(2.0, e) });
    let a: f32 = 2.25;
    say(unsafe("sqrtf is total") { sqrtf(a) });
    say(root(unsafe("pow is total") { pow(3.0, 2.0) }) as i64);
}"#;
    let (status, ir) = run_driver(&tools.compile, source.as_bytes(), &tools.root);
    assert_eq!(status, Some(0), "the driver rejects the program: {ir}");
    let ll = tools.dir.join("libm.ll");
    let exe = tools.dir.join(locomotive::exe_name("libm"));
    std::fs::write(&ll, &ir).unwrap();
    let mut link = Command::new(&tools.clang);
    link.args(["-O1", "-Wno-override-module"]).arg(&ll).args(&tools.runtime).arg("-o").arg(&exe);
    if !cfg!(windows) {
        link.arg("-lm");
    }
    let built = link.output().unwrap();
    assert!(built.status.success(), "clang: {}", String::from_utf8_lossy(&built.stderr));
    let fixture = tools.dir.join("libm.train");
    let native = tools.dir.join(locomotive::exe_name("libm_ref"));
    std::fs::write(&fixture, source).unwrap();
    let mut reference = Command::new(env!("CARGO_BIN_EXE_trainc"));
    reference.arg(&fixture).arg("-o").arg(&native);
    if !cfg!(windows) {
        reference.args(["--link-lib", "m"]);
    }
    let reference = reference.output().unwrap();
    assert!(reference.status.success(), "trainc: {}", String::from_utf8_lossy(&reference.stderr));
    let expected = Command::new(&native).output().unwrap();
    let actual = Command::new(&exe).output().unwrap();
    assert_eq!(expected.status.code(), Some(0));
    assert_eq!(actual.status.code(), Some(0), "{}", String::from_utf8_lossy(&actual.stderr));
    assert_eq!(String::from_utf8_lossy(&actual.stdout), String::from_utf8_lossy(&expected.stdout));
    assert!(String::from_utf8_lossy(&expected.stdout).replace("\r\n", "\n").starts_with("1.4142135623730951\n"));
    let _ = std::fs::remove_dir_all(&tools.dir);
}

/// Race hunt (D-071): the task programs are built once through LLVM and run
/// many times; every run must print exactly what `trainc` printed (the
/// checked-in `.out`) and exit 0, with no leaked strings, vecs or boxes in the
/// main thread.
#[test]
fn llvm_tasks_stress_runs() {
    let Some(clang) = find_clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG or install LLVM)");
        return;
    };
    let tools = build_tools(clang);
    let repo = Path::new(env!("CARGO_MANIFEST_DIR")).join("../..");
    let runs = 25;
    for name in ["tasks_scalars", "tasks_spawn", "tasks_handles", "signals_fifo", "tasks_stress"] {
        let file = repo.join("tests/run-pass").join(format!("{name}.train"));
        let source = std::fs::read(&file).unwrap();
        let (status, ir) = run_driver(&tools.compile, &source, &tools.root);
        assert_eq!(status, Some(0), "{name}: the driver rejects the program: {ir}");
        let exe = build_ir(&tools, &ir, &format!("stress_{name}")).unwrap();
        let want = std::fs::read_to_string(file.with_extension("out")).unwrap().replace("\r\n", "\n");
        for run in 0..runs {
            let out = Command::new(&exe).env("TRAIN_STATS", "1").output().unwrap();
            let got = String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n");
            let err = String::from_utf8_lossy(&out.stderr);
            assert_eq!(out.status.code(), Some(0), "{name} run {run}: {err}");
            assert_eq!(got, want, "{name} run {run}");
            assert!(
                err.contains("live strings=0 vecs=0 boxes=0") && !err.contains("task leak"),
                "{name} run {run} leaked: {err}"
            );
        }
    }
    let _ = std::fs::remove_dir_all(&tools.dir);
}
