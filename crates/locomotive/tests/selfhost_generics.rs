//! Differential tests of the self-hosted checker and C backend against
//! `trainc` for generic functions, structs and enums (no trait bounds).

use std::io::Write;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

struct Tools {
    dir: PathBuf,
    root: PathBuf,
    validate: PathBuf,
    compile: PathBuf,
    cc: cc::Tool,
}

fn build_tools(tag: &str) -> Tools {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../selfhost");
    let dir = std::env::temp_dir().join(format!("train-generics-{tag}-{}", std::process::id()));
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
    let build = |source: &str, name: &str| {
        let exe = dir.join(locomotive::exe_name(name));
        assert!(Command::new(env!("CARGO_BIN_EXE_trainc"))
            .arg(root.join(source))
            .arg("--link")
            .arg(&objects[0])
            .arg("-o")
            .arg(&exe)
            .status()
            .unwrap()
            .success());
        exe
    };
    let validate = build("src/validate.train", "validate");
    let compile = build("src/compile.train", "compile");
    let cc = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .cargo_metadata(false)
        .out_dir(&dir)
        .get_compiler();
    Tools { dir, root, validate, compile, cc }
}

fn run(exe: &Path, bytes: &[u8]) -> (Option<i32>, String) {
    let mut child = Command::new(exe).stdin(Stdio::piped()).stdout(Stdio::piped()).spawn().unwrap();
    child.stdin.take().unwrap().write_all(bytes).unwrap();
    let result = child.wait_with_output().unwrap();
    (result.status.code(), String::from_utf8(result.stdout).unwrap().replace("\r\n", "\n"))
}

