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
        ("depart { let x = 300 as u8; }", "T0027"),
        ("depart { let x: u8 = 3; say(x as char); say(65 as u32 as char); say(true as i32); say('a' as u32); }", ""),
        ("depart { let x: u16 = 3; say(x as char); }", "T0069"),
        (r#"depart { let s = String.new(); let x = s as i64; }"#, "T0069"),
        ("depart { let a: u8 = 1; let b: u16 = 2; say(a + b); }", "T0028"),
        ("depart { let a: u8 = 1; say(-a); }", "T0028"),
        ("fn f(x: u32) -> u64 { x as u64 } depart { say(f(7)); }", ""),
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
    let (status, error) = run(b"struct S { a: i64 } enum E { P(S) } depart { let e = E.P(S { a: 1 }); }");
    assert_eq!(status, Some(1));
    assert!(error.contains("T0099") && !error.contains("#include"));
    std::fs::remove_dir_all(dir).unwrap();
}
