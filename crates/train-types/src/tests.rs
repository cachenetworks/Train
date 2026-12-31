use super::*;
use train_diagnostics::FileId;

/// Where the core library's expression numbers start in these tests.
const CORE_FIRST_EXPR: u32 = 100_000;

/// The core library prelude, read from the repository's `core/` directory.
fn core_prelude() -> Module {
    let path = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../core/prelude.carriage");
    let text = std::fs::read_to_string(&path).unwrap();
    // The core library holds code: its expressions are numbered apart from
    // the test program's.
    let parsed = train_parser::parse_source_from(FileId(0), &text, CORE_FIRST_EXPR);
    assert!(parsed.diagnostics.is_empty(), "{:#?}", parsed.diagnostics);
    Module { name: "core.prelude".into(), file: FileId(0), items: parsed.program.items }
}

fn codes(src: &str) -> Vec<&'static str> {
    let p = train_parser::parse_source(FileId(0), src);
    assert!(p.diagnostics.is_empty(), "parse errors: {:#?}", p.diagnostics);
    let (_, diags) = check(&p.program, p.expr_count, &core_prelude());
    diags.iter().map(|d| d.code).collect()
}

fn ok(src: &str) {
    assert_eq!(codes(src), Vec::<&str>::new());
}

#[test]
fn acceptance_program() {
    ok("depart {\n say(\"Hello from Train!\");\n let a = 20;\n let b = 22;\n say(\"The answer is {a + b}\");\n}");
}

#[test]
fn functions_and_inference() {
    ok("fn add(a: i32, b: i32) -> i32 { a + b }\ndepart { let r = add(10, 20); let s: i32 = r * 2; say(s); }");
    ok("fn fact(n: u64) -> u64 { if n == 0 { 1 } else { n * fact(n - 1) } }\ndepart { say(fact(20)); }");
    ok("depart { let x: u8 = 255; let y: i8 = -128; let z = 1 + x; say(z); }");
}

#[test]
fn returns_and_divergence() {
    ok("fn f(n: i64) -> i64 { if n < 0 { return 0; } n }\ndepart { say(f(1)); }");
    ok("fn g() -> i64 { return 5; }\ndepart { say(g()); }");
    ok("fn h() -> i64 { loop { return 1; } }\ndepart { say(h()); }");
    assert_eq!(codes("fn k() -> i64 { let x = 1; }\ndepart {}"), vec!["T0021"]);
}

#[test]
fn mutability() {
    ok("depart { let mut s = 100; s += 50; say(\"{s}\"); }");
    assert_eq!(codes("depart { let s = 1; s = 2; }"), vec!["T0022"]);
    assert_eq!(codes("fn f(n: i64) { n += 1; }\ndepart {}"), vec!["T0022"]);
    ok("fn f(mut n: i64) { n += 1; }\ndepart {}");
}

#[test]
fn no_implicit_integer_conversion() {
    assert_eq!(codes("fn f(a: i32) {}\ndepart { let x: i64 = 1; f(x); }"), vec!["T0021"]);
    assert_eq!(codes("depart { let a: i32 = 1; let b: i64 = 2; let c = a + b; }"), vec!["T0028"]);
}

#[test]
fn literal_ranges() {
    assert_eq!(codes("depart { let x: u8 = 256; }"), vec!["T0027"]);
    assert_eq!(codes("depart { let x: i8 = -129; }"), vec!["T0027"]);
    assert_eq!(codes("depart { let x: u32 = -1; }"), vec!["T0028"]);
    assert_eq!(codes("depart { let x = 9223372036854775808; }"), vec!["T0027"]);
}

#[test]
fn names_and_calls() {
    assert_eq!(codes("depart { say(nope); }"), vec!["T0020"]);
    assert_eq!(codes("depart { nope(); }"), vec!["T0020"]);
    assert_eq!(codes("fn f(a: i64) {}\ndepart { f(); }"), vec!["T0023"]);
    assert_eq!(codes("fn say(a: i64) {}\ndepart {}"), vec!["T0025"]);
    assert_eq!(codes("fn f() {}\nfn f() {}\ndepart {}"), vec!["T0025"]);
    assert_eq!(codes("fn f(a: float) {}\ndepart {}"), vec!["T0024"]);
}

