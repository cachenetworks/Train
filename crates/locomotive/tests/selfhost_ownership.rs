//! Value semantics and freeing in the self-hosted C emitter. Every program is
//! compiled by the self-hosted compiler and by trainc; their output must match.
//! The self-hosted C is built with `TRAIN_STATS`, which makes the runtime print
//! live object counts at exit, so a leak or a double free fails the test.
use std::io::Write;
use std::path::Path;
use std::process::{Command, Stdio};

const COPY_PROGRAMS: &[&str] = &[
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
    r#"depart { let v = Vec.from([String.from("p"), String.from("q")]); let mut t = v[0    // Struct and enum payloads in enums (boxed), nested Vecs, struct- and
    // enum-valued `if`/`match`, and assignment through element paths.
    include_str!("ownership/enum_payloads.train"),
    include_str!("ownership/nested_vec.train"),
    include_str!("ownership/aggregate_branches.train"),
    include_str!("ownership/element_paths.train"),
]; t.push('!'); say(v[0]); say(t); }"#,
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
];

const LEAK_FREE_PROGRAMS: &[&str] = &[
    r#"depart { let mut i = 0; let mut n = 0; while i < 20000 { let mut s = String.from("abcdefgh"); s.push_str(s); let x: String = "x{i}"; let v = Vec.from([x, s]); n += 1; i += 1; } say(n); }"#,
    r#"struct P { n: String, v: Vec<i64> } depart { let mut i = 0; let mut t = 0; while i < 5000 { let mut p = P { n: String.from("k"), v: Vec.new() }; { let mut t = p.v; t.push(i); p.v = t; } let q = p; let mut w: Vec<P> = Vec.new(); w.push(q); w.push(P { n: String.new(), v: Vec.from([1]) }); t += 1; i += 1; } say(t); }"#,
];

fn exe_for(root: &Path, dir: &Path) -> std::path::PathBuf {
    let objects = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .static_crt(true)
        .cargo_metadata(false)
        .out_dir(dir)
        .file(root.join("runtime/input.c"))
        .compile_intermediates();
    let exe = dir.join(locomotive::exe_name("compile"));
    assert!(Command::new(env!("CARGO_BIN_EXE_trainc"))
        .arg(root.join("src/compile.train"))
        .arg("--link")
        .arg(&objects[0])
        .arg("-o")
        .arg(&exe)
        .status()
        .unwrap()
        .success());
    exe
}

#[test]
fn owned_values_copy_and_free() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../selfhost");
    let dir = std::env::temp_dir().join(format!("train-own-{}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    let compile = exe_for(&root, &dir);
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
    let fixture = dir.join("compare.train");
    let mut failures: Vec<String> = Vec::new();
    macro_rules! ck {
        ($c:expr, $($m:tt)*) => {
            if !$c {
                failures.push(format!($($m)*));
                continue;
            }
        };
    }
    for source in COPY_PROGRAMS.iter().chain(LEAK_FREE_PROGRAMS) {
        let mut child = Command::new(&compile).stdin(Stdio::piped()).stdout(Stdio::piped()).spawn().unwrap();
        child.stdin.take().unwrap().write_all(source.as_bytes()).unwrap();
        let out = child.wait_with_output().unwrap();
        ck!(out.status.code() == Some(0), "{source}: {}", String::from_utf8_lossy(&out.stdout));
        let code = String::from_utf8(out.stdout).unwrap().replace("\r\n", "\n");
        std::fs::write(dir.join("program.c"), &code).unwrap();
        let mut cc = tool.to_command();
        cc.current_dir(&dir).arg("program.c");
        if tool.is_like_msvc() {
            cc.arg("/DTRAIN_STATS").arg("/I").arg(root.join("runtime")).arg("/Fegenerated.exe");
        } else {
            cc.arg("-DTRAIN_STATS").arg("-I").arg(root.join("runtime")).arg("-o").arg(&program);
        }
        ck!(cc.status().unwrap().success(), "C compile failed: {source}\n{code}");
        std::fs::write(&fixture, source).unwrap();
        ck!(
            Command::new(env!("CARGO_BIN_EXE_trainc")).arg(&fixture).arg("-o").arg(&native).status().unwrap().success(),
            "trainc rejects: {source}"
        );
        let expected = Command::new(&native).output().unwrap();
        let actual = Command::new(&program).output().unwrap();
        ck!(
            actual.status.code() == expected.status.code(),
            "status {:?} vs {:?}: {source}\n{}",
            actual.status.code(),
            expected.status.code(),
            String::from_utf8_lossy(&actual.stderr)
        );
        ck!(
            actual.stdout == expected.stdout,
            "output differs: {source}\n{}\n{}",
            String::from_utf8_lossy(&actual.stdout),
            String::from_utf8_lossy(&expected.stdout)
        );
        let stats = String::from_utf8_lossy(&actual.stderr);
        ck!(stats.contains("live strings=0 vecs=0 boxes=0"), "leak: {source}: {stats}");
        if LEAK_FREE_PROGRAMS.contains(source) {
            // Freed handles are reused, so the table's high-water mark stays tiny
            // however many iterations allocate.
            let high = stats.split("high strings=").nth(1).unwrap();
            let strings: u32 = high.split_whitespace().next().unwrap().parse().unwrap();
            ck!(strings < 64, "unbounded: {source}: {stats}");
        }
    }
    std::fs::remove_dir_all(dir).unwrap();
    assert!(failures.is_empty(), "{} failures:\n{}", failures.len(), failures.join("\n---\n"));
}
