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
    let src = "track { a(); }\nfn main() { unsafe { } }\ndepart {}";
    let p = parse_source(FileId(0), src);
    assert_eq!(p.diagnostics.iter().map(|d| d.code).collect::<Vec<_>>(), vec!["T0013", "T0013"]);
    assert!(p.diagnostics[0].message.contains("track"));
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
    // Like the compiler driver, give the parser a generous stack: the depth
    // limit bounds recursion, but unoptimised builds use large frames.
    std::thread::Builder::new()
        .stack_size(16 * 1024 * 1024)
        .spawn(|| {
            let src = format!("depart {{ let x = {}1{}; }}", "(".repeat(5000), ")".repeat(5000));
            assert!(codes(&src).contains(&"T0007"));
            let src = format!("depart {{ let x = {}1; }}", "-".repeat(5000));
            assert!(codes(&src).contains(&"T0007"));
        })
        .unwrap()
        .join()
        .unwrap();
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
    // `math.add(...)` parses as a method call; the checker resolves `math` as a module.
    let ExprKind::MethodCall { receiver, method, .. } = &call.kind else { panic!("{call:?}") };
    assert!(matches!(&receiver.kind, ExprKind::Ident(m) if m == "math"));
    assert_eq!(method, "add");
    let Item::Fn(g) = &p.items[3] else { panic!() };
    assert!(!g.public);
}

#[test]
fn module_syntax_errors() {
    assert_eq!(codes("board;"), vec!["T0010"]);
    assert_eq!(codes("board a"), vec!["T0010"]);
    assert_eq!(codes("pub depart {}"), vec!["T0010"]);
    assert_eq!(codes("depart { a::b(); }"), vec!["T0010"]);
}

#[test]
fn expression_ids_continue_across_files() {
    let a = parse_source_from(FileId(0), "depart { say(1); }", 0);
    let b = parse_source_from(FileId(1), "fn f() { say(2); }", a.expr_count);
    assert!(a.expr_count > 0);
    assert!(b.expr_count > a.expr_count);
}

#[test]
fn structs_enums_impls() {
    let p = parse_ok(
        "pub struct P { x: i64, y: i64, }
enum E { A, B(i64, bool) }
impl P {
 pub fn new() -> P { P { x: 1, y: 2 } }
 fn m(&mut self, d: i64) { self.x += d; }
 fn r(&self) -> i64 { self.x }
}",
    );
    let Item::Struct(s) = &p.items[0] else { panic!() };
    assert!(s.public);
    assert_eq!(s.fields.len(), 2);
    let Item::Enum(e) = &p.items[1] else { panic!() };
    assert_eq!(e.variants[1].fields.len(), 2);
    let Item::Impl(i) = &p.items[2] else { panic!() };
    assert_eq!(i.methods.len(), 3);
    assert!(i.methods[0].public && i.methods[0].receiver.is_none());
    assert_eq!(i.methods[1].receiver.map(|r| r.0), Some(Receiver::RefMut));
    assert_eq!(i.methods[2].receiver.map(|r| r.0), Some(Receiver::Ref));
}

#[test]
fn struct_literals_are_not_parsed_in_conditions() {
    // `x { ... }` after `if` is the condition followed by the body.
    parse_ok("depart { let x = true; if x { say(1); } while x { break; } }");
    parse_ok("depart { let p = P { a: 1 }; if (P { a: 1 }).a == 1 { } }");
}

#[test]
fn postfix_chains_and_match() {
    let p = parse_ok("depart { let n = match a.b.c(1).d { E.A => 1, E.B(x, _) => { x } B(-1, true) => 2, _ => 3 }; }");
    let Stmt::Let { init, .. } = &depart_body(&p).stmts[0] else { panic!() };
    let ExprKind::Match { scrutinee, arms } = &init.kind else { panic!() };
    assert!(matches!(scrutinee.kind, ExprKind::Field { .. }));
    assert_eq!(arms.len(), 4);
    assert!(
        matches!(&arms[2].pattern.kind, PatKind::Variant { path, args: Some(a) } if path.len() == 1 && a.len() == 2)
    );
    assert!(matches!(arms[3].pattern.kind, PatKind::Wild));
}

