use super::*;
use train_diagnostics::FileId;

fn codes(src: &str) -> Vec<&'static str> {
    let p = train_parser::parse_source(FileId(0), src);
    assert!(p.diagnostics.is_empty(), "parse errors: {:#?}", p.diagnostics);
    let (_, diags) = check(&p.program, p.expr_count);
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
fn entry_points() {
    assert_eq!(codes("depart {}\ndepart {}"), vec!["T0012"]);
    assert_eq!(codes("depart { 5 }"), vec!["T0021"]);
}
