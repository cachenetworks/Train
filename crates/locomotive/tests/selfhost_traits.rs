//! Differential tests of the self-hosted checker and C backend against
//! `trainc` for traits, impls and trait-bounded generics (trait declarations, impls, bounds).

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
    let dir = std::env::temp_dir().join(format!("train-traits-{tag}-{}", std::process::id()));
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
    ("trait Describe { fn code(&self) -> u32; fn weight(&self, loaded: bool) -> u64; }
trait Refuel { fn refuel(&mut self, amount: u64); }
struct Loco { id: u32, fuel: u64 }
struct Wagon { id: u32, cargo: u64 }
impl Describe for Loco { fn code(&self) -> u32 { 1000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 90 + self.fuel } else { 90 } } }
impl Refuel for Loco { fn refuel(&mut self, amount: u64) { self.fuel += amount; } }
impl Describe for Wagon { fn code(&self) -> u32 { 2000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 20 + self.cargo } else { 20 } } }
fn report<T: Describe>(item: T) -> u64 { say(item.code()); item.weight(true) } depart { let l = Loco { id: 1, fuel: 2 }; say(report(l)); }", ""),
    ("trait Describe { fn code(&self) -> u32; fn weight(&self, loaded: bool) -> u64; }
trait Refuel { fn refuel(&mut self, amount: u64); }
struct Loco { id: u32, fuel: u64 }
struct Wagon { id: u32, cargo: u64 }
impl Describe for Loco { fn code(&self) -> u32 { 1000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 90 + self.fuel } else { 90 } } }
impl Refuel for Loco { fn refuel(&mut self, amount: u64) { self.fuel += amount; } }
impl Describe for Wagon { fn code(&self) -> u32 { 2000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 20 + self.cargo } else { 20 } } }
fn service<T: Describe + Refuel>(mut item: T) -> u64 { item.refuel(5); item.weight(true) } depart { say(service(Loco { id: 1, fuel: 2 })); }", ""),
    ("trait Describe { fn code(&self) -> u32; fn weight(&self, loaded: bool) -> u64; }
trait Refuel { fn refuel(&mut self, amount: u64); }
struct Loco { id: u32, fuel: u64 }
struct Wagon { id: u32, cargo: u64 }
impl Describe for Loco { fn code(&self) -> u32 { 1000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 90 + self.fuel } else { 90 } } }
impl Refuel for Loco { fn refuel(&mut self, amount: u64) { self.fuel += amount; } }
impl Describe for Wagon { fn code(&self) -> u32 { 2000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 20 + self.cargo } else { 20 } } }
fn service<T: Describe + Refuel>(mut item: T) -> u64 { item.refuel(5); item.weight(true) } depart { say(service(Wagon { id: 1, cargo: 2 })); }", "T0074"),
    ("trait Describe { fn code(&self) -> u32; fn weight(&self, loaded: bool) -> u64; }
trait Refuel { fn refuel(&mut self, amount: u64); }
struct Loco { id: u32, fuel: u64 }
struct Wagon { id: u32, cargo: u64 }
impl Describe for Loco { fn code(&self) -> u32 { 1000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 90 + self.fuel } else { 90 } } }
impl Refuel for Loco { fn refuel(&mut self, amount: u64) { self.fuel += amount; } }
impl Describe for Wagon { fn code(&self) -> u32 { 2000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 20 + self.cargo } else { 20 } } }
fn service<T: Describe>(mut item: T) -> u64 { item.refuel(5); item.weight(true) } depart { }", "T0039"),
    ("trait Describe { fn code(&self) -> u32; fn weight(&self, loaded: bool) -> u64; }
trait Refuel { fn refuel(&mut self, amount: u64); }
struct Loco { id: u32, fuel: u64 }
struct Wagon { id: u32, cargo: u64 }
impl Describe for Loco { fn code(&self) -> u32 { 1000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 90 + self.fuel } else { 90 } } }
impl Refuel for Loco { fn refuel(&mut self, amount: u64) { self.fuel += amount; } }
impl Describe for Wagon { fn code(&self) -> u32 { 2000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 20 + self.cargo } else { 20 } } }
fn lone<T>(item: T) -> u32 { item.code() } depart { }", "T0039"),
    ("trait Describe { fn code(&self) -> u32; fn weight(&self, loaded: bool) -> u64; }
trait Refuel { fn refuel(&mut self, amount: u64); }
struct Loco { id: u32, fuel: u64 }
struct Wagon { id: u32, cargo: u64 }
impl Describe for Loco { fn code(&self) -> u32 { 1000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 90 + self.fuel } else { 90 } } }
impl Refuel for Loco { fn refuel(&mut self, amount: u64) { self.fuel += amount; } }
impl Describe for Wagon { fn code(&self) -> u32 { 2000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 20 + self.cargo } else { 20 } } }
fn need<T: Missing>(item: T) { } depart { }", "T0024"),
    ("trait Describe { fn code(&self) -> u32; fn weight(&self, loaded: bool) -> u64; }
trait Refuel { fn refuel(&mut self, amount: u64); }
struct Loco { id: u32, fuel: u64 }
struct Wagon { id: u32, cargo: u64 }
impl Describe for Loco { fn code(&self) -> u32 { 1000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 90 + self.fuel } else { 90 } } }
impl Refuel for Loco { fn refuel(&mut self, amount: u64) { self.fuel += amount; } }
impl Describe for Wagon { fn code(&self) -> u32 { 2000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 20 + self.cargo } else { 20 } } }
impl Describe for Wagon { fn code(&self) -> u32 { 1 } fn weight(&self, loaded: bool) -> u64 { 1 } } depart { }", "T0025"),
    ("trait Describe { fn code(&self) -> u32; fn weight(&self, loaded: bool) -> u64; }
trait Refuel { fn refuel(&mut self, amount: u64); }
struct Loco { id: u32, fuel: u64 }
struct Wagon { id: u32, cargo: u64 }
impl Describe for Loco { fn code(&self) -> u32 { 1000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 90 + self.fuel } else { 90 } } }
impl Refuel for Loco { fn refuel(&mut self, amount: u64) { self.fuel += amount; } }
impl Describe for Wagon { fn code(&self) -> u32 { 2000 + self.id } fn weight(&self, loaded: bool) -> u64 { if loaded { 20 + self.cargo } else { 20 } } }
impl Nope for Wagon { } depart { }", "T0024"),
    ("trait Show { fn show(&self) -> u32; fn size(&self) -> u8; } struct A { x: u32 } impl Show for A { fn show(&self) -> u64 { 1 } fn extra(&self) {} } depart { }", "T0073"),
    ("trait Show { fn show(&self) -> u32; fn size(&self) -> u8; } struct A { x: u32 } impl Show for A { fn show(&self) -> u32 { 1 } } depart { }", "T0073"),
    ("trait Show { fn show(&self) -> u32; } struct A { x: u32 } impl Show for A { fn show(&self) -> u32 { 1 } fn extra(&self) {} } depart { }", "T0073"),
    ("trait Show { fn show(&self) -> u32; } struct A { x: u32 } impl Show for A { fn show(&mut self) -> u32 { 1 } } depart { }", "T0073"),
    ("trait Show { fn show(&self) -> u32; } trait Show { fn other(&self); } depart { }", "T0025"),
    ("trait Show { fn show(&self) -> u32; fn show(&self) -> u32; } depart { }", "T0025"),
    ("trait Show { fn show() -> u32; } depart { }", "T0013"),
    ("trait Show { fn show<T>(&self, t: T); } depart { }", "T0013"),
    ("trait Show { fn show(&self) -> u32 { self.size() + true } fn size(&self) -> u32; } depart { }", "T0028"),
    ("trait Show { fn show(&self) -> Missing; } depart { }", "T0024"),
    ("fn outside(x: Self) {} depart { }", "T0024"),
    ("impl u32 { fn double(&self) -> u32 { 2 } } depart { }", "T0062"),
    ("trait Show { fn size(&self) -> u32; } struct S { a: u32 } impl Show for S { fn size(&self) -> u64 { 1 } } depart { }", "T0073"),
    ("trait Merge { fn merge(self, other: Self) -> Self; } struct W { n: u32 } impl Merge for W { fn merge(self, other: Self) -> Self { Self { n: self.n + other.n } } } fn both<T: Merge>(x: T, y: T) -> T { x.merge(y) } depart { say(both(W { n: 1 }, W { n: 2 }).n); }", ""),
    ("trait Merge { fn merge(self, other: Self) -> Self; } struct W { n: u32 } struct V { n: u32 } impl Merge for W { fn merge(self, other: Self) -> Self { Self { n: self.n + other.n } } } fn both<T: Merge>(x: T, y: T) -> T { x.merge(y) } depart { both(W { n: 1 }, V { n: 2 }); }", "T0021"),
    ("trait D { fn code(&self) -> u32; fn label(&self) -> u32 { self.code() * 10 } } struct W { n: u32 } impl D for W { fn code(&self) -> u32 { self.n } } fn show<T: D>(x: T) -> u32 { x.label() } depart { let w = W { n: 4 }; say(w.label()); say(show(w)); }", ""),
    ("trait D { fn code(&self) -> u32; fn label(&self) -> u32 { self.code() * 10 } } struct W { n: u32 } impl D for W { fn code(&self) -> u32 { self.n } } depart { let w = W { n: 4 }; say(w.nothing()); }", "T0039"),
    ("trait D { fn code(&self) -> u32; } struct W { n: u32 } impl D for W { fn code(&self) -> u32 { self.n } } fn f<T: D>(x: T) -> u32 { x.code(1) } depart { }", "T0023"),
    ("trait D { fn code(&self) -> u32; } struct W { n: u32 } impl D for W { fn code(&self) -> u32 { self.n } } fn f<T: D>(x: T) -> bool { x.code() } depart { }", "T0021"),
    ("trait D { fn bump(&mut self); } struct W { n: u32 } impl D for W { fn bump(&mut self) { self.n += 1; } } fn f<T: D>(x: T) { x.bump(); } depart { }", "T0022"),
    ("trait D { fn code(&self) -> u32; } fn f<T: D>(x: T) -> u32 { x.code() } depart { say(f(5)); }", "T0074"),
    ("trait D { fn code(&self) -> u32; } impl D for u8 { fn code(&self) -> u32 { 1 } } depart { }", "T0099"),
    ("trait D { fn code(&self) -> u32; } enum E { A, B } impl D for E { fn code(&self) -> u32 { 1 } } depart { }", "T0099"),
    ("trait D { fn code(&self) -> u32; } struct P<T> { a: T } impl<T> D for P<T> { fn code(&self) -> u32 { 1 } } depart { }", "T0099"),
];

#[test]
fn traits_check_matches_trainc() {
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
];

/// Constructs the self-hosted front end rejects with T0099.
const UNSUPPORTED: &[&str] = &[
    "trait D { fn code(&self) -> u32; } impl D for u8 { fn code(&self) -> u32 { 1 } } depart { }",
    "trait D { fn code(&self) -> u32; } enum E { A, B } impl D for E { fn code(&self) -> u32 { 1 } } depart { }",
    "trait D { fn code(&self) -> u32; } struct P<T> { a: T } impl<T> D for P<T> { fn code(&self) -> u32 { 1 } } depart { }",
];

#[test]
fn traits_codegen_matches_trainc() {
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
    // Unsupported by the front end: reported as T0099 without partial C.
    for source in UNSUPPORTED {
        let (status, error) = run(&tools.compile, source.as_bytes());
        if status != Some(1) || !error.contains("T0099") || error.contains("#include") {
            failures.push(format!("{source}\n    expected T0099, got {status:?}: {error}"));
        }
    }
    let _ = std::fs::remove_dir_all(&tools.dir);
    assert!(failures.is_empty(), "{} failures:\n{}", failures.len(), failures.join("\n"));
}