#[test]
fn arrays_indexing_and_for() {
    let p = parse_ok("fn f(a: [[u8; 2]; 3]) {}\ndepart { let a = [1, 2]; let b = [0; 4]; a[0][1] = b[x.y]; for i in 0..=n { } for _ in a { } }");
    let Item::Fn(f) = &p.items[0] else { panic!() };
    let outer = f.params[0].ty.array.as_ref().unwrap();
    assert_eq!(outer.len, 3);
    assert_eq!(outer.elem.array.as_ref().unwrap().len, 2);
    let body = depart_body(&p);
    let Stmt::Let { init, .. } = &body.stmts[1] else { panic!() };
    assert!(matches!(init.kind, ExprKind::ArrayRepeat { count: 4, .. }));
    let Stmt::Expr(e) = &body.stmts[3] else { panic!() };
    assert!(
        matches!(&e.kind, ExprKind::For { name: Some(n), iter: ForIter::Range { inclusive: true, .. }, .. } if n == "i")
    );
    let e = body.tail.as_deref().unwrap();
    assert!(matches!(&e.kind, ExprKind::For { name: None, iter: ForIter::Array(_), .. }));
    // A `for` header does not take a struct literal: `n { }` is the body.
    assert_eq!(codes("depart { let a: [u8; n] = [0; 2]; }"), vec!["T0010"]);
    assert_eq!(codes("depart { for in a { } }"), vec!["T0010"]);
}

#[test]
fn cast_precedence() {
    // `-a as T * b` is `((-a) as T) * b`.
    let p = parse_ok("depart { let x = -a as i32 * b; }");
    let Stmt::Let { init, .. } = &depart_body(&p).stmts[0] else { panic!() };
    let ExprKind::Binary(BinOp::Mul, lhs, _) = &init.kind else { panic!("{init:?}") };
    let ExprKind::Cast { expr, ty } = &lhs.kind else { panic!() };
    assert_eq!(ty.name, "i32");
    assert!(matches!(expr.kind, ExprKind::Unary(UnOp::Neg, _)));
}

#[test]
fn generic_functions() {
    let p = parse_ok("fn pick<T, U>(a: T, b: U) -> T { a }");
    let Item::Fn(f) = &p.items[0] else { panic!() };
    assert_eq!(f.generics.iter().map(|g| g.0.as_str()).collect::<Vec<_>>(), vec!["T", "U"]);
    assert_eq!(codes("fn f<T(a: T) {}"), vec!["T0010"]);
}

#[test]
fn renumbering_gives_fresh_ids() {
    let p = parse_source(FileId(0), "fn f<T>(x: T) -> T { let y = [x; 2]; match 1 { n => y[0] } }");
    let Item::Fn(f) = &p.program.items[0] else { panic!() };
    let mut next = p.expr_count;
    let copy = f.renumbered(&mut next);
    assert_eq!(next - p.expr_count, p.expr_count, "every expression and pattern gets a new id");
    let Stmt::Let { init, .. } = &copy.body.stmts[0] else { panic!() };
    assert!(init.id.0 >= p.expr_count);
}

#[test]
fn generic_types_and_type_arguments() {
    let p = parse_ok("enum Option<T> { None, Some(T) }\nstruct P<A, B> { a: A, b: B }\nfn f(x: m.P<Option<u8>, [i32; 2]>) {}\ndepart { let o: Option<u8>= Option.None; let c = x as u8 < y; }");
    let Item::Enum(e) = &p.items[0] else { panic!() };
    assert_eq!(e.generics.len(), 1);
    let Item::Fn(f) = &p.items[2] else { panic!() };
    let t = &f.params[0].ty;
    assert_eq!(t.module.as_ref().unwrap().0, "m");
    assert_eq!(t.args.len(), 2);
    assert_eq!(t.args[0].args[0].name, "u8");
    // `>=` after type arguments splits into `>` and `=`; `as u8 < y` is a comparison.
    let body = depart_body(&p);
    let Stmt::Let { ty: Some(ty), .. } = &body.stmts[0] else { panic!() };
    assert_eq!(ty.args.len(), 1);
    let Stmt::Let { init, .. } = &body.stmts[1] else { panic!() };
    assert!(matches!(init.kind, ExprKind::Binary(BinOp::Lt, _, _)));
}

