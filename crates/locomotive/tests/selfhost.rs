use std::io::Write;
use std::path::Path;
use std::process::{Command, Stdio};

#[test]
fn parse_piped_source() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../selfhost");
    let dir = std::env::temp_dir().join(format!("train-parser-{}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    let objects = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .static_crt(true)
        .cargo_metadata(false)
        .out_dir(&dir)
        .file(root.join("runtime/input.c"))
        .compile_intermediates();
    let exe = dir.join(locomotive::exe_name("parser"));
    assert!(Command::new(env!("CARGO_BIN_EXE_trainc"))
        .arg(root.join("src/main.train"))
        .arg("--link")
        .arg(&objects[0])
        .arg("-o")
        .arg(&exe)
        .status()
        .unwrap()
        .success());
    let run = |bytes: &[u8]| {
        let mut child = Command::new(&exe).stdin(Stdio::piped()).stdout(Stdio::piped()).spawn().unwrap();
        child.stdin.take().unwrap().write_all(bytes).unwrap();
        let result = child.wait_with_output().unwrap();
        (result.status.code(), String::from_utf8(result.stdout).unwrap().replace("\r\n", "\n"))
    };
    let (status, tree) = run("depart { let a = &x; let b = &mut y; let c = move z; say(\"é\"); }".as_bytes());
    assert_eq!(status, Some(0), "{tree}");
    for part in ["= &x", "= &mut y", "= move z", "é"] {
        assert!(tree.contains(part), "{tree}");
    }
    let (status, error) = run(b"\r\n\xff");
    assert_eq!(status, Some(1));
    assert!(error.contains("T0001 at 2..3"), "{error}");
    assert_eq!(run(b"depart { let a = &mut ; }").0, Some(1));
    let (status, tree) = run(br#"depart { say("{{x}} {1+2} {f(4)}\n"); }"#);
    assert_eq!(status, Some(0), "{tree}");
    assert!(tree.contains("{x} {(+ 1 2)} {(call f 4)}\n"), "{tree}");
    for (source, code) in [
        (r#"depart { say("{}"); }"#, "T0011"),
        (r#"depart { say("x\q"); }"#, "T0005 at 15..17"),
        (r#"depart { say("{x x}"); }"#, "T0010"),
        (r#"depart { unsafe(" ") {} }"#, "T0010"),
        (r#"unsafe extern "X" fn f(); depart {}"#, "T0085"),
    ] {
        let (status, message) = run(source.as_bytes());
        assert_eq!(status, Some(1), "{source}");
        assert!(message.contains(code), "{message}");
    }
    for entry in std::fs::read_dir(root.join("../tests/run-pass")).unwrap() {
        let path = entry.unwrap().path();
        if path.extension().is_some_and(|ext| ext == "train") {
            let (status, text) = run(&std::fs::read(&path).unwrap());
            assert_eq!(status, Some(0), "{}: {text}", path.display());
        }
    }
    assert!(Command::new(env!("CARGO_BIN_EXE_trainc"))
        .arg(root.join("src/validate.train"))
        .arg("--link")
        .arg(&objects[0])
        .arg("-o")
        .arg(&exe)
        .status()
        .unwrap()
        .success());
    let fixture = dir.join("compare.train");
    for (source, diagnostic) in [
        ("fn twice(n: i64) -> i64 { n * 2 } depart { say(twice(21)); }", ""),
        ("depart { let x: i8 = -128; say(x); }", ""),
        ("depart { let x: i8 = -129; }", "T0027"),
        ("depart { let x: u8 = 256; }", "T0027"),
        ("depart { say(missing); }", "T0020"),
        ("depart { let x = 1; x = 2; }", "T0022"),
        ("depart { let mut x = 1; { let w = &mut x; w += 1; } say(x); }", ""),
        ("depart { let mut x = 1; let a = &x; x = 2; }", "T0081"),
        ("depart { let mut x = 1; let a = &mut x; say(x); }", "T0081"),
        ("depart { let mut x = 1; if true { let y = move x; } say(x); }", "T0080"),
        ("depart { let mut x = 1; let y = move x; if true {x=1;} else {x=2;} say(x); }", ""),
        ("depart { let mut i = 0; while i < 3 { i += 1; } say(i); }", ""),
        ("depart { let mut x = 1; let mut n = 0; while n < 2 { let y = move x; n += 1; } }", "T0080"),
        ("depart { let mut i = 0; loop { i += 1; if i >= 4 { break; } } say(i); }", ""),
        ("depart { break; }", "T0029"),
        ("depart { let mut i = 0; continue; }", "T0029"),
        ("struct P { x: i64, y: i64 } depart { let p = P { x: 1, y: 2 }; say(p.x); say(p.y); }", ""),
        ("struct P { x: i64, y: i64 } depart { let p = P { x: 1 }; }", "T0038"),
        ("struct P { x: i64 } depart { let p = P { x: 1, z: 2 }; }", "T0038"),
        ("struct P { x: i64 } depart { let p = P { x: true }; }", "T0021"),
        ("depart { let a = 1; say(a.x); }", "T0039"),
        ("struct P { x: i64 } depart { let p = P { x: 1 }; p.x = 9; }", "T0022"),
        ("struct P { x: i64 } depart { let mut p = P { x: 1 }; p.x = 9; say(p.x); }", ""),
        ("struct P { x: i64 } depart { let p = P { x: 1 }; say(p); }", "T0021"),
        ("struct A { n: i64 } struct B { a: A, m: i64 } depart { let b = B { a: A { n: 5 }, m: 7 }; say(b.a.n); say(b.m); }", ""),
        ("enum E { A, B } depart { let e = E.A; let n = match e { E.A => 1, E.B => 2 }; say(n); }", ""),
        ("enum E { N, S(i64) } depart { let e = E.S(7); let n = match e { E.N => 0, E.S(v) => v }; say(n); }", ""),
        ("enum E { A, B } depart { let e = E.A; let n = match e { E.A => 1 }; say(n); }", "T0060"),
        ("enum E { A, B, C } depart { let e = E.A; let n = match e { E.A => 1, _ => 2 }; say(n); }", ""),
        ("depart { let x = 3; let n = match x { 1 => 10, _ => 20 }; say(n); }", ""),
        ("depart { let x = 3; let n = match x { 1 => 10, 2 => 20 }; say(n); }", "T0060"),
        ("depart { let b = true; let n = match b { true => 1, false => 0 }; say(n); }", ""),
        ("enum E { A } depart { let e = E.Z; }", "T0039"),
        ("enum E { A, B } depart { let e = E.A; let n = match e { E.A => 1, E.B => true }; }", "T0021"),
        ("depart { let x = 5; let n = match x { v => v + 1 }; say(n); }", ""),
        ("enum E { A } depart { let e = E.A; say(e); }", "T0021"),
        (r#"depart { let s = String.from("hi"); say(s); }"#, ""),
        (r#"depart { let mut s = String.new(); s.push_str("ab"); say(s); say(s.len()); }"#, ""),
        (r#"depart { let s = String.new(); s.push_str("x"); }"#, "T0022"),
        (r#"depart { let s = String.from("x"); say(s == String.from("x")); }"#, ""),
        (r#"depart { let x = 7; say("n={x}"); }"#, ""),
        (r#"depart { let mut s = String.from("a"); s.push('z'); say(s); }"#, ""),
        ("depart { let v = Vec.from([1, 2, 3]); say(v.len()); say(v[0]); }", ""),
        ("depart { let mut v = Vec.from([1]); v.push(2); say(v[1]); }", ""),
        ("depart { let v: Vec<i64> = Vec.new(); say(v.len()); }", ""),
        ("depart { let v = Vec.from([1]); v.push(2); }", "T0022"),
        ("depart { let v = Vec.from([1]); say(v); }", "T0021"),
        ("depart { let v = Vec.from([1, true]); }", "T0021"),
        ("depart { let x = 5; say(x[0]); }", "T0066"),
        ("depart { let mut v = Vec.from([1, 2]); let x = v.pop(); say(x); say(v.len()); }", ""),
        ("depart { let v = Vec.from([1]); let x = v.pop(); say(x); }", "T0022"),
        (r#"struct C { n: i64 } impl C { fn new(n: i64) -> C { Self { n: n } } fn get(&self) -> i64 { self.n } fn bump(&mut self, d: i64) { self.n += d; } fn take(self) -> i64 { self.n * 2 } } depart { let mut c = C.new(1); c.bump(2); say(c.get()); say(c.take()); }"#, ""),
        (r#"struct C { n: i64 } impl C { fn new(n: i64) -> C { Self { n: n } } fn get(&self) -> i64 { self.n } fn bump(&mut self, d: i64) { self.n += d; } fn take(self) -> i64 { self.n * 2 } } depart { let c = C.new(1); c.bump(2); }"#, "T0022"),
        (r#"struct C { n: i64 } impl C { fn new(n: i64) -> C { Self { n: n } } fn get(&self) -> i64 { self.n } fn bump(&mut self, d: i64) { self.n += d; } fn take(self) -> i64 { self.n * 2 } } depart { let c = C.new(1); say(c.nope()); }"#, "T0039"),
        (r#"struct C { n: i64 } impl C { fn new(n: i64) -> C { Self { n: n } } fn get(&self) -> i64 { self.n } fn bump(&mut self, d: i64) { self.n += d; } fn take(self) -> i64 { self.n * 2 } } depart { let mut c = C.new(1); c.bump(); }"#, "T0023"),
        (r#"struct C { n: i64 } impl C { fn new(n: i64) -> C { Self { n: n } } fn get(&self) -> i64 { self.n } fn bump(&mut self, d: i64) { self.n += d; } fn take(self) -> i64 { self.n * 2 } } depart { let c = C.new(1); say(c.get(5)); }"#, "T0023"),
        (r#"struct C { n: i64 } impl C { fn new(n: i64) -> C { Self { n: n } } fn get(&self) -> i64 { self.n } fn bump(&mut self, d: i64) { self.n += d; } fn take(self) -> i64 { self.n * 2 } } depart { let c = C.new(true); }"#, "T0021"),
        (r#"struct W { c: i64 } struct O { w: W } impl W { fn inc(&mut self) { self.c += 1; } } depart { let mut o = O { w: W { c: 0 } }; o.w.inc(); say(o.w.c); }"#, ""),
        (r#"struct W { c: i64 } impl W { fn inc(&mut self) { self.c += 1; } } depart { let w = W { c: 0 }; w.inc(); }"#, "T0022"),
        // Ownership and borrow checking parity (docs/OWNERSHIP_DIAGNOSTICS.md).
        ("struct P { x: i64 } depart { let mut p = P { x: 1 }; let q = move p; p.x = 2; }", "T0080"),
        ("struct P { x: i64 } depart { let p = P { x: 1 }; let q = move p; say(p.x); }", "T0080"),
        ("struct P { x: i64 } depart { let mut p = P { x: 1 }; let q = move p; p = P { x: 2 }; say(p.x); }", ""),
        ("depart { let x = String.from(\"a\"); let n = 1; match n { 1 => { let y = move x; }, _ => {} } say(x); }", "T0080"),
        ("depart { let x = String.from(\"a\"); let n = 1; let k = match n { 1 => { let y = move x; 1 }, _ => 2 }; say(x); }", "T0080"),
        ("depart { let x = 1; let mut i = 0; while i < 3 { if i == 1 { let y = move x; break; } i += 1; } say(x); }", "T0080"),
        ("depart { let x = 1; let mut i = 0; while i < 3 { i += 1; if i == 1 { let y = move x; continue; } say(x); } }", "T0080"),
        ("depart { let x = 1; loop { if true { let y = move x; break; } } say(x); }", "T0080"),
        ("depart { let x = 1; let mut i = 0; while i < 3 { i += 1; if i == 1 { let y = move x; return; } say(x); } }", ""),
        ("fn f(s: String) { let t = move s; say(s); } depart { f(String.new()); }", "T0080"),
        ("fn f(s: String) -> String { let t = move s; t } depart { say(f(String.new())); }", ""),
        ("depart { let mut v = Vec.from([1]); v.push(v.pop()); }", "T0081"),
        ("depart { let mut s = String.new(); s.push_str(\"a\"); let a = &s; say(s.len()); say(a.len()); }", ""),
        ("depart { let mut s = String.new(); let a = &mut s; a.push_str(\"a\"); say(s.len()); }", "T0081"),
        ("depart { let mut x = 1; let a = &x; let b = &mut x; }", "T0081"),
        ("depart { let mut x = 1; let a = &mut x; let b = &mut x; }", "T0081"),
        ("depart { let mut x = 1; let a = &x; let b = &x; say(a); say(b); x = 2; }", "T0081"),
        ("depart { let mut x = 1; { let a = &x; } x = 2; }", ""),
        ("depart { let x = 1; let a = &x; a = 2; }", "T0022"),
        ("depart { let mut x = 1; let a = &mut x; a = 2; say(a); }", ""),
        ("depart { let mut x = 1; let a = &x; let y = move a; }", "T0082"),
        ("depart { let mut x = 1; let a = &mut x; let y = move x; }", "T0081"),
        ("depart { let mut x = 1; let a = &x; let y = move x; say(a); }", "T0081"),
        ("depart { let mut x = 1; let y = move x; let z = move x; }", "T0080"),
        ("depart { let mut x = 1; let y = move x; let a = &x; }", "T0080"),
        ("depart { let mut x = 1; let y = move x; let a = &mut x; }", "T0080"),
        ("depart { let mut x = 1; let y = move x; x += 1; }", "T0080"),
        ("depart { let mut x = 1; let y = move x; x = 2; x += 1; say(x); }", ""),
        ("depart { let x = 1; let a = &x; let b = move a; }", "T0082"),
        ("depart { let mut x = 1; let mut a = &x; }", "T0082"),
        ("depart { let mut x = 1; let a: i64 = &x; }", "T0082"),
        ("depart { let x = 1; let y: i64 = move x; say(y); }", ""),
        ("depart { let x = 1; let y: bool = move x; }", "T0021"),
        ("depart { let x = String.from(\"a\"); if true { let y = move x; } else { say(x); } }", ""),
        ("depart { let x = String.from(\"a\"); if true { let y = move x; } else { let z = move x; } say(1); }", ""),
        ("depart { let x = String.from(\"a\"); let b = true; if b { let y = move x; } else { } say(1); }", ""),
        ("depart { let x = 1; let y = move x; say(y); let x = 5; say(x); }", ""),
        ("depart { let x = 1; let y = move x; { let x = 5; say(x); } }", ""),
        ("depart { let x = 1; for i in 0..3 { let y = move x; } }", "T0080"),
        ("depart { let x = 1; for i in 0..3 { say(i); } let y = move x; say(y); }", ""),
        ("depart { let mut v = Vec.from([1]); let r = &v; say(v.len()); say(r.len()); }", ""),
        ("depart { let mut v = Vec.from([1]); let r = &mut v; say(v.len()); }", "T0081"),
        ("depart { let mut v = Vec.from([1]); let r = &v; v[0] = 2; }", "T0081"),
        ("depart { let mut v = Vec.from([1]); let r = &v; let q = move v; }", "T0081"),
        ("depart { let mut v = Vec.from([1]); let w = move v; v.push(1); }", "T0080"),
        ("depart { let mut v = Vec.from([1]); let w = move v; say(v[0]); }", "T0080"),
        ("depart { let mut v = Vec.from([1]); let w = move v; v[0] = 1; }", "T0080"),
        ("depart { let mut v = Vec.from([1]); let w = move v; v = Vec.new(); v.push(2); say(v[0]); }", ""),
        ("depart { let mut s = String.new(); let w = move s; s.push_str(\"a\"); }", "T0080"),
        ("depart { let mut s = String.new(); let w = move s; say(\"{s}\"); }", "T0080"),
        ("struct P { n: String } depart { let p = P { n: String.new() }; let q = move p; say(p.n); }", "T0080"),
        ("struct P { n: String } depart { let mut p = P { n: String.new() }; let t = move p; p = P { n: String.new() }; say(p.n.len()); }", ""),
        ("struct P { n: i64 } depart { let mut p = P { n: 1 }; let a = &p; p.n = 2; }", "T0081"),
        ("struct P { n: i64 } depart { let mut p = P { n: 1 }; let a = &mut p; say(p.n); }", "T0081"),
        ("struct P { n: i64 } depart { let mut p = P { n: 1 }; let a = &mut p; a.n = 5; say(p.n); }", "T0081"),
        ("struct P { n: i64 } depart { let p = P { n: 1 }; let a = &mut p; }", "T0081"),
        ("struct P { n: i64 } depart { let mut p = P { n: 1 }; let a = &p; say(a.n); say(p.n); }", ""),
        ("depart { let mut x = 1; let a = &mut x; if true { let b = &x; } }", "T0081"),
        ("depart { let mut x = 1; if true { let a = &mut x; a += 1; } say(x); }", ""),
        ("depart { let x = 1; let a = &x; let c = a + 1; say(c); }", ""),
        ("depart { let mut x = 1; let a = &x; x += 1; }", "T0081"),
        ("depart { let x = 1; let a = &x; let b = &x; say(a + b); }", ""),
        ("enum E { A(String), B } depart { let e = E.A(String.new()); let f = move e; match e { E.A(s) => {}, E.B => {} } }", "T0080"),
        ("enum E { A(String), B } depart { let e = E.B; match e { E.A(s) => { let t = move s; say(s); }, E.B => {} } }", "T0080"),
        ("enum E { A(i64), B } depart { let e = E.A(1); let k = match e { E.A(n) => { let m = move n; 1 }, E.B => 2 }; say(k); }", ""),
        ("depart { let x = 1; let c = true; let y = if c { move x } else { 2 }; }", "T0010"),
        ("depart { let x = 1; let a = &x; x = 2; }", "T0022"),
        ("depart { let mut v = Vec.from([1]); let r = &v; v.push(2); }", "T0081"),
        ("depart { let v = Vec.from([1]); let r = &v; v.push(2); }", "T0022"),
        ("depart { let mut s = String.new(); let r = &s; s.push_str(\"a\"); }", "T0081"),
        ("depart { let mut s = String.new(); let r = &mut s; s.push_str(\"a\"); }", "T0081"),
        ("depart { let mut x = 1; let y = String.from(\"a\"); match x { 1 => { let t = move y; }, _ => { say(y); } } }", ""),
        ("depart { let y = String.from(\"a\"); let x = 1; match x { 1 => { let t = move y; }, _ => { let u = move y; } } say(1); }", ""),
        ("depart { let mut y = String.from(\"a\"); let x = 1; match x { 1 => { let t = move y; y = String.new(); }, _ => { y = String.new(); let q = move y; y = String.new(); } } say(y); }", ""),
        ("depart { let y = String.from(\"a\"); let x = 1; match x { 1 => { let t = move y; return; }, _ => { say(y); } } say(y); }", ""),
        ("depart { let y = String.from(\"a\"); let x = 1; match x { 1 => { let t = move y; return; }, _ => {} } say(y); }", ""),
        ("depart { let y = String.from(\"a\"); let x = 1; match x { 1 => { let t = move y; }, _ => {} } say(y); }", "T0080"),
        ("depart { let x = 1; while true { let y = move x; break; } }", ""),
        ("depart { let x = 1; loop { let y = move x; break; } say(x); }", "T0080"),
        ("depart { let mut x = 1; loop { let y = move x; x = 2; break; } say(x); }", ""),
        ("depart { let x = 1; let mut i = 0; loop { if i > 3 { break; } let y = move x; continue; } say(x); }", "T0080"),
        ("depart { let x = 1; let mut i = 0; while i < 5 { i += 1; if i == 2 { let y = move x; continue; } say(x); } }", "T0080"),
        ("depart { let x = 1; let mut i = 0; for j in 0..3 { if j == 1 { let y = move x; break; } } say(x); }", "T0080"),
        ("depart { let x = 1; for j in 0..3 { let y = move x; break; } }", ""),
        ("depart { let x = 1; let mut i = 0; while i < 3 { i += 1; while i < 2 { let y = move x; break; } say(x); } }", "T0080"),
        ("depart { let x = 1; let mut i = 0; while i < 3 { i += 1; loop { let y = move x; break; } } }", "T0080"),
        ("depart { let mut x = 1; let a = &mut x; let b = &mut x; say(a); }", "T0081"),
        ("depart { let mut v = Vec.from([1]); let r = &mut v; r.push(2); say(r.len()); }", ""),
        ("depart { let mut v = Vec.from([1]); v.push(v.len()); }", "T0021"),
        ("depart { let mut v = Vec.from([1]); v[0] = v.pop(); }", ""),
        ("depart { let mut v = Vec.from([1]); { let r = &v; say(r.len()); } v.push(3); }", ""),
        ("depart { let mut p = 1; let q = move p; p = 2; let r = move p; }", ""),
        ("depart { let v = Vec.from([1, 2]); let s = v.slice(0, 1); say(s.len()); say(s[0]); }", ""),
        ("depart { let v = Vec.from([1, 2]); for x in v.slice(0, 2) { say(x); } }", ""),
        ("depart { let v = Vec.from([1, 2]); for x in v { say(x + 1); } say(v.len()); }", ""),
        ("depart { let v = Vec.from([1, 2]); let mut s = v.slice(0, 1); s[0] = 5; }", "T0030"),
        ("depart { let v = Vec.from([1, 2]); let mut s = v.slice(0, 1); s.push(5); }", "T0039"),
        ("depart { let v = Vec.from([1, 2]); let s = v.slice(0, 1); let t = s.slice(0, 1); }", "T0039"),
        ("depart { let v = Vec.from([1, 2]); let s = v.slice(0); }", "T0023"),
        ("depart { let v = Vec.from([1, 2]); let s = v.slice(true, 1); }", "T0021"),
        ("depart { let v = Vec.from([1, 2]); for x in v { let y: bool = x; } }", "T0021"),
        ("depart { for x in 5 { say(x); } }", "T0066"),
        (r#"depart { for c in String.from("ab") { say(c); } }"#, "T0066"),
        (r#"depart { let s = String.from("abc"); let t = s.slice(0, 2); say(t); say(t.len()); }"#, ""),
        (r#"depart { let s = String.from("abc"); let t: String = s.slice(1, 3); say(t == String.from("bc")); }"#, ""),
        (r#"depart { let s = String.from("abc"); let t = s.slice(0, true); }"#, "T0021"),
        ("depart { let v: Vec<String> = Vec.new(); say(v.len()); }", ""),
        (r#"depart { let mut v: Vec<String> = Vec.new(); v.push(5); }"#, "T0021"),
        ("struct P { x: i64 } depart { let v = Vec.from([P { x: 1 }]); for p in v { say(p.x); } }", ""),
        ("struct P { x: i64 } depart { let v = Vec.from([P { x: 1 }]); for p in v { say(p); } }", "T0021"),
        ("fn f(s: Slice<i64>) -> i64 { s[0] } depart { let v = Vec.from([4]); say(f(v.slice(0, 1))); }", ""),
        ("fn f(s: Slice<i64>) -> i64 { s[0] } depart { let v = Vec.from([true]); say(f(v.slice(0, 1))); }", "T0021"),
        ("enum E { A, B } depart { let e = E.A; say(e == E.A); say(e != E.B); }", ""),
        ("enum T { N, S(i64) } depart { say(T.S(3) == T.N); }", ""),
        ("struct P { x: i64, y: bool } depart { let p = P { x: 1, y: true }; say(p == P { x: 1, y: true }); }", ""),
        ("enum E { A, B } depart { say(E.A < E.B); }", "T0028"),
        ("enum S { M(String) } depart { say(S.M(String.from(\"x\")) == S.M(String.from(\"x\"))); }", "T0028"),
        ("struct S { s: String } depart { let a = S { s: String.from(\"x\") }; say(a == S { s: String.from(\"x\") }); }", "T0028"),
        ("enum E { A } depart { say(E.A == 3); }", "T0028"),
        // Native imports and unsafe blocks (T0083/T0085/T0025 as in trainc).
        (r#"unsafe extern "C" fn abs(x: i32) -> i32; depart { let a = unsafe("libc") { abs(-5) }; say(a); }"#, ""),
        (r#"unsafe extern "C" fn abs(x: i32) -> i32; depart { let a = abs(-5); }"#, "T0083"),
        (r#"unsafe extern "C" fn abs(x: i32) -> i32; fn h() -> i32 { abs(1) } depart { say(unsafe("x") { h() }); }"#, "T0083"),
        (r#"unsafe extern "C" fn abs(x: i32) -> i32; unsafe fn g() -> i32 { abs(-3) } depart { say(unsafe("l") { g() }); }"#, "T0083"),
        ("unsafe fn g() -> i64 { 4 } depart { say(g()); }", "T0083"),
        (r#"unsafe fn g() -> i64 { 4 } depart { say(unsafe("g") { g() }); }"#, ""),
        (r#"unsafe extern "C" fn abs(x: i32) -> i32; depart { unsafe("a") { if true { say(abs(-4)); } }; }"#, ""),
        (r#"unsafe extern "C" fn main() -> i32; depart { }"#, "T0085"),
        (r#"unsafe extern "C" fn train_x() -> i32; depart { }"#, "T0085"),
        (r#"unsafe extern "C" fn f(s: String) -> i32; depart { }"#, "T0085"),
        (r#"unsafe extern "C" fn abs(x: i32) -> i32; unsafe extern "C" fn abs(x: i64) -> i32; depart { }"#, "T0085"),
        (r#"unsafe extern "C" fn abs(x: i32) -> i32; unsafe extern "C" fn abs(x: i32) -> i32; depart { }"#, "T0025"),
        (r#"fn abs(x: i32) -> i32 { x } unsafe extern "C" fn abs(x: i32) -> i32; depart { }"#, "T0025"),
        // Prelude `Option<T>` / `Result<T, E>` (train-types `prelude`).
        ("fn half(n: i64) -> Option<i64> { if n % 2 == 0 { Option.Some(n / 2) } else { Option.None } } depart { match half(8) { Option.Some(v) => say(v), Option.None => say(0) } }", ""),
        ("fn div(a: i64, b: i64) -> Result<i64, bool> { if b == 0 { Result.Err(false) } else { Result.Ok(a / b) } } depart { match div(9, 3) { Result.Ok(v) => say(v), Result.Err(e) => say(e) } }", ""),
        ("enum Option { A, B } depart { let x = Option.A; say(1); }", ""),
        ("depart { let x: Option<i64> = Option.None; say(x == Option.None); }", ""),
        ("depart { let x = Option.None; }", "T0070"),
        ("depart { let x: Option<i64> = Option.Some(true); }", "T0021"),
        ("depart { let x: Option<i64> = Option.None; say(Option.None == x); }", "T0070"),
        ("struct V { v: Vec<i64> } depart { let a = V { v: Vec.from([1]) }; say(a == V { v: Vec.from([1]) }); }", "T0028"),
        ("depart { let x = 300 as u8; }", "T0027"),
        ("depart { let x: u8 = 3; say(x as char); say(65 as u32 as char); say(true as i32); say('a' as u32); }", ""),
        ("depart { let x: u16 = 3; say(x as char); }", "T0069"),
        (r#"depart { let s = String.new(); let x = s as i64; }"#, "T0069"),
        ("depart { let a: u8 = 1; let b: u16 = 2; say(a + b); }", "T0028"),
        ("depart { let a: u8 = 1; say(-a); }", "T0028"),
        ("fn f(x: u32) -> u64 { x as u64 } depart { say(f(7)); }", ""),
        // Parity fixes: mutation through field paths, integer index types, pattern and recursion diagnostics.
        (r#"struct B { s: String } impl B { fn add(&mut self) { self.s.push_str("!"); } } depart { let mut b = B { s: String.new() }; b.add(); say(b.s); }"#, ""),
        (r#"struct B { s: String } impl B { fn add(&self) { self.s.push_str("!"); } } depart { }"#, "T0022"),
        (r#"struct B { s: String } depart { let b = B { s: String.new() }; b.s.push_str("a"); }"#, "T0022"),
        (r#"struct B { v: Vec<i64> } depart { let mut b = B { v: Vec.new() }; b.v.push(1); say(b.v.pop()); }"#, ""),
        ("depart { let v = Vec.from([1, 2]); let i: i64 = 1; let j: u8 = 0; say(v[i]); say(v[j]); }", ""),
        ("depart { let v = Vec.from([1, 2]); say(v[true]); }", "T0021"),
        ("depart { let mut v = Vec.from([1, 2]); let i: i32 = 1; v[i] = 5; }", ""),
        ("depart { let x = 1; let n = match x { true => 1, _ => 2 }; }", "T0061"),
        ("depart { let b = true; let n = match b { 1 => 1, _ => 2 }; }", "T0061"),
        ("depart { let x = 1; let n = match x { 'a' => 1, _ => 2 }; }", "T0061"),
        ("depart { let c = 'a'; let n = match c { 1 => 1, _ => 2 }; }", "T0061"),
        ("enum E { A } depart { let x = 1; let n = match x { E.A => 1, _ => 2 }; }", "T0061"),
        ("struct Wagon { next: Wagon } depart { }", "T0037"),
        ("struct A { b: B } struct B { a: A } depart { }", "T0037"),
        ("enum L { Nil, Cons(i64, L) } depart { }", "T0037"),
        ("struct A { e: E } enum E { X(A), Y } depart { }", "T0037"),
        ("struct W<T> { v: T, n: W<T> } depart { }", "T0037"),
        ("struct Tree { kids: Vec<Tree> } depart { }", ""),
        ("depart { unsafe { say(1); } }", "T0013"),
        (r#"fn apply(f: fn(i64) -> i64, x: i64) -> i64 { f(x) } depart { say(apply(|x| x + 1, 2)); }"#, ""),
        (r#"depart { let f = |x: i64| x + 1; say(f(2)); }"#, ""),
        (r#"depart { let n = 3; let f: fn(i64) -> i64 = |x| x + n; say(f(1)); }"#, ""),
        (r#"fn adder(n: i64) -> fn(i64) -> i64 { |x| x + n } depart { let a = adder(2); say(a(3)); }"#, ""),
        (r#"fn d(x: i64) -> i64 { x * 2 } fn app(f: fn(i64) -> i64) -> i64 { f(4) } depart { say(app(d)); }"#, ""),
        (r#"fn d(x: i64) -> i64 { x } depart { let f = d; say(f(4)); }"#, ""),
        (r#"fn compose(f: fn(i64) -> i64, g: fn(i64) -> i64) -> fn(i64) -> i64 { |x| g(f(x)) } depart { let h = compose(|a| a + 1, |b| b * 2); say(h(3)); }"#, ""),
        (r#"depart { let f: fn(i64) -> i64 = |x| { let y = x * 2; y + 1 }; say(f(3)); }"#, ""),
        (r#"depart { let f: fn(i64) -> i64 = |x| { return x; }; say(f(3)); }"#, ""),
        (r#"depart { let f: fn(i64) = |x| { say(x); }; f(1); }"#, ""),
        (r#"depart { let mut f: fn(i64) -> i64 = |x| x; f = |y| y + 7; say(f(1)); }"#, ""),
        (r#"depart { let mut n = 5; let f: fn(i64) -> i64 = |x| x + n; n = 9; say(f(1)); say(n); }"#, ""),
        (r#"depart { let v = 1; let f: fn(i64) -> i64 = |x| { let y = v; y + x }; say(f(1)); say(v); }"#, ""),
        (r#"depart { let v = Vec.from([1]); let f: fn() -> i64 = || { let w = move v; 1 }; say(f()); say(v.len()); }"#, ""),
        (r#"depart { let f: fn(i64) -> i64 = |x| { loop { break; } x }; say(f(3)); }"#, ""),
        (r#"struct P { x: i64 } fn app(f: fn(P) -> i64, p: P) -> i64 { f(p) } depart { say(app(|q| q.x, P { x: 4 })); }"#, ""),
        (r#"struct S { n: i64 } impl S { fn run(&self, f: fn(i64) -> i64) -> i64 { f(self.n) } } depart { let s = S { n: 3 }; say(s.run(|x| x * 2)); }"#, ""),
        (r#"depart { say(|x| x); }"#, "T0088"),
        (r#"depart { let v = 5; let r = &v; let f: fn(i64) -> i64 = |x| x + r; say(f(1)); }"#, "T0088"),
        (r#"depart { let mut c = 0; let f: fn(i64) -> i64 = |x| { c = x; x }; say(f(1)); }"#, "T0088"),
        (r#"depart { let v = Vec.from([1]); let f: fn(i64) -> i64 = |x| { v.push(1); x }; say(f(1)); }"#, "T0088"),
        (r#"depart { let mut c = 0; let f: fn(i64) -> i64 = |x| { c += x; x }; say(f(1)); }"#, "T0088"),
        (r#"depart { let f: fn(i64) -> i64 = |a, b| a; }"#, "T0023"),
        (r#"depart { let n = 1; let f: fn() -> i64 = || n; say(f(1)); }"#, "T0023"),
        (r#"depart { let f: fn(i64) -> bool = |x| x; }"#, "T0021"),
        (r#"depart { let f: fn(i64) = |x| { say(x); }; f(true); }"#, "T0021"),
        (r#"fn d(x: i64) -> i64 { x } depart { let f = d; say(f); }"#, "T0021"),
        (r#"depart { let f: fn(i64) -> i64 = |x| x; say(f == f); }"#, "T0028"),
        (r#"depart { let f: fn(i64) -> i64 = |x| { break; x }; say(f(3)); }"#, "T0029"),
        (r#"depart { let g = |x: i64| x + 1; say(g(true)); }"#, "T0021"),
        (r#"depart { let g = |x: i64| x + 1; let h = g; }"#, "T0084"),
        (r#"fn app(f: fn(i64) -> i64) -> i64 { f(1) } depart { let g = |x: i64| x + 1; say(app(g)); }"#, "T0084"),
        (r#"depart { let g = |x: i64| x + 1; { let g = 3; } say(g(1)); }"#, "T0084"),
        (r#"depart { let g = |x: i64| x + 1; say(g()); }"#, "T0084"),
        (r#"depart { let g = |x: i64, x: i64| x; }"#, "T0084"),
        (r#"depart { let g: fn(i64) -> i64 = |x: i64, x: i64| x; }"#, "T0084"),
        (r#"depart { let g = |x: i64| { x }; say(g(1)); }"#, "T0084"),
        (r#"depart { let g = |x: i64| { return x; }; say(g(1)); }"#, "T0084"),
        (r#"depart { let f = 9; let f = || 1; let x = move f; }"#, "T0084"),
        (r#"depart { let g: fn(i64) -> i64 = |x| x; let g = |y: i64| y; say(g(1)); }"#, ""),
        (r#"depart { let n = 1; let g = |x: i64| x + n; let n = 5; say(g(1)); }"#, ""),
        // The local-expansion form is lowered by the parser as trainc lowers
        // it: parameter types come from each call, an unused body is not checked.
        (r#"depart { let f = |x| x + 1; say(f(2)); }"#, ""),
        (r#"depart { let k = 2; let same = |a, b| a == b; say(same(k, 2)); say(same('a', 'b')); let unused = |z| z.nope + missing(z); }"#, ""),
        (r#"depart { let f = |x| x + 1; say(f(true)); }"#, "T0028"),
        (r#"depart { let f = |x| x + nope; }"#, "T0020"),
        (r#"depart { let f = |x| x + 1; for f in 0..2 { } }"#, "T0084"),
    ] {
        std::fs::write(&fixture, source).unwrap();
        let reference = Command::new(env!("CARGO_BIN_EXE_trainc")).arg(&fixture).arg("--check").output().unwrap();
        let (status, text) = run(source.as_bytes());
        let errors = String::from_utf8_lossy(&reference.stderr);
        assert_eq!(reference.status.success(), diagnostic.is_empty(), "{source}: {errors}");
        assert_eq!(status, Some(i32::from(!reference.status.success())), "{source}: {text}");
        assert!(text.contains(diagnostic) && errors.contains(diagnostic), "{source}: {text} / {errors}");
    }
    assert!(Command::new(env!("CARGO_BIN_EXE_trainc"))
        .arg(root.join("src/compile.train"))
        .arg("--link")
        .arg(&objects[0])
        .arg("-o")
        .arg(&exe)
        .status()
        .unwrap()
        .success());
    let tool = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .cargo_metadata(false)
        .out_dir(&dir)
        .get_compiler();
    let program = dir.join(locomotive::exe_name("generated"));
    let native = dir.join(locomotive::exe_name("reference"));
    let mut failures: Vec<String> = Vec::new();
    for source in [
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
    ] {
        let (status, code) = run(source.as_bytes());
        if status != Some(0) {
            failures.push(format!("{source}: self-hosted compile failed: {code}"));
            continue;
        }
        std::fs::write(dir.join("program.c"), &code).unwrap();
        let mut cc = tool.to_command();
        cc.current_dir(&dir).arg("program.c");
        if tool.is_like_msvc() {
            cc.arg("/I").arg(root.join("runtime")).arg("/Fegenerated.exe");
        } else {
            cc.arg("-I").arg(root.join("runtime")).arg("-o").arg(&program);
        }
        if !cc.status().unwrap().success() {
            failures.push(format!("{source}: generated C did not compile:\n{code}"));
            continue;
        }
        std::fs::write(&fixture, source).unwrap();
        assert!(Command::new(env!("CARGO_BIN_EXE_trainc"))
            .arg(&fixture)
            .arg("-o")
            .arg(&native)
            .status()
            .unwrap()
            .success());
        let expected = Command::new(&native).output().unwrap();
        let actual = Command::new(&program).output().unwrap();
        if actual.status.code() != expected.status.code() || actual.stdout != expected.stdout {
            failures.push(format!(
                "{source}: expected {:?} {:?}, got {:?} {:?}",
                expected.status.code(),
                String::from_utf8_lossy(&expected.stdout),
                actual.status.code(),
                String::from_utf8_lossy(&actual.stdout)
            ));
        }
    }
    assert!(failures.is_empty(), "{}", failures.join("\n"));
    for source in [
        "depart { let v = Vec.from([1, 2]); let s = v.slice(1, 3); say(s.len()); }",
        "depart { let v = Vec.from([1, 2]); let s = v.slice(2, 1); say(s.len()); }",
        "depart { let v = Vec.from([1, 2]); let s = v.slice(0, 2); say(s[2]); }",
        r#"depart { let s = String.from("café"); say(s.slice(0, 4)); }"#,
        r#"depart { let s = String.from("abc"); say(s.slice(2, 5)); }"#,
        "depart { let f: fn(i64) -> i64 = |x| x * 9223372036854775807; say(f(2)); }",
    ] {
        let (status, code) = run(source.as_bytes());
        assert_eq!(status, Some(0), "{code}");
        std::fs::write(dir.join("program.c"), &code).unwrap();
        let mut cc = tool.to_command();
        cc.current_dir(&dir).arg("program.c");
        if tool.is_like_msvc() {
            cc.arg("/I").arg(root.join("runtime")).arg("/Fegenerated.exe");
        } else {
            cc.arg("-I").arg(root.join("runtime")).arg("-o").arg(&program);
        }
        assert!(cc.status().unwrap().success(), "{code}");
        std::fs::write(&fixture, source).unwrap();
        assert!(Command::new(env!("CARGO_BIN_EXE_trainc"))
            .arg(&fixture)
            .arg("-o")
            .arg(&native)
            .status()
            .unwrap()
            .success());
        let expected = Command::new(&native).output().unwrap();
        let actual = Command::new(&program).output().unwrap();
        assert_eq!(expected.status.code(), Some(101), "{source}");
        assert_eq!(actual.status.code(), expected.status.code(), "{source}");
        assert_eq!(actual.stdout, expected.stdout, "{source}");
    }
    // Panic messages match trainc's, including the `assert` position.
    for (source, message) in [
        ("depart { let v = Vec.from([1, 2]); let i: i64 = -1; say(v[i]); }", "index out of bounds"),
        ("depart { let v = Vec.from([1, 2]); let i: i64 = 2; say(v[i]); }", "index out of bounds"),
        ("depart { let mut v: Vec<i64> = Vec.new(); say(v.pop()); }", "pop from empty vector"),
        ("depart {\n    say(1);\n    assert(1 + 1 == 3);\n}", "assertion failed at"),
        ("depart {\n  let x = 2;\n    if x > 1 { assert(x < 0); }\n}", "assertion failed at"),
        ("depart { say(\"é\"); assert(false); }", "assertion failed at"),
    ] {
        let (status, code) = run(source.as_bytes());
        assert_eq!(status, Some(0), "{code}");
        std::fs::write(dir.join("program.c"), &code).unwrap();
        let mut cc = tool.to_command();
        cc.current_dir(&dir).arg("program.c");
        if tool.is_like_msvc() {
            cc.arg("/I").arg(root.join("runtime")).arg("/Fegenerated.exe");
        } else {
            cc.arg("-I").arg(root.join("runtime")).arg("-o").arg(&program);
        }
        assert!(cc.status().unwrap().success(), "{code}");
        std::fs::write(&fixture, source).unwrap();
        assert!(Command::new(env!("CARGO_BIN_EXE_trainc"))
            .arg(&fixture)
            .arg("-o")
            .arg(&native)
            .status()
            .unwrap()
            .success());
        let expected = Command::new(&native).output().unwrap();
        let actual = Command::new(&program).output().unwrap();
        assert_eq!(expected.status.code(), Some(101), "{source}");
        assert_eq!(actual.status.code(), Some(101), "{source}");
        // The stdin driver has no file name, so only the path differs.
        let path = fixture.to_string_lossy().replace('\\', "/");
        let want = String::from_utf8_lossy(&expected.stderr).replace(&path, "");
        let got = String::from_utf8_lossy(&actual.stderr).to_string();
        assert!(want.contains(message) && got.contains(message), "{source}: {want} / {got}");
        let tail = |text: &str| text.lines().find(|l| l.contains("panic")).unwrap_or("").to_string();
        let strip = |t: String| {
            t.split("panic: ").nth(1).unwrap_or("").trim_end().split(": the length").next().unwrap().to_string()
        };
        assert_eq!(strip(tail(&got)), strip(tail(&want)), "{source}");
    }
    // Function values inside collections and struct fields belong to the
    // LLVM backend; the frozen C backend rejects them, it does not guess.
    for source in [
        "fn d(x: i64) -> i64 { x } depart { let v = Vec.from([d]); }",
        "depart { let v: Vec<fn(i64) -> i64> = Vec.new(); }",
        "struct S { f: fn(i64) -> i64 } depart { say(1); }",
    ] {
        let (status, error) = run(source.as_bytes());
        assert_eq!(status, Some(1), "{source}");
        assert!(error.contains("T0099") && !error.contains("#include"), "{source}: {error}");
    }
    let (status, error) = run(b"struct S { a: i64 } enum E { P(S) } depart { let e = E.P(S { a: 1 }); }");
    // Struct payloads are boxed and supported (D-063).
    assert_eq!(status, Some(0), "{error}");
    assert!(error.contains("#include"));
    std::fs::remove_dir_all(dir).unwrap();
}

/// The self-hosted module loader, driven by a named source path, against
/// trainc's own resolver on multi-file projects.
#[test]
fn load_named_paths_and_carriages() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../selfhost");
    let dir = std::env::temp_dir().join(format!("train-loader-{}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    let objects = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .static_crt(true)
        .cargo_metadata(false)
        .out_dir(&dir)
        .file(root.join("runtime/input.c"))
        .file(root.join("runtime/files.c"))
        .compile_intermediates();
    let exe = dir.join(locomotive::exe_name("load"));
    let mut build = Command::new(env!("CARGO_BIN_EXE_trainc"));
    build.arg(root.join("src/load.train"));
    for object in &objects {
        build.arg("--link").arg(object);
    }
    assert!(build.arg("-o").arg(&exe).status().unwrap().success());
    let load = |path: &Path| {
        let mut child = Command::new(&exe).stdin(Stdio::piped()).stdout(Stdio::piped()).spawn().unwrap();
        child.stdin.take().unwrap().write_all(path.to_str().unwrap().replace('\\', "/").as_bytes()).unwrap();
        let result = child.wait_with_output().unwrap();
        (result.status.code(), String::from_utf8(result.stdout).unwrap().replace("\r\n", "\n"))
    };
    const MAIN: &str = "depart { say(1); }";
    // (name, files as (relative path, text), expected diagnostic code or "", modules loaded)
    type Case<'a> = (&'a str, &'a [(&'a str, &'a str)], &'a str, usize);
    let cases: &[Case] = &[
        ("plain", &[("main.train", MAIN)], "", 1),
        (
            "sibling",
            &[
                ("main.train", "board util; depart { say(util.one()); }"),
                ("util.carriage", "carriage util;\npub fn one() -> i64 { 1 }"),
            ],
            "",
            2,
        ),
        (
            "nested",
            &[
                ("main.train", "board engine.boiler; depart { say(boiler.heat()); }"),
                ("engine/boiler.carriage", "carriage engine.boiler;\npub fn heat() -> i64 { 3 }"),
            ],
            "",
            2,
        ),
        (
            "root fallback",
            &[
                ("main.train", "board engine.boiler; depart { say(boiler.heat()); }"),
                (
                    "engine/boiler.carriage",
                    "carriage engine.boiler;\nboard shared;\npub fn heat() -> i64 { shared.k() }",
                ),
                ("shared.carriage", "carriage shared;\npub fn k() -> i64 { 3 }"),
            ],
            "",
            3,
        ),
        (
            "cycle",
            &[
                ("main.train", "board a; depart { say(a.f()); }"),
                ("a.carriage", "carriage a;\nboard b;\npub fn f() -> i64 { 1 }"),
                ("b.carriage", "carriage b;\nboard a;\npub fn g() -> i64 { 2 }"),
            ],
            "",
            3,
        ),
        ("missing", &[("main.train", "board nope; depart { say(1); }")], "T0032", 0),
        (
            "wrong name",
            &[
                ("main.train", "board util; depart { say(1); }"),
                ("util.carriage", "carriage other;\npub fn one() -> i64 { 1 }"),
            ],
            "T0034",
            0,
        ),
        (
            "no declaration",
            &[("main.train", "board util; depart { say(1); }"), ("util.carriage", "pub fn one() -> i64 { 1 }")],
            "T0034",
            0,
        ),
        (
            "not first",
            &[
                ("main.train", "board util; depart { say(1); }"),
                ("util.carriage", "fn two() -> i64 { 2 }\ncarriage util;\npub fn one() -> i64 { 1 }"),
            ],
            "T0034",
            0,
        ),
        (
            "duplicate declaration",
            &[
                ("main.train", "board util; depart { say(1); }"),
                ("util.carriage", "carriage util;\ncarriage util;\npub fn one() -> i64 { 1 }"),
            ],
            "T0034",
            0,
        ),
        ("entry declares carriage", &[("main.train", "carriage main;\ndepart { say(1); }")], "T0034", 0),
        (
            "depart in carriage",
            &[
                ("main.train", "board util; depart { say(1); }"),
                ("util.carriage", "carriage util;\ndepart { say(2); }"),
            ],
            "T0036",
            0,
        ),
        (
            "same last segment",
            &[
                ("main.train", "board a.x; board b.x; depart { say(1); }"),
                ("a/x.carriage", "carriage a.x;\npub fn f() -> i64 { 1 }"),
                ("b/x.carriage", "carriage b.x;\npub fn f() -> i64 { 1 }"),
            ],
            "T0025",
            0,
        ),
        (
            "boarded twice",
            &[
                ("main.train", "board util; board util; depart { say(1); }"),
                ("util.carriage", "carriage util;\npub fn f() -> i64 { 1 }"),
            ],
            "T0025",
            0,
        ),
        ("boards entry", &[("main.train", "board main; depart { say(1); }")], "T0032", 0),
        ("no depart", &[("main.train", "fn f() -> i64 { 1 }")], "T0012", 0),
        (
            "syntax error in carriage",
            &[("main.train", "board util; depart { say(1); }"), ("util.carriage", "carriage util;\nfn (")],
            "T00",
            0,
        ),
    ];
    for (index, (name, files, code, modules)) in cases.iter().enumerate() {
        let project = dir.join(format!("case{index}"));
        for (relative, text) in *files {
            let path = project.join(relative);
            std::fs::create_dir_all(path.parent().unwrap()).unwrap();
            std::fs::write(path, text).unwrap();
        }
        let entry = project.join("main.train");
        let reference = Command::new(env!("CARGO_BIN_EXE_trainc")).arg(&entry).arg("--check").output().unwrap();
        let errors = String::from_utf8_lossy(&reference.stderr);
        let (status, text) = load(&entry);
        assert_eq!(reference.status.success(), code.is_empty(), "{name}: {errors}");
        assert_eq!(status, Some(i32::from(!code.is_empty())), "{name}: {text}");
        assert!(text.contains(code) && errors.contains(code), "{name}: {text} / {errors}");
        if code.is_empty() {
            assert_eq!(text.lines().filter(|l| l.starts_with("module ")).count(), *modules, "{name}: {text}");
        }
    }
    // A missing entry file is reported, not a crash.
    let (status, text) = load(&dir.join("absent.train"));
    assert_eq!(status, Some(1));
    assert!(text.contains("T0032"), "{text}");
    std::fs::remove_dir_all(dir).unwrap();
}

/// Cross-carriage name resolution in the self-hosted checker and C backend,
/// against trainc on multi-file projects: accepted programs, visibility and
/// boarding errors, and run-pass output.
#[test]
fn multi_carriage_resolution() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../selfhost");
    let dir = std::env::temp_dir().join(format!("train-modules-{}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    let objects = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .static_crt(true)
        .cargo_metadata(false)
        .out_dir(&dir)
        .file(root.join("runtime/input.c"))
        .file(root.join("runtime/files.c"))
        .compile_intermediates();
    let build = |driver: &str, name: &str| {
        let exe = dir.join(locomotive::exe_name(name));
        let mut command = Command::new(env!("CARGO_BIN_EXE_trainc"));
        command.arg(root.join("src").join(driver));
        for object in &objects {
            command.arg("--link").arg(object);
        }
        assert!(command.arg("-o").arg(&exe).status().unwrap().success(), "{driver}");
        exe
    };
    let checker = build("check_paths.train", "check_paths");
    let compiler = build("compile_paths.train", "compile_paths");
    let drive = |exe: &Path, entry: &Path| {
        // The Railway directory is the repository's `railway/`, named by TRAIN_RAILWAY.
        let mut child = Command::new(exe)
            .env("TRAIN_RAILWAY", root.join("../railway"))
            .stdin(Stdio::piped())
            .stdout(Stdio::piped())
            .spawn()
            .unwrap();
        child.stdin.take().unwrap().write_all(entry.to_str().unwrap().replace('\\', "/").as_bytes()).unwrap();
        let result = child.wait_with_output().unwrap();
        (result.status.code(), String::from_utf8(result.stdout).unwrap().replace("\r\n", "\n"))
    };
    // Like `drive`, with an explicit request: the entry path, then optionally
    // a newline and a Railway directory. TRAIN_RAILWAY is set only if given.
    let drive_with = |exe: &Path, request: String, env: Option<&Path>| {
        let mut command = Command::new(exe);
        command.env_remove("TRAIN_RAILWAY").stdin(Stdio::piped()).stdout(Stdio::piped());
        if let Some(dir) = env {
            command.env("TRAIN_RAILWAY", dir);
        }
        let mut child = command.spawn().unwrap();
        child.stdin.take().unwrap().write_all(request.as_bytes()).unwrap();
        let result = child.wait_with_output().unwrap();
        (result.status.code(), String::from_utf8(result.stdout).unwrap().replace("\r\n", "\n"))
    };
    let tool = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .cargo_metadata(false)
        .out_dir(&dir)
        .get_compiler();
    type Case<'a> = (&'a str, &'a [(&'a str, &'a str)], &'a str);
    let util = ("util.carriage", "carriage util;\npub fn add(a: i64, b: i64) -> i64 { a + b }\nfn hidden() -> i64 { 7 }\npub fn twice(n: i64) -> i64 { add(n, n) }\npub struct Pt { pub x: i64, pub y: i64 }\npub struct Sealed { pub a: i64, b: i64 }\npub enum Shape { Dot, Sq(i64) }\nstruct Secret { v: i64 }\nenum Hidden { H }\npub fn make(v: i64) -> Pt { Pt { x: v, y: v + 1 } }\npub fn area(s: Shape) -> i64 { match s { Shape.Dot => 0, Shape.Sq(n) => n * n } }");
    let cases: &[Case] = &[
        ("function", &[("main.train", "board util; depart { say(util.add(2, 3)); say(util.twice(4)); }"), util], ""),
        ("struct type and literal", &[("main.train", "board util; fn show(p: util.Pt) -> i64 { p.x + p.y } depart { let p = util.make(4); say(show(p)); let q = util.Pt { x: 1, y: 2 }; say(show(q)); }"), util], ""),
        ("enum", &[("main.train", "board util; depart { let s = util.Shape.Sq(3); say(util.area(s)); let d = util.Shape.Dot; say(util.area(d)); let n = match s { util.Shape.Sq(k) => k, util.Shape.Dot => 0 }; say(n); }"), util], ""),
        ("private function", &[("main.train", "board util; depart { say(util.hidden()); }"), util], "T0033"),
        ("private struct", &[("main.train", "board util; depart { let s = util.Secret { v: 1 }; }"), util], "T0033"),
        ("private struct type", &[("main.train", "board util; fn f(s: util.Secret) -> i64 { 1 } depart { say(1); }"), util], "T0033"),
        ("private enum", &[("main.train", "board util; depart { let h = util.Hidden.H; }"), util], "T0033"),
        ("private field in literal", &[("main.train", "board util; depart { let s = util.Sealed { a: 1, b: 2 }; }"), util], "T0033"),
        ("type of unboarded module", &[("main.train", "fn f(p: util.Pt) -> i64 { 1 } depart { say(1); }"), util], "T0032"),
        ("literal of unboarded module", &[("main.train", "depart { let p = util.Pt { x: 1, y: 2 }; }"), util], "T0032"),
        (
            "transitive boards are not visible",
            &[
                ("main.train", "board mid; depart { say(low.one()); }"),
                ("mid.carriage", "carriage mid;\nboard low;\npub fn two() -> i64 { low.one() + 1 }"),
                ("low.carriage", "carriage low;\npub fn one() -> i64 { 1 }"),
            ],
            "T0020",
        ),
        (
            "chain and same names",
            &[
                ("main.train", "board mid; board low; fn one() -> i64 { 100 } depart { say(mid.two()); say(low.one()); say(one()); }"),
                ("mid.carriage", "carriage mid;\nboard low;\nfn one() -> i64 { 50 }\npub fn two() -> i64 { low.one() + one() }"),
                ("low.carriage", "carriage low;\npub fn one() -> i64 { 1 }"),
            ],
            "",
        ),
        (
            "nested module",
            &[
                ("main.train", "board engine.boiler; depart { say(boiler.heat(2)); }"),
                ("engine/boiler.carriage", "carriage engine.boiler;\nstruct Q { n: i64 }\nenum E { A(i64), B }\nfn pick(e: E) -> i64 { match e { E.A(n) => n, E.B => 0 } }\npub fn heat(n: i64) -> i64 { let q = Q { n: n }; pick(E.A(q.n * 10)) }"),
            ],
            "",
        ),
        ("private field read", &[("main.train", "board util; depart { let s = util.make(1); say(s.x); say(util.sealed().b); }"), ("util.carriage", "carriage util;\npub struct Pt { pub x: i64 }\npub struct Sealed { pub a: i64, b: i64 }\npub fn make(v: i64) -> Pt { Pt { x: v } }\npub fn sealed() -> Sealed { Sealed { a: 1, b: 2 } }")], "T0033"),
        ("private field write", &[("main.train", "board util; depart { let mut s = util.sealed(); s.b = 3; }"), ("util.carriage", "carriage util;\npub struct Sealed { pub a: i64, b: i64 }\npub fn sealed() -> Sealed { Sealed { a: 1, b: 2 } }")], "T0033"),
        ("private field inside its carriage", &[("main.train", "board util; depart { say(util.total()); let s = util.sealed(); say(s.a); }"), ("util.carriage", "carriage util;\npub struct Sealed { pub a: i64, b: i64 }\npub fn sealed() -> Sealed { Sealed { a: 1, b: 2 } }\npub fn total() -> i64 { let s = sealed(); s.a + s.b }")], ""),
        ("unknown railway module", &[("main.train", "board railway.nothing; depart { say(1); }")], "T0032"),
        (
            "wrong argument type across carriages",
            &[("main.train", "board util; depart { say(util.add(1, true)); }"), util],
            "T0021",
        ),
    ];
    for (index, (name, files, code)) in cases.iter().enumerate() {
        let project = dir.join(format!("case{index}"));
        for (relative, text) in *files {
            let path = project.join(relative);
            std::fs::create_dir_all(path.parent().unwrap()).unwrap();
            std::fs::write(path, text).unwrap();
        }
        let entry = project.join("main.train");
        let reference = Command::new(env!("CARGO_BIN_EXE_trainc")).arg(&entry).arg("--check").output().unwrap();
        let errors = String::from_utf8_lossy(&reference.stderr);
        let (status, text) = drive(&checker, &entry);
        assert_eq!(reference.status.success(), code.is_empty(), "{name}: {errors}");
        assert_eq!(status, Some(i32::from(!code.is_empty())), "{name}: {text}");
        assert!(text.contains(code) && errors.contains(code), "{name}: {text} / {errors}");
        if !code.is_empty() {
            let (status, text) = drive(&compiler, &entry);
            assert_eq!(status, Some(1), "{name}: {text}");
            assert!(!text.contains("#include"), "{name}: {text}");
            continue;
        }
        let (status, c_code) = drive(&compiler, &entry);
        assert_eq!(status, Some(0), "{name}: {c_code}");
        let program = dir.join(locomotive::exe_name(&format!("generated{index}")));
        let native = dir.join(locomotive::exe_name(&format!("reference{index}")));
        std::fs::write(project.join("program.c"), &c_code).unwrap();
        let mut cc = tool.to_command();
        cc.current_dir(&project).arg("program.c");
        if tool.is_like_msvc() {
            cc.arg("/I").arg(root.join("runtime")).arg(format!("/Fe{}", program.display()));
        } else {
            cc.arg("-I").arg(root.join("runtime")).arg("-o").arg(&program);
        }
        assert!(cc.status().unwrap().success(), "{name}: {c_code}");
        assert!(Command::new(env!("CARGO_BIN_EXE_trainc"))
            .arg(&entry)
            .arg("-o")
            .arg(&native)
            .status()
            .unwrap()
            .success());
        let expected = Command::new(&native).output().unwrap();
        let actual = Command::new(&program).output().unwrap();
        assert_eq!(actual.status.code(), expected.status.code(), "{name}");
        assert_eq!(actual.stdout, expected.stdout, "{name}");
    }
    // Railway modules load from the external `railway/` directory. `railway.math` has `f64`
    // helpers: the checker accepts them, the C backend rejects them with T0099, never a crash or generated C. `railway.vec` returns
    // `Option<u64>`, which the integer-width backend now compiles.
    let project = dir.join("railway_rejects");
    std::fs::create_dir_all(&project).unwrap();
    let entry = project.join("main.train");
    std::fs::write(&entry, "board railway.vec; depart { say(vec.sum(Vec.from([1, 2]))); }").unwrap();
    assert!(Command::new(env!("CARGO_BIN_EXE_trainc")).arg(&entry).arg("--check").status().unwrap().success());
    assert_eq!(drive(&checker, &entry).0, Some(0));
    let (status, text) = drive(&compiler, &entry);
    assert_eq!(status, Some(0), "{text}");
    assert!(text.contains("#include") && !text.contains("T0099"), "{text}");
    std::fs::write(&entry, "board railway.math; depart { say(math.gcd(12, 18)); }").unwrap();
    // The checker supports floats now (D-068), so it accepts `railway.math`; the
    // C backend does not, and rejects it cleanly.
    let (status, text) = drive(&checker, &entry);
    assert_eq!(status, Some(0), "{text}");
    assert!(!text.contains("T0099"), "{text}");
    let (status, text) = drive(&compiler, &entry);
    assert_eq!(status, Some(1), "{text}");
    assert!(text.contains("T0099") && !text.contains("#include"), "{text}");
    // Railway is not embedded: the already-built self-hosted compiler picks up
    // a modified copy of the library, named on the second input line or by
    // TRAIN_RAILWAY, and reports T0089 when no directory is given.
    let custom = dir.join("custom_railway");
    std::fs::create_dir_all(custom.join("deep")).unwrap();
    std::fs::write(custom.join("extra.carriage"), "carriage railway.extra;\npub fn nine() -> i64 { 9 }\n").unwrap();
    std::fs::write(custom.join("deep/well.carriage"), "carriage railway.deep.well;\npub fn depth() -> i64 { 40 }\n")
        .unwrap();
    std::fs::write(
        &entry,
        "board railway.extra; board railway.deep.well; depart { say(extra.nine() + well.depth()); }",
    )
    .unwrap();
    let slash = |p: &Path| p.to_str().unwrap().replace('\\', "/");
    let (status, c_code) = drive_with(&compiler, format!("{}\n{}\n", slash(&entry), slash(&custom)), None);
    assert_eq!(status, Some(0), "{c_code}");
    std::fs::write(dir.join("program.c"), &c_code).unwrap();
    let program = dir.join(locomotive::exe_name("generated"));
    let mut cc = tool.to_command();
    cc.current_dir(&dir).arg("program.c");
    if tool.is_like_msvc() {
        cc.arg("/I").arg(root.join("runtime")).arg("/Fegenerated.exe");
    } else {
        cc.arg("-I").arg(root.join("runtime")).arg("-o").arg(&program);
    }
    assert!(cc.status().unwrap().success(), "{c_code}");
    let ran = Command::new(&program).output().unwrap();
    assert_eq!(String::from_utf8_lossy(&ran.stdout).trim(), "49");
    // The same through the environment variable.
    assert_eq!(drive_with(&checker, slash(&entry), Some(&custom)).0, Some(0));
    // The stock library has no `railway.extra`.
    let (status, text) = drive_with(&checker, slash(&entry), Some(&root.join("../railway")));
    assert_eq!(status, Some(1), "{text}");
    assert!(text.contains("T0032"), "{text}");
    // No directory at all.
    for exe in [&checker, &compiler] {
        let (status, text) = drive_with(exe, slash(&entry), None);
        assert_eq!(status, Some(1), "{text}");
        assert!(text.contains("T0089") && !text.contains("#include"), "{text}");
    }
    // A program that boards no Railway module needs no directory.
    std::fs::write(&entry, "depart { say(1); }").unwrap();
    assert_eq!(drive_with(&compiler, slash(&entry), None).0, Some(0));
    std::fs::remove_dir_all(dir).unwrap();
}