/// Programs the checker must accept or reject exactly as `trainc --check`
/// does. The second field is the expected diagnostic code ("" for none).
const CHECK: &[(&str, &str)] = &[
    ("fn id<T>(x: T) -> T { x } depart { say(id(5)); say(id(true)); }", ""),
    ("fn pick<T>(first: bool, a: T, b: T) -> T { if first { a } else { b } } depart { say(pick(true, 1, 2)); }", ""),
    ("fn pick<T>(first: bool, a: T, b: T) -> T { if first { a } else { b } } depart { say(pick(true, 1, true)); }", "T0021"),
    ("fn pick<T>(first: bool, a: T, b: T) -> T { if first { a } else { b } } depart { let x: u8 = pick(true, 200, 7); say(x); }", ""),
    ("fn pick<T>(first: bool, a: T, b: T) -> T { if first { a } else { b } } depart { let x: u8 = pick(true, 300, 7); say(x); }", "T0027"),
    ("fn zero<T>() -> T { zero() } depart { let x: i32 = zero(); }", ""),
    ("fn make<T>() -> i32 { 1 } depart { say(make()); }", "T0070"),
    ("fn make<T>() -> T { make() } depart { let x = make(); }", "T0070"),
    ("fn twice<T>(x: T) -> T { x } depart { say(twice(1, 2)); }", "T0023"),
    ("fn bad<T>(x: T) -> T { x + x } depart { say(bad(1)); }", "T0028"),
    ("fn same<A, A>(x: A) -> A { x } depart { say(same(1)); }", "T0025"),
    ("fn wrong<T>(x: T) -> bool { x } depart { say(wrong(1)); }", "T0021"),
    ("fn first<A, B>(a: A, b: B) -> A { a } depart { say(first(1, true)); say(first(false, 'c')); }", ""),
    ("fn swap<A, B>(a: A, b: B) -> B { b } fn go<X>(x: X) -> X { swap(1, x) } depart { say(go(true)); }", ""),
    ("fn show<T>(x: T) { say(x); } depart { show(1); }", "T0021"),
    ("fn show<T: Show>(x: T) -> T { x } depart { say(show(1)); }", "T0099"),
    ("struct Boxed<T: Show> { v: T } depart { }", "T0099"),
    ("fn bad<T>(x: U) -> T { x } depart { }", "T0024"),
    ("struct Pair<A, B> { first: A, second: B } depart { let p = Pair { first: 1, second: true }; say(p.first); say(p.second); }", ""),
    ("struct Pair<A, B> { first: A, second: B } depart { let p = Pair { first: 1, second: true }; say(p.second + 1); }", "T0028"),
    ("struct Pair<A, B> { first: A, second: B } depart { let p: Pair<u8, bool> = Pair { first: 7, second: true }; say(p.first); }", ""),
    ("struct Pair<A, B> { first: A, second: B } depart { let p: Pair<u8, bool> = Pair { first: 300, second: true }; }", "T0027"),
    ("struct Pair<A, B> { first: A, second: B } depart { let p: Pair<i32> = Pair { first: 1, second: 2 }; }", "T0072"),
    ("struct Pair<A, B> { first: A, second: B } depart { let p: Pair = Pair { first: 1, second: 2 }; }", "T0072"),
    ("struct Plain { x: i32 } depart { let p: Plain<i32> = Plain { x: 1 }; }", "T0072"),
    ("struct Pair<A, B> { first: A, second: B } depart { let p = Pair { first: 1 }; }", "T0038"),
    ("struct Pair<A, B> { first: A, second: B } depart { let p: Pair<i32, bool> = Pair { first: 1, second: 2 }; }", "T0021"),
    ("struct Holder<T> { v: Vec<T> } depart { let h: Holder<i64> = Holder { v: Vec.new() }; say(h.v.len()); }", ""),
    ("struct Holder<T> { v: Vec<T> } depart { let h = Holder { v: Vec.new() }; }", "T0099"),
    ("struct Pair<A, B> { first: A, second: B } fn swap<A, B>(p: Pair<A, B>) -> Pair<B, A> { Pair { first: p.second, second: p.first } } depart { let q = swap(Pair { first: 1, second: true }); say(q.first); say(q.second); }", ""),
    ("struct Pair<A, B> { first: A, second: B } fn swap<A, B>(p: Pair<A, B>) -> Pair<B, A> { Pair { first: p.first, second: p.second } } depart { }", "T0021"),
    ("struct Wrap<T> { inner: Pair<T, T> } struct Pair<A, B> { first: A, second: B } depart { let w = Wrap { inner: Pair { first: 1, second: 2 } }; say(w.inner.second); }", ""),
    ("struct Holder { p: Pair<i32, bool> } struct Pair<A, B> { first: A, second: B } depart { let h = Holder { p: Pair { first: 1, second: true } }; say(h.p.first); }", ""),
    ("enum Opt<T> { Nothing, Just(T) } depart { let a: Opt<i32> = Opt.Just(4); let b: Opt<bool> = Opt.Nothing; }", ""),
    ("enum Opt<T> { Nothing, Just(T) } depart { let a = Opt.Nothing; }", "T0070"),
    ("enum Opt<T> { Nothing, Just(T) } depart { let a = Opt.Just(4); let n = match a { Opt.Just(v) => v, Opt.Nothing => 0 }; say(n); }", ""),
    ("enum Opt<T> { Nothing, Just(T) } depart { let a = Opt.Just(4); let n = match a { Opt.Just(v) => v }; say(n); }", "T0060"),
    ("enum Opt<T> { Nothing, Just(T) } depart { let a: Opt<i32> = Opt.Just(true); }", "T0021"),
    ("enum Opt<T> { Nothing, Just(T) } depart { let a: Opt<i32, i32> = Opt.Nothing; }", "T0072"),
    ("enum Opt<T> { Nothing, Just(T) } fn unwrap_or<T>(o: Opt<T>, d: T) -> T { match o { Opt.Just(v) => v, Opt.Nothing => d } } depart { say(unwrap_or(Opt.Just(3), 9)); say(unwrap_or(Opt.Nothing, true)); }", "T0070"),
    ("enum Opt<T> { Nothing, Just(T) } fn unwrap_or<T>(o: Opt<T>, d: T) -> T { match o { Opt.Just(v) => v, Opt.Nothing => d } } depart { let n: Opt<bool> = Opt.Nothing; say(unwrap_or(n, true)); say(unwrap_or(Opt.Just(3), 9)); }", ""),
    ("enum Opt<T> { Nothing, Just(T) } fn find(x: i64) -> Opt<i64> { if x > 0 { return Opt.Just(x); } Opt.Nothing } depart { let r = find(1); }", ""),
    ("enum Opt<T> { Nothing, Just(T) } fn unwrap_or<T>(o: Opt<T>, d: T) -> T { match o { Opt.Just(v) => v, Opt.Nothing => d } } depart { say(unwrap_or(Opt.Just(3), true)); }", "T0021"),
    ("fn grow<T>(x: T) -> i32 { grow(Wrap { v: x }) } struct Wrap<T> { v: T } depart { say(grow(1)); }", "T0071"),
    ("fn show<T>(x: T) { } depart { show(1); show(true); show('c'); }", ""),
    ("fn nest<T>(x: T) -> Vec<T> { Vec.from([x]) } depart { let v = nest(3); say(v.len()); }", ""),
    ("fn count<T>(v: Vec<T>) -> u64 { v.len() } depart { let v = Vec.from([1, 2]); say(count(v)); }", ""),
    ("fn count<T>(v: Vec<T>) -> u64 { v.len() } depart { say(count(5)); }", "T0021"),
];