#[test]
fn traits_impls_and_bounds() {
    let p = parse_ok("pub trait Show { fn show(&self) -> u32; fn set(&mut self, v: u8); }\nimpl<T> Show for W<T> { fn show(&self) -> u32 { 1 } }\nfn f<T: Show + m.Count, U>(t: T, u: U) {}");
    let Item::Trait(t) = &p.items[0] else { panic!() };
    assert!(t.public);
    assert_eq!(t.methods.len(), 2);
    assert!(t.methods[0].body.stmts.is_empty() && t.methods[0].body.tail.is_none());
    let Item::Impl(i) = &p.items[1] else { panic!() };
    assert_eq!(i.trait_.as_ref().unwrap().name, "Show");
    assert_eq!(i.ty.name, "W");
    let Item::Fn(f) = &p.items[2] else { panic!() };
    assert_eq!(f.generics.len(), 2);
    assert_eq!(f.bounds.len(), 2);
    assert_eq!(f.bounds[1].trait_module.as_ref().unwrap().0, "m");
    assert_eq!(codes("struct S<T: Show> { a: T }"), vec!["T0013"]);
}

#[test]
fn advanced_syntax_rejects_bad_closure_arity() {
    let parsed = parse_source(FileId(0), "depart { let f = |x: i64| x; f(); }");
    assert_eq!(parsed.diagnostics.iter().map(|d| d.code).collect::<Vec<_>>(), vec!["T0084"]);
}

#[test]
fn closure_names_cannot_be_used_as_values_or_shadowed_by_generated_bindings() {
    for source in [
        "depart { let f = || 1; let x = f; }",
        "depart { let f = || 1; for f in 0..2 {} }",
        "depart { let f = || 1; match 1 { f => 2 } }",
        "depart { let f = || 1; track { let f = work(1); } }",
        "depart { let f = || 1; let f = || 2; }",
        "depart { let f = 9; let f = || 1; let x = move f; }",
        "depart { let f = 9; let f = || 1; let x = &f; }",
        "depart { let mut f = 9; let f = || 1; let x = &mut f; }",
    ] {
        assert!(codes(source).contains(&"T0084"), "{source}");
    }
}

#[test]
fn contextual_function_styles() {
    for src in [
        "fn add(x: i64) -> i64 { x + 1 }",
        "i64 add(i64 x) { x + 1 }",
        "function add(x: i64): i64 { x + 1 }",
        "def add(x: i64) -> i64 { x + 1 }",
        "func add(x i64) i64 { x + 1 }",
    ] {
        let p = parse_ok(src);
        let Item::Fn(f) = &p.items[0] else { panic!() };
        assert_eq!(f.name, "add");
        assert_eq!(f.params[0].name, "x");
        assert_eq!(f.params[0].ty.name, "i64");
        assert_eq!(f.ret.as_ref().unwrap().name, "i64");
        assert!(matches!(f.body.tail.as_ref().unwrap().kind, ExprKind::Binary(BinOp::Add, _, _)));
    }
}

#[test]
fn contextual_postfix_is_assignment_only() {
    let p = parse_ok("depart { var n: i64 = 1; n++; n--; say(n--1); }");
    let body = depart_body(&p);
    for (index, op) in [(1, BinOp::Add), (2, BinOp::Sub)] {
        let Stmt::Expr(e) = &body.stmts[index] else { panic!() };
        assert!(
            matches!(&e.kind, ExprKind::Assign { op: Some(actual), value, .. } if *actual == op && matches!(value.kind, ExprKind::Int(1)))
        );
    }
    // Postfix has no expression value and must not change the old double-minus expression.
    assert!(!codes("depart { var n = 1; let x = n++; }").is_empty());
}

#[test]
fn name_first_procedure_and_short_binding() {
    let p = parse_ok("add :: proc(a, b: i64) -> i64 { a + b } depart { x := add(1, 2); x += 1; }");
    let Item::Fn(f) = &p.items[0] else { panic!() };
    assert_eq!(f.name, "add");
    assert_eq!(f.params.len(), 2);
    assert_eq!(f.params[0].name, "a");
    assert_eq!(f.params[1].name, "b");
    assert!(f.params.iter().all(|p| p.ty.name == "i64"));
    assert!(matches!(&depart_body(&p).stmts[0], Stmt::Let { name, mutable: true, .. } if name == "x"));
}

#[test]
fn propagation_alias_preserves_block_statement_name() {
    parse_ok("depart { let or_return = 7; if true {} or_return; }");
    assert_eq!(codes("f :: proc(a, a: i64) {} depart {}"), vec!["T0025"]);
}
