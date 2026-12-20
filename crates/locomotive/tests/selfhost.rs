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
        assert_eq!(actual.status.code(), expected.status.code(), "{source}");
        assert_eq!(actual.stdout, expected.stdout, "{source}");
    }
    let (status, error) = run(b"depart { let n: u8 = 1; say(n); }");
    assert_eq!(status, Some(1));
    assert!(error.contains("T0099") && !error.contains("#include"));
    std::fs::remove_dir_all(dir).unwrap();
}
