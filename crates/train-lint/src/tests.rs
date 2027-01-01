use super::*;
use train_diagnostics::FileId;

fn run(src: &str) -> Vec<Lint> {
    let p = train_parser::parse_source(FileId(0), src);
    assert!(p.diagnostics.is_empty(), "parse errors: {:#?}", p.diagnostics);
    lint(&p.program.items, src)
}

fn codes(src: &str) -> Vec<&'static str> {
    run(src).iter().map(|l| l.diagnostic.code).collect()
}

/// Apply every fix (they never overlap in these tests).
fn fixed(src: &str) -> String {
    let mut fixes: Vec<_> = run(src).into_iter().filter_map(|l| l.fix).collect();
    fixes.sort_by_key(|f| std::cmp::Reverse(f.span.start));
    let mut out = src.to_string();
    for f in fixes {
        out.replace_range(f.span.start as usize..f.span.end as usize, &f.replacement);
    }
    out
}

#[test]
fn clean_programs_have_no_lints() {
    assert_eq!(
        codes("fn add(a: i32, b: i32) -> i32 { a + b }\ndepart { let r = add(1, 2); say(r); }"),
        Vec::<&str>::new()
    );
    assert_eq!(codes("depart { let mut n = 0; while n < 3 { n += 1; } say(n); }"), Vec::<&str>::new());
    assert_eq!(codes("depart { let _unused = 4; }"), Vec::<&str>::new());
    assert_eq!(codes("depart { let x = 2; say(\"{x}\"); }"), Vec::<&str>::new());
}

#[test]
fn unused_variables() {
    assert_eq!(codes("depart { let x = 4; }"), vec!["L0001"]);
    assert_eq!(fixed("depart { let x = 4; }"), "depart { let _x = 4; }");
    // The inner `x` shadows the outer one, so the outer is unused.
    assert_eq!(codes("depart { let x = 1; let x = 2; say(x); }"), vec!["L0001"]);
    // Parameters are not reported.
    assert_eq!(codes("fn f(a: i32) {}\ndepart { f(1); }"), Vec::<&str>::new());
}

#[test]
fn unused_mut() {
    assert_eq!(codes("depart { let mut x = 4; say(x); }"), vec!["L0002"]);
    assert_eq!(fixed("depart { let mut x = 4; say(x); }"), "depart { let x = 4; say(x); }");
    assert_eq!(codes("depart { let mut a = [1, 2]; a[0] = 3; say(a[0]); }"), Vec::<&str>::new());
    assert_eq!(codes("depart { let mut v = Vec.new(); v.push(1); say(v.len()); }"), Vec::<&str>::new());
}

#[test]
fn alternate_mutability_advice() {
    let src = "depart { var /* mut stays in comment */ x = 4; say(x); }";
    assert_eq!(codes(src), vec!["L0002"]);
    assert_eq!(fixed(src), "depart { const /* mut stays in comment */ x = 4; say(x); }");
    let typed = "depart { i64 x = 4; say(x); }";
    let lints = run(typed);
    assert_eq!(lints[0].diagnostic.help.as_deref(), Some("use an immutable `let` binding"));
    assert!(lints[0].fix.is_none());
    assert_eq!(codes("depart { var x = 4; x++; say(x); }"), Vec::<&str>::new());
    let short = run("depart { x := 4; say(x); }");
    assert_eq!(short[0].diagnostic.help.as_deref(), Some("use an immutable `let` binding"));
    assert!(short[0].fix.is_none());
}

#[test]
fn naming() {
    assert_eq!(codes("fn DoIt() {}\ndepart { DoIt(); }"), vec!["L0003"]);
    assert_eq!(codes("struct point { x: i32 }\ndepart {}"), vec!["L0004"]);
    assert_eq!(codes("depart { let myValue = 1; say(myValue); }"), vec!["L0003"]);
}

#[test]
fn bool_comparisons() {
    let src = "fn ok() -> bool { true }\ndepart { let b = ok(); if b == true { say(1); } if ok() != true { say(2); } }";
    assert_eq!(codes(src), vec!["L0005", "L0005"]);
    assert_eq!(fixed(src), "fn ok() -> bool { true }\ndepart { let b = ok(); if b { say(1); } if !ok() { say(2); } }");
}

#[test]
fn calling_a_function_value_is_a_use() {
    assert_eq!(codes("depart { let f: fn(i64) -> i64 = |x| x + 1; say(f(2)); }"), Vec::<&str>::new());
}

#[test]
fn lowered_task_bindings_point_at_their_names() {
    let src = "async fn w(n: i64) -> i64 { n }\nasync fn main_w() -> i64 { track { let a = w(1); let b = w(2); } a }\ndepart { let h = spawn w(3); say(1); }";
    let lints = run(src);
    let spans: Vec<_> = lints
        .iter()
        .map(|l| (l.diagnostic.code, &src[l.diagnostic.span.start as usize..l.diagnostic.span.end as usize]))
        .collect();
    assert_eq!(spans, vec![("L0001", "b"), ("L0001", "h")]);
    assert_eq!(
        fixed(src),
        "async fn w(n: i64) -> i64 { n }\nasync fn main_w() -> i64 { track { let a = w(1); let _b = w(2); } a }\ndepart { let _h = spawn w(3); say(1); }"
    );
}
