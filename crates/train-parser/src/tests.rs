use super::*;

fn parse_ok(src: &str) -> Program {
    let p = parse_source(FileId(0), src);
    assert!(p.diagnostics.is_empty(), "unexpected diagnostics: {:#?}", p.diagnostics);
    p.program
}

fn codes(src: &str) -> Vec<&'static str> {
    parse_source(FileId(0), src).diagnostics.iter().map(|d| d.code).collect()
}

fn depart_body(p: &Program) -> &Block {
    p.items
        .iter()
        .find_map(|i| match i {
            Item::Depart { body, .. } => Some(body),
            _ => None,
        })
        .unwrap()
}

#[test]
fn hello_world() {
    let p = parse_ok("depart {\n    say(\"Hello, World!\");\n}\n");
    let body = depart_body(&p);
    assert_eq!(body.stmts.len(), 1);
}

#[test]
fn functions_with_tail_expression() {
    let p = parse_ok("fn add(a: i32, b: i32) -> i32 { a + b }");
    let Item::Fn(f) = &p.items[0] else { panic!() };
    assert_eq!(f.name, "add");
    assert_eq!(f.params.len(), 2);
    assert_eq!(f.ret.as_ref().unwrap().name, "i32");
    assert!(f.body.tail.is_some());
}

#[test]
fn precedence() {
    let p = parse_ok("depart { let x = 1 + 2 * 3 == 7 && true; }");
    let Stmt::Let { init, .. } = &depart_body(&p).stmts[0] else { panic!() };
    let ExprKind::Binary(BinOp::And, lhs, _) = &init.kind else { panic!("{init:?}") };
    let ExprKind::Binary(BinOp::Eq, sum, _) = &lhs.kind else { panic!() };
    let ExprKind::Binary(BinOp::Add, _, prod) = &sum.kind else { panic!() };
    assert!(matches!(prod.kind, ExprKind::Binary(BinOp::Mul, _, _)));
}

#[test]
fn interpolation_parts_and_spans() {
    let src = "depart { say(\"a {x + 1} b {{c}}\"); }";
    let p = parse_ok(src);
    let Stmt::Expr(call) = &depart_body(&p).stmts[0] else { panic!() };
    let ExprKind::Call { args, .. } = &call.kind else { panic!() };
    let ExprKind::Str(parts) = &args[0].kind else { panic!() };
    assert_eq!(parts.len(), 3);
    assert!(matches!(&parts[0], StrPart::Lit(s) if s == "a "));
    let StrPart::Expr(e) = &parts[1] else { panic!() };
    assert_eq!(&src[e.span.start as usize..e.span.end as usize], "x + 1");
    assert!(matches!(&parts[2], StrPart::Lit(s) if s == " b {c}"));
}

#[test]
fn escapes() {
    let p = parse_ok(r#"depart { say("tab\tquote\"nl\n"); }"#);
    let Stmt::Expr(call) = &depart_body(&p).stmts[0] else { panic!() };
    let ExprKind::Call { args, .. } = &call.kind else { panic!() };
    let ExprKind::Str(parts) = &args[0].kind else { panic!() };
    assert!(matches!(&parts[0], StrPart::Lit(s) if s == "tab\tquote\"nl\n"));
}

#[test]
fn control_flow() {
    parse_ok("fn f(n: i64) -> i64 { let mut i = 0; while i < n { if i == 3 { break; } else if i == 2 { i += 1; continue; } i += 1; } loop { return i; } }");
}

#[test]
fn missing_semicolon_reports_and_recovers() {
    let p = parse_source(FileId(0), "depart { let a = 1\n let b = ; say(b); }");
    let c: Vec<_> = p.diagnostics.iter().map(|d| d.code).collect();
    assert_eq!(c, vec!["T0010", "T0010"], "{:#?}", p.diagnostics);
}

#[test]
fn chained_comparison_is_rejected() {
    assert_eq!(codes("depart { let x = 1 < 2 < 3; }"), vec!["T0010"]);
}

#[test]
fn unimplemented_features_are_named() {
    let src = "struct S { a: i32 }\nfn main() { match x { } }\ndepart {}";
    let p = parse_source(FileId(0), src);
    assert_eq!(p.diagnostics.iter().map(|d| d.code).collect::<Vec<_>>(), vec!["T0013", "T0013"]);
    assert!(p.diagnostics[0].message.contains("struct"));
    // Recovery keeps the later `depart`.
    assert!(p.program.items.iter().any(|i| matches!(i, Item::Depart { .. })));
}

#[test]
fn bad_interpolations() {
    assert_eq!(codes(r#"depart { say("{}"); }"#), vec!["T0011"]);
    assert_eq!(codes(r#"depart { say("{a"); }"#), vec!["T0011"]);
    assert_eq!(codes(r#"depart { say("a}"); }"#), vec!["T0011"]);
    assert_eq!(codes(r#"depart { say("\q"); }"#), vec!["T0005"]);
}

#[test]
fn deep_nesting_is_bounded() {
    let src = format!("depart {{ let x = {}1{}; }}", "(".repeat(5000), ")".repeat(5000));
    assert!(codes(&src).contains(&"T0007"));
    let src = format!("depart {{ let x = {}1; }}", "-".repeat(5000));
    assert!(codes(&src).contains(&"T0007"));
}

#[test]
fn never_panics_on_garbage() {
    for src in [
        "",
        "}",
        "{{{{",
        "fn",
        "fn (",
        "depart",
        "depart {",
        "let",
        "\"",
        "fn f(a: &i32) {}",
        "depart { say(\"{(}\"); }",
    ] {
        let _ = parse_source(FileId(0), src);
    }
}

#[test]
fn modules_pub_and_qualified_calls() {
    let p = parse_ok("carriage db;\nboard math;\npub fn connect() { math.add(1, 2); }\nfn private() {}");
    assert!(matches!(&p.items[0], Item::Carriage { name, .. } if name == "db"));
    assert!(matches!(&p.items[1], Item::Board { name, .. } if name == "math"));
    let Item::Fn(f) = &p.items[2] else { panic!() };
    assert!(f.public);
    let Stmt::Expr(call) = &f.body.stmts[0] else { panic!() };
    let ExprKind::Call { module: Some((m, _)), callee, .. } = &call.kind else { panic!("{call:?}") };
    assert_eq!((m.as_str(), callee.as_str()), ("math", "add"));
    let Item::Fn(g) = &p.items[3] else { panic!() };
    assert!(!g.public);
}

#[test]
fn module_syntax_errors() {
    assert_eq!(codes("board;"), vec!["T0010"]);
    assert_eq!(codes("board a"), vec!["T0010"]);
    assert_eq!(codes("pub depart {}"), vec!["T0010"]);
    assert_eq!(codes("depart { a.b; }"), vec!["T0013"]);
}

#[test]
fn expression_ids_continue_across_files() {
    let a = parse_source_from(FileId(0), "depart { say(1); }", 0);
    let b = parse_source_from(FileId(1), "fn f() { say(2); }", a.expr_count);
    assert!(a.expr_count > 0);
    assert!(b.expr_count > a.expr_count);
}
