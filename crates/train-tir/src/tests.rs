use super::*;
use train_diagnostics::FileId;

fn build(src: &str) -> (Program, TypeInfo) {
    let p = train_parser::parse_source(FileId(0), src);
    assert!(p.diagnostics.is_empty(), "{:#?}", p.diagnostics);
    let module =
        train_ast::Module { name: train_types::ENTRY_MODULE.into(), file: FileId(0), items: p.program.items.clone() };
    let (info, diags) = train_types::check_modules(std::slice::from_ref(&module), p.expr_count);
    assert!(diags.is_empty(), "{diags:#?}");
    let locate = |s: Span| ("t.train".to_string(), 1, s.start + 1);
    let program = build_program(std::slice::from_ref(&module), &info, &locate);
    validate(&program, &info).unwrap();
    (program, info)
}

#[test]
fn functions_become_bodies_with_params_and_return_place() {
    let (p, _) = build("fn add(a: i64, b: i64) -> i64 { a + b }\ndepart { say(add(1, 2)); }");
    let add = p.bodies.iter().find(|b| b.key == "main.add").unwrap();
    assert_eq!(add.arg_count, 2);
    assert_eq!(add.locals[0].ty, Ty::I64);
    let text = print(&p);
    assert!(text.contains("fn main.add(_1: i64, _2: i64) -> i64"), "{text}");
    assert!(text.contains("+(copy _1, copy _2)"), "{text}");
    assert!(text.contains("= main.add(const 1_i64, const 2_i64) -> bb"), "{text}");
    assert!(p.bodies.iter().any(|b| b.is_main && b.symbol == "main"));
}

#[test]
fn control_flow_builds_a_cfg() {
    let (p, _) = build(
        "depart { let mut i = 0; while i < 3 { if i == 1 { i += 2; continue; } i += 1; } for j in 0..=2 { say(j); } }",
    );
    let main = &p.bodies[0];
    assert!(main.blocks.len() > 8);
    assert!(main.blocks.iter().any(|b| matches!(b.term, Terminator::If { .. })));
}

#[test]
fn match_uses_discriminants_and_variant_fields() {
    let (p, _) = build(
        "enum E { A, B(i64, bool) }\nfn f(e: E) -> i64 { match e { B(n, true) => n, B(_, false) => 1, A => 0 } }\ndepart { say(f(E.B(5, true))); }",
    );
    let text = print(&p);
    assert!(text.contains("discriminant(_1)"), "{text}");
    assert!(text.contains("_1.v1.0"), "{text}");
    assert!(text.contains("unreachable;"), "{text}");
}

#[test]
fn mut_self_calls_write_back_and_asserts_are_terminators() {
    let (p, _) = build(
        "struct C { n: u32 }\nimpl C { fn bump(&mut self) { self.n += 1; } }\ndepart { let mut c = C { n: 1 }; c.bump(); assert(c.n == 2); }",
    );
    let text = print(&p);
    assert!(text.contains("writeback _"), "{text}");
    assert!(text.contains("assert(copy"), "{text}");
    assert!(p.bodies.iter().find(|b| b.key == "main.C.bump").unwrap().writeback);
}

#[test]
fn indexing_projects_through_index_locals() {
    let (p, _) = build("depart { let mut a = [1, 2, 3]; let i: u8 = 2; a[i] = a[0] + [7, 8][1]; }");
    let text = print(&p);
    assert!(text.contains("[_"), "{text}");
}

#[test]
fn validator_rejects_bad_targets() {
    let (mut p, info) = build("depart { say(1); }");
    p.bodies[0].blocks[0].term = Terminator::Goto(BlockId(99));
    assert!(validate(&p, &info).is_err());
}