#[test]
fn generics_check_matches_trainc() {
    let tools = build_tools("check");
    let fixture = tools.dir.join("compare.train");
    let mut failures = Vec::new();
    for (source, diagnostic) in CHECK {
        std::fs::write(&fixture, source).unwrap();
        let reference = Command::new(env!("CARGO_BIN_EXE_trainc")).arg(&fixture).arg("--check").output().unwrap();
        let errors = String::from_utf8_lossy(&reference.stderr).to_string();
        let (status, text) = run(&tools.validate, source.as_bytes());
        let ref_ok = reference.status.success();
        // T0099 is the self-hosted "not supported yet" code; trainc accepts it.
        let expect_ok = diagnostic.is_empty();
        let unsupported = *diagnostic == "T0099";
        let mut bad = Vec::new();
        if !unsupported && ref_ok != expect_ok {
            bad.push(format!("trainc success={ref_ok}, expected {expect_ok}: {errors}"));
        }
        if unsupported {
            if status != Some(1) || !text.contains("T0099") {
                bad.push(format!("expected T0099, got {status:?}: {text}"));
            }
        } else {
            if status != Some(i32::from(!expect_ok)) {
                bad.push(format!("self-hosted status {status:?}: {text}"));
            }
            if !diagnostic.is_empty() && !(text.contains(diagnostic) && errors.contains(diagnostic)) {
                bad.push(format!("missing {diagnostic}: self-hosted [{text}] trainc [{errors}]"));
            }
        }
        if !bad.is_empty() {
            failures.push(format!("{source}\n    {}", bad.join("\n    ")));
        }
    }
    let _ = std::fs::remove_dir_all(&tools.dir);
    assert!(failures.is_empty(), "{} failures:\n{}", failures.len(), failures.join("\n"));
}

/// Programs compiled by the self-hosted C backend and by `trainc`; the two
/// executables must print the same output and exit with the same status.
const RUN: &[&str] = &[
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

#[test]
fn generics_codegen_matches_trainc() {
    let tools = build_tools("codegen");
    let fixture = tools.dir.join("compare.train");
    let program = tools.dir.join(locomotive::exe_name("generated"));
    let native = tools.dir.join(locomotive::exe_name("reference"));
    let mut failures = Vec::new();
    for source in RUN {
        let (status, code) = run(&tools.compile, source.as_bytes());
        if status != Some(0) {
            failures.push(format!("{source}\n    self-hosted compile failed: {status:?} {code}"));
            continue;
        }
        std::fs::write(tools.dir.join("program.c"), &code).unwrap();
        let mut cc = tools.cc.to_command();
        cc.current_dir(&tools.dir).arg("program.c");
        if tools.cc.is_like_msvc() {
            cc.arg("/I").arg(tools.root.join("runtime")).arg("/Fegenerated.exe");
        } else {
            cc.arg("-I").arg(tools.root.join("runtime")).arg("-o").arg(&program);
        }
        let built = cc.output().unwrap();
        if !built.status.success() {
            failures.push(format!(
                "{source}\n    C compile failed:\n{}\n{}",
                String::from_utf8_lossy(&built.stdout),
                code
            ));
            continue;
        }
        std::fs::write(&fixture, source).unwrap();
        let reference =
            Command::new(env!("CARGO_BIN_EXE_trainc")).arg(&fixture).arg("-o").arg(&native).status().unwrap();
        assert!(reference.success(), "trainc rejected {source}");
        let expected = Command::new(&native).output().unwrap();
        let actual = Command::new(&program).output().unwrap();
        if actual.status.code() != expected.status.code() || actual.stdout != expected.stdout {
            failures.push(format!(
                "{source}\n    expected {:?} {:?}\n    actual   {:?} {:?}",
                expected.status.code(),
                String::from_utf8_lossy(&expected.stdout),
                actual.status.code(),
                String::from_utf8_lossy(&actual.stdout)
            ));
        }
    }
    // Unsupported by the backend: reported as T0099 without partial C.
    {
        let source = "enum Opt<T> { Nothing, Just(T) } struct P { x: i64 } depart { let o = Opt.Just(P { x: 1 }); }";
        let (status, error) = run(&tools.compile, source.as_bytes());
        if status != Some(1) || !error.contains("T0099") || error.contains("#include") {
            failures.push(format!("{source}\n    expected T0099, got {status:?}: {error}"));
        }
    }
    let _ = std::fs::remove_dir_all(&tools.dir);
    assert!(failures.is_empty(), "{} failures:\n{}", failures.len(), failures.join("\n"));
}