#[test]
fn scoping() {
    assert_eq!(codes("depart { { let inner = 1; } say(inner); }"), vec!["T0020"]);
    ok("depart { let x = 1; let x = x == 1; assert(x); }");
}

#[test]
fn control_flow_types() {
    assert_eq!(codes("depart { if 1 { } }"), vec!["T0021"]);
    assert_eq!(codes("depart { let x = if true { 1 } else { false }; }"), vec!["T0021"]);
    assert_eq!(codes("depart { break; }"), vec!["T0029"]);
    ok("depart { let mut i = 0; while i < 10 { i += 1; if i == 5 { break; } } }");
}

#[test]
fn interpolation_only_in_say() {
    assert_eq!(codes("depart { let a = 1; let s = \"{a}\"; }"), vec!["T0031"]);
    ok("depart { let s = \"plain\"; say(s); say(\"{s}!\"); }");
}

#[test]
fn uninferable_impl_parameter_of_an_associated_function() {
    // Used to index the method's own (empty) generics and panic.
    assert_eq!(
        codes("struct P<T> { a: T }\nimpl<T> P<T> { fn mk() -> i64 { 4 } }\ndepart { say(P.mk()); }"),
        vec!["T0070"]
    );
    assert_eq!(
        codes("struct P<T> { a: T }\nimpl<T> P<T> { fn mk<U>(u: U) -> U { u } }\ndepart { say(P.mk(1)); }"),
        vec!["T0070"]
    );
}

#[test]
fn entry_points() {
    assert_eq!(codes("depart {}\ndepart {}"), vec!["T0012"]);
    assert_eq!(codes("depart { 5 }"), vec!["T0021"]);
}

#[test]
fn structs_methods_and_enums() {
    ok("struct P { x: i64 }\nimpl P {\n fn new() -> P { P { x: 0 } }\n fn inc(&mut self) { self.x += 1; }\n fn get(&self) -> i64 { self.x }\n}\ndepart { let mut p = P.new(); p.inc(); say(p.get()); }");
    ok("enum E { A, B(i64) }\nfn f(e: E) -> i64 { match e { A => 0, E.B(n) => n } }\ndepart { say(f(E.B(2))); say(f(E.A)); }");
    ok("struct In { v: u8 }\nstruct Out { i: In }\ndepart { let mut o = Out { i: In { v: 1 } }; o.i.v = 2; say(o.i.v); }");
}

#[test]
fn struct_and_enum_errors() {
    assert_eq!(codes("struct P { x: i64 }\ndepart { let p = P { x: 1, x: 2 }; }"), vec!["T0038"]);
    assert_eq!(codes("struct P { x: i64 }\ndepart { let p = P {}; }"), vec!["T0038"]);
    assert_eq!(codes("enum E { A(i64) }\ndepart { let e = E.A; }"), vec!["T0023"]);
    assert_eq!(codes("enum E { A }\ndepart { let e = E.A(1); }"), vec!["T0023"]);
    assert_eq!(codes("enum E { A }\ndepart { let e = E.Z; }"), vec!["T0039"]);
    assert_eq!(codes("struct P { x: i64 }\ndepart { let p = P { x: 1 }; p.go(); }"), vec!["T0039"]);
    assert_eq!(
        codes("struct P { x: i64 }\nimpl P { fn m(&mut self) {} }\nfn mk() -> P { P { x: 1 } }\ndepart { mk().m(); }"),
        vec!["T0063"]
    );
    assert_eq!(codes("fn f(self) {}\ndepart {}"), vec!["T0064"]);
    assert_eq!(codes("struct A { b: B }\nstruct B { a: A }\ndepart {}"), vec!["T0037", "T0037"]);
    ok("struct P { x: i64 }
depart { let a = P { x: 1 }; let b = a == a; }");
    assert_eq!(
        codes(
            "struct P { x: i64 }
depart { let a = P { x: 1 }; let b = a < a; }"
        ),
        vec!["T0028"]
    );
}

#[test]
fn match_exhaustiveness() {
    ok("depart { let b = true; match b { true => say(1), false => say(0) } }");
    ok("enum E { A(bool, bool) }\nfn f(e: E) { match e { A(true, _) => {} A(false, true) => {} A(_, false) => {} } }\ndepart {}");
    assert_eq!(
        codes("enum E { A(bool, bool) }\nfn f(e: E) { match e { A(true, _) => {} A(_, false) => {} } }\ndepart {}"),
        vec!["T0060"]
    );
    assert_eq!(codes("depart { let n = 3; match n { 1 => say(1), 2 => say(2) } }"), vec!["T0060"]);
    assert_eq!(codes("depart { let b = true; match b { true => say(1) } }"), vec!["T0060"]);
    // Nested variant patterns take part in exhaustiveness checking.
    ok("enum E { A(E2) }
enum E2 { X }
fn f(e: E) { match e { A(X) => {} } }
depart {}");
    assert_eq!(
        codes(
            "enum E { A(E2) }
enum E2 { X, Y }
fn f(e: E) { match e { A(X) => {} } }
depart {}"
        ),
        vec!["T0060"]
    );
}

#[test]
fn match_types() {
    assert_eq!(codes("depart { let x = match 1 { 1 => true, _ => 5 }; }"), vec!["T0021"]);
    ok("fn f(n: i64) -> i64 { match n { 0 => return 1, _ => n } }\ndepart { say(f(0)); }");
    ok("enum S { Green }\nfn signal(signal: S) { match signal { Green => say(1) } }\ndepart {}");
}

#[test]
fn arrays_and_for_loops() {
    ok("fn f(a: [u8; 3]) -> u8 { a[0] + a[2] }\ndepart { say(f([1, 2, 3])); let z: [u8; 0] = []; say(z.len()); }");
    ok("depart { let mut a = [[0; 2]; 2]; a[1][0] = 3; for row in a { for x in row { say(x); } } }");
    ok("depart { let n: u16 = 9; for i in 0..=n { say(i); } for _ in 1..3 { break; } }");
    // The element type comes from the annotation, so `300` is checked as `u8`.
    assert_eq!(codes("depart { let a: [u8; 2] = [1, 300]; }"), vec!["T0027"]);
    assert_eq!(codes("depart { let a: [u8; 2] = [1, 2, 3]; }"), vec!["T0021"]);
    assert_eq!(codes("depart { let a = [1, 2]; say(a); }"), vec!["T0021"]);
    ok("depart { let a = [1, 2]; let b = a == a; }");
    assert_eq!(codes("depart { let a = [1, 2]; let b = a > a; }"), vec!["T0028"]);
    assert_eq!(codes("depart { let a = [1, 2]; let b = a[true]; }"), vec!["T0021"]);
    assert_eq!(codes("depart { for i in 0..10 { } i; }"), vec!["T0020"]);
    assert_eq!(codes("depart { for i in 0..3 { i = 1; } }"), vec!["T0022"]);
    assert_eq!(codes("struct S { a: [S; 1] }\ndepart {}"), vec!["T0037"]);
}

#[test]
fn casts_and_aggregate_equality() {
    ok("depart { let n: u32 = 128642; let c: char = n as char; say(c); }");
    assert_eq!(codes("depart { let n: i32 = 65; let c = n as char; }"), vec!["T0069"]);
    ok("depart { let a: u8 = 1; let b = a as i64 + 2; let c = true as u32; say(b); say(c); }");
    ok("struct P { x: i32 }\nenum E { A, B(P) }\ndepart { let t = E.B(P { x: 1 }) == E.A; let u = [P { x: 1 }] != [P { x: 2 }]; }");
    assert_eq!(codes("depart { let a = 1 as str; }"), vec!["T0069"]);
    assert_eq!(codes("struct S { s: str }\ndepart { let a = S { s: \"\" } == S { s: \"\" }; }"), vec!["T0028"]);
    assert_eq!(codes("struct P { x: i32 }\ndepart { let a = P { x: 1 } < P { x: 2 }; }"), vec!["T0028"]);
}

#[test]
fn generic_functions() {
    ok("fn id<T>(x: T) -> T { x }\ndepart { let a: u8 = id(3); let b = id(true); let c = id([1, 2]); say(a); say(b); say(c[1]); }");
    ok("fn wrap<T>(x: T) -> [T; 1] { [x] }\nfn twice<T>(x: T) -> [[T; 1]; 1] { wrap(wrap(x)) }\ndepart { say(twice(5)[0][0]); }");
    assert_eq!(codes("fn f<T>(a: T, b: T) -> bool { a == b }\ndepart {}"), vec!["T0028"]);
    assert_eq!(codes("fn f<T>(a: T, b: T) {}\ndepart { f(1, true); }"), vec!["T0021"]);
    assert_eq!(codes("fn f<T>() {}\ndepart { f(); }"), vec!["T0070"]);
    assert_eq!(codes("fn f<T, T>(a: T) {}\ndepart {}"), vec!["T0025"]);
    // The body is checked even if the function is never called.
    assert_eq!(codes("fn f<T>(a: T) -> T { a.x }\ndepart {}"), vec!["T0039"]);
}

#[test]
fn generic_structs_and_enums() {
    let opt = "enum Option<T> { None, Some(T) }\n";
    ok(&format!(
        "{opt}depart {{ let a = Option.Some(3); let b: Option<u8> = Option.None; let c = a == Option.Some(4); }}"
    ));
    ok(&format!("{opt}fn get<T>(o: Option<T>, d: T) -> T {{ match o {{ Some(v) => v, None => d }} }}\ndepart {{ say(get(Option.Some(true), false)); }}"));
    ok("struct Box2<T> { a: T, b: T }\ndepart { let x = Box2 { a: [1, 2], b: [3, 4] }; say(x.b[1]); }");
    assert_eq!(codes(&format!("{opt}depart {{ let a = Option.None; }}")), vec!["T0070"]);
    assert_eq!(codes(&format!("{opt}fn f(o: Option) {{}}\ndepart {{}}")), vec!["T0072"]);
    assert_eq!(codes(&format!("{opt}depart {{ let a: Option<u8> = Option.Some(true); }}")), vec!["T0021"]);
    assert_eq!(codes("struct S<T> { a: T, b: T }\ndepart { let s = S { a: 1, b: false }; }"), vec!["T0021"]);
    // Opaque fields inside a generic type support no operators.
    assert_eq!(codes("struct S<T> { a: T }\nfn f<T>(s: S<T>) -> bool { s.a == s.a }\ndepart {}"), vec!["T0028"]);
    assert_eq!(
        codes("struct W<T> { a: [T; 4000] }\nstruct Two { x: u64, y: u64 }\nfn f(w: W<Two>) {}\ndepart {}"),
        vec!["T0065"]
    );
}

#[test]
fn generic_impls_and_methods() {
    let opt = "enum Option<T> { None, Some(T) }\nimpl<T> Option<T> { fn get(self, d: T) -> T { match self { Some(v) => v, None => d } } fn of(v: T) -> Option<T> { Option.Some(v) } }\n";
    ok(&format!(
        "{opt}depart {{ let a = Option.of(3); say(a.get(4)); let b: Option<bool> = Option.None; say(b.get(true)); }}"
    ));
    ok("struct S { n: u8 }\nimpl S { fn first<T>(&self, a: T, b: T) -> T { a } }\ndepart { let s = S { n: 1 }; say(s.first(true, false)); }");
    assert_eq!(codes(&format!("{opt}depart {{ let a = Option.of(3); say(a.get(true)); }}")), vec!["T0021"]);
    assert_eq!(codes("struct W<T> { v: T }\nimpl<U> W<T> { }\ndepart {}"), vec!["T0013"]);
}

#[test]
fn scoped_loans_use_local_identity() {
    ok("depart { let mut x = 1; { let w = &mut x; let x = 4; w += x; } say(x); }");
    assert_eq!(codes("depart { let mut x = 1; let a = &x; x += 1; }"), vec!["T0081"]);
    assert_eq!(codes("depart { let mut x = 1; let a = &mut x; let b = move a; }"), vec!["T0082"]);
}
#[test]
fn unsafe_does_not_propagate_to_callees() {
    assert_eq!(codes("unsafe fn a() {} unsafe fn b() { a(); } depart {}"), vec!["T0083"]);
}

#[test]
fn native_declarations_and_signals() {
    ok(
        r#"unsafe extern "C" fn narrow(a: i8, b: u8, c: i16, d: u16) -> i8; depart { let x = unsafe("matches C ABI") { narrow(-1, 255, -2, 65535) }; }"#,
    );
    ok("signal x: f32; async fn f(n: i64) -> i64 { emit x(1.5); n } depart { let n = await f(2); assert(listen x() == 1.5); }");
    assert_eq!(codes("async fn f(n: i64) -> i64 { n } depart { f(1); }"), vec!["T0086"]);
    assert_eq!(codes("signal x: String; depart {}"), vec!["T0085"]);
    assert_eq!(codes(r#"unsafe extern "C" fn abs(x: i32) -> i32; depart { abs(1); }"#), vec!["T0083"]);
    assert_eq!(codes(r#"unsafe extern "C" fn _Exit(x: i32); depart {}"#), vec!["T0085"]);
}

#[test]
fn advanced_value_lowering() {
    ok("fn f(n: i64) -> Result<i64, i64> { let r: Result<i64, i64> = Result.Ok(n); Result.Ok(r?) } depart { let x = 2; let f = |n: i64| n + x; assert(f(3) == 5); }");
}

fn codes_with(src: &str, options: CheckOptions) -> Vec<&'static str> {
    let p = train_parser::parse_source(FileId(0), src);
    assert!(p.diagnostics.is_empty(), "parse errors: {:#?}", p.diagnostics);
    let module = Module { name: ENTRY_MODULE.into(), file: FileId(0), items: p.program.items.clone() };
    let prelude = core_prelude();
    let prelude = (!options.no_core).then_some(&prelude);
    let (_, diags) = check_modules_with(std::slice::from_ref(&module), p.expr_count, prelude, options);
    diags.iter().map(|d| d.code).collect()
}

#[test]
fn raw_primitives_are_reserved_and_unsafe() {
    let raw = CheckOptions { unstable_raw: true, no_core: false };
    let alloc = r#"depart { let p = unsafe("fresh") { Raw.alloc(8) }; unsafe("live") { Raw.free(p); }; }"#;
    // Reserved for the core library, with or without `unsafe`.
    assert_eq!(codes(alloc), vec!["T0090", "T0090"]);
    assert_eq!(codes("depart { let p = Raw.alloc(8); }"), vec!["T0090"]);
    assert_eq!(codes_with(alloc, raw), Vec::<&str>::new());
    // The switch does not replace the unsafe block.
    assert_eq!(codes_with("depart { let p = Raw.alloc(8); }", raw), vec!["T0083"]);
    assert_eq!(codes_with(r#"depart { unsafe("x") { Raw.grow(1); }; }"#, raw), vec!["T0039"]);
    assert_eq!(codes_with(r#"depart { let p: u8 = unsafe("x") { Raw.read64(0) }; }"#, raw), vec!["T0021"]);
    assert_eq!(codes_with(r#"depart { unsafe("x") { Raw.copy(0, 0); }; }"#, raw), vec!["T0023"]);
    assert_eq!(codes_with(r#"depart { unsafe("x") { Raw.write8(0, 256); }; }"#, raw), vec!["T0027"]);
    // A type or a local named `Raw` shadows the namespace.
    ok("struct Raw { n: u64 } impl Raw { fn alloc(n: u64) -> Raw { Raw { n: n } } }\ndepart { say(Raw.alloc(3).n); }");
    let every = [
        ("alloc", RawOp::Alloc),
        ("free", RawOp::Free),
        ("read8", RawOp::Read8),
        ("write8", RawOp::Write8),
        ("read64", RawOp::Read64),
        ("write64", RawOp::Write64),
        ("copy", RawOp::Copy),
    ];
    for (name, op) in every {
        assert_eq!(RawOp::from_name(name), Some(op));
        assert_eq!(op.signature().0[0], Ty::U64, "{name} takes an address or a size first");
    }
    assert_eq!(RawOp::from_name("read16"), None);
    // Those on a `Ptr` take their types from it.
    let load = r#"depart { let p: Ptr<i16> = Ptr.null(); let x: u8 = unsafe("x") { Raw.load(p) }; }"#;
    assert_eq!(codes_with(load, raw), vec!["T0021"]);
    assert_eq!(codes_with(r#"depart { unsafe("x") { Raw.load(8) }; }"#, raw), vec!["T0021"]);
    let store = r#"depart { let p: Ptr<i16> = Ptr.null(); unsafe("x") { Raw.store(p, 40000) }; }"#;
    assert_eq!(codes_with(store, raw), vec!["T0027"]);
}

#[test]
fn raw_calls_resolve_to_their_primitive() {
    let src = r#"depart { let p = unsafe("fresh") { Raw.alloc(8) }; say(p); }"#;
    let p = train_parser::parse_source(FileId(0), src);
    let module = Module { name: ENTRY_MODULE.into(), file: FileId(0), items: p.program.items.clone() };
    let options = CheckOptions { unstable_raw: true, no_core: false };
    let (info, diags) = check_modules_with(std::slice::from_ref(&module), p.expr_count, Some(&core_prelude()), options);
    assert!(diags.is_empty(), "{diags:#?}");
    // The core library calls the primitive too: count the program's calls.
    let program = info.resolved.iter().filter(|(id, _)| id.0 < p.expr_count);
    assert_eq!(program.filter(|(_, r)| **r == Resolved::Raw(RawOp::Alloc)).count(), 1);
}

#[test]
fn no_core_reports_the_prelude_names() {
    let no_core = CheckOptions { unstable_raw: false, no_core: true };
    assert_eq!(codes_with("depart { say(1); }", no_core), Vec::<&str>::new());
    assert_eq!(codes_with("fn f() -> Option<i64> { Option.None }\ndepart {}", no_core), vec!["T0091", "T0091"]);
    // `?` matches on `Result`: one error at the expression, nothing else.
    assert_eq!(codes_with("fn g() -> i64 { 1 }\nfn f() -> i64 { let v = g()?; v }\ndepart {}", no_core), vec!["T0091"]);
    // Other errors wait until the missing names are dealt with.
    assert_eq!(codes_with("fn f(x: Result<i64, i64>) {}\ndepart { let y = nope; }", no_core), vec!["T0091"]);
    assert_eq!(codes_with("depart { let y = nope; }", no_core), vec!["T0020"]);
    // The program's own types are used, as in an ordinary build.
    let own = "enum Result<T, E> { Ok(T), Err(E) }\nfn g() -> Result<i64, i64> { Result.Ok(1) }\n\
               fn f() -> Result<i64, i64> { let v = g()?; Result.Ok(v) }\ndepart {}";
    assert_eq!(codes_with(own, no_core), Vec::<&str>::new());
    ok(own);
    // With the core library the names resolve as before.
    ok("fn f() -> Option<i64> { Option.None }\ndepart {}");
}

/// The diagnostics of `src` checked against the core library `core`.
fn codes_in_core(core: &str, src: &str, options: CheckOptions) -> Vec<&'static str> {
    let c = train_parser::parse_source(FileId(1), core);
    assert!(c.diagnostics.is_empty(), "core parse errors: {:#?}", c.diagnostics);
    let p = train_parser::parse_source_from(FileId(0), src, c.expr_count);
    assert!(p.diagnostics.is_empty(), "parse errors: {:#?}", p.diagnostics);
    let prelude = Module { name: "core.prelude".into(), file: FileId(1), items: c.program.items };
    let module = Module { name: ENTRY_MODULE.into(), file: FileId(0), items: p.program.items.clone() };
    let (_, diags) = check_modules_with(std::slice::from_ref(&module), p.expr_count, Some(&prelude), options);
    diags.iter().map(|d| d.code).collect()
}

#[test]
fn core_library_code_is_checked_and_scoped() {
    let plain = CheckOptions::default();
    let core = "pub enum Option<T> { Some(T), None }\n\
                pub struct Span { pub lo: u64, pub hi: u64 }\n\
                struct Hidden { n: u64 }\n\
                fn helper(n: u64) -> u64 { n + 1 }\n\
                impl Span { pub fn size(&self) -> u64 { helper(self.hi - self.lo) } fn inner(&self) -> u64 { 0 } }\n\
                impl String {\n\
                    pub fn twice_len(&self) -> u64 { helper(self.len()) * 2 }\n\
                    pub fn made(n: u64) -> String { let mut s = String.new(); if n > 0 { s.push('x'); } s }\n\
                    pub fn addr_free(&self) -> u64 { let p = unsafe(\"fresh\") { Raw.alloc(8) }; unsafe(\"live\") { Raw.free(p); }; p }\n\
                    fn secret(&self) -> u64 { 0 }\n\
                }\n";
    let run = |src: &str| codes_in_core(core, src, plain);
    // Public types, their public methods and the methods on `String`.
    assert_eq!(run("depart { let s = Span { lo: 1, hi: 4 }; say(s.size()); }"), Vec::<&str>::new());
    assert_eq!(
        run("depart { let s = String.from(\"ab\"); say(s.twice_len()); say(String.made(1)); }"),
        Vec::<&str>::new()
    );
    // `Raw` inside the core library needs no switch; outside it still does.
    assert_eq!(run("depart { say(String.from(\"a\").addr_free()); }"), Vec::<&str>::new());
    assert_eq!(run("depart { let p = unsafe(\"x\") { Raw.alloc(8) }; }"), vec!["T0090"]);
    // Private methods, free functions and private types stay inside.
    assert_eq!(run("depart { let s = String.new(); say(s.secret()); }"), vec!["T0033"]);
    assert_eq!(run("depart { let s = Span { lo: 1, hi: 4 }; say(s.inner()); }"), vec!["T0033"]);
    assert_eq!(run("depart { say(helper(1)); }"), vec!["T0020"]);
    assert_eq!(run("depart { let h = Hidden { n: 1 }; }"), vec!["T0024"]);
    // The program's own names are its own.
    assert_eq!(
        run("fn helper(n: u64) -> u64 { n }\nstruct Hidden { n: u64 }\ndepart { say(helper(Hidden { n: 1 }.n)); }"),
        Vec::<&str>::new()
    );
    assert_eq!(run("depart { let s = String.new(); say(s.nope()); }"), vec!["T0039"]);
    // An `impl String` outside the core library is still refused.
    assert_eq!(run("impl String { fn mine(&self) -> u64 { 1 } }\ndepart {}"), vec!["T0062"]);
}

#[test]
fn core_library_cannot_redefine_a_built_in_or_hold_other_items() {
    let plain = CheckOptions::default();
    let redefine = "impl String { pub fn len(&self) -> u64 { 0 } pub fn push(&mut self, c: char) {} pub fn new() -> String { String.from(\"\") } }\n";
    assert_eq!(codes_in_core(redefine, "depart {}", plain), vec!["T0092", "T0092", "T0092"]);
    for name in ["new", "from", "len", "push", "push_str"] {
        assert!(builtin_member(Ty::String, name), "String.{name}");
    }
    assert!(!builtin_member(Ty::String, "twice_len"));
    for item in [
        "trait Show { fn show(&self) -> String; }",
        "pub struct P { n: u64 }\ntrait Show { fn show(&self) -> u64; }\nimpl Show for P { fn show(&self) -> u64 { self.n } }",
        "depart { say(1); }",
    ] {
        let got = codes_in_core(item, "depart {}", plain);
        assert!(!got.is_empty() && got.iter().all(|c| *c == "T0093"), "{item}: {got:?}");
    }
    // Under `--no-core` a member the compiler does not build in is reported as missing core.
    let no_core = CheckOptions { unstable_raw: false, no_core: true };
    assert_eq!(codes_with("depart { let s = String.new(); say(s.twice_len()); }", no_core), vec!["T0091"]);
    assert_eq!(codes_with("depart { let s = String.new(); say(s.len()); }", no_core), Vec::<&str>::new());
}

#[test]
fn raw_panic_and_string_parts() {
    let raw = CheckOptions { unstable_raw: true, no_core: false };
    // `Raw.panic` is not unsafe, takes a literal and never returns.
    assert_eq!(
        codes_with("fn f(n: u64) -> u64 { if n > 1 { Raw.panic(\"too big\"); } n }\ndepart { say(f(1)); }", raw),
        Vec::<&str>::new()
    );
    assert_eq!(
        codes_with("fn f(n: u64) -> u64 { Raw.panic(\"always\") }\ndepart { say(f(1)); }", raw),
        Vec::<&str>::new()
    );
    assert_eq!(codes_with("depart { let m = String.from(\"m\"); Raw.panic(m); }", raw), vec!["T0021"]);
    assert_eq!(codes_with("depart { let n = 1; Raw.panic(\"n is {n}\"); }", raw), vec!["T0021"]);
    assert_eq!(codes_with("depart { Raw.panic(); }", raw), vec!["T0023"]);
    assert_eq!(codes("depart { Raw.panic(\"no\"); }"), vec!["T0090"]);
    // The raw parts of a `String` are unsafe.
    let parts = "depart { let s = String.from(\"abc\"); let t = unsafe(\"live\") { Raw.string_from(Raw.string_addr(s) + 1, 2) }; say(t); say(s); }";
    assert_eq!(codes_with(parts, raw), Vec::<&str>::new());
    assert_eq!(codes(parts), vec!["T0090", "T0090"]);
    assert_eq!(codes_with("depart { let s = String.new(); let a = Raw.string_addr(s); }", raw), vec!["T0083"]);
    assert_eq!(codes_with("depart { let a = unsafe(\"x\") { Raw.string_addr(1) }; }", raw), vec!["T0021"]);
    assert_eq!(codes_with("depart { let a: u64 = unsafe(\"x\") { Raw.string_from(0, 0) }; }", raw), vec!["T0021"]);
    assert_eq!(codes_with("depart { let s = String.from(\"abc\"); let b: u8 = unsafe(\"live\") { Raw.string_byte(s, 0) }; say(b); say(s); }", raw), Vec::<&str>::new());
    assert_eq!(codes_with("depart { let s = String.new(); let b = Raw.string_byte(s, 0); }", raw), vec!["T0083"]);
    assert_eq!(
        codes("depart { let s = String.new(); let b = unsafe(\"x\") { Raw.string_byte(s, 0) }; }"),
        vec!["T0090"]
    );
    for (name, op) in [
        ("panic", RawOp::Panic),
        ("string_addr", RawOp::StringAddr),
        ("string_byte", RawOp::StringByte),
        ("string_from", RawOp::StringFrom),
    ] {
        assert_eq!(RawOp::from_name(name), Some(op));
    }
}

#[test]
fn string_slice_comes_from_the_core_library() {
    // The shipped core declares it; `--no-core` leaves it out.
    ok("depart { let s = String.from(\"abc\"); say(s.slice(0, 1)); }");
    assert!(!builtin_member(Ty::String, "slice"));
    let no_core = CheckOptions { unstable_raw: false, no_core: true };
    assert_eq!(codes_with("depart { let s = String.from(\"abc\"); say(s.slice(0, 1)); }", no_core), vec!["T0091"]);
    assert_eq!(codes("depart { let s = String.from(\"abc\"); say(s.slice(0)); }"), vec!["T0023"]);
    assert_eq!(codes("depart { let s = String.from(\"abc\"); say(s.slice(0, true)); }"), vec!["T0021"]);
}
