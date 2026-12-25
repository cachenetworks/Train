use super::*;
use train_diagnostics::FileId;

/// Where the core library's expression numbers start in these tests.
const CORE_FIRST_EXPR: u32 = 100_000;

/// The core library prelude, read from the repository's `core/` directory.
fn core_prelude() -> train_ast::Module {
    let path = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../core/prelude.carriage");
    let text = std::fs::read_to_string(&path).unwrap();
    // The core library holds code: its expressions are numbered apart from
    // the test program's.
    let parsed = train_parser::parse_source_from(FileId(0), &text, CORE_FIRST_EXPR);
    assert!(parsed.diagnostics.is_empty(), "{:#?}", parsed.diagnostics);
    train_ast::Module { name: "core.prelude".into(), file: FileId(0), items: parsed.program.items }
}

fn build(src: &str) -> (Program, TypeInfo) {
    let p = train_parser::parse_source(FileId(0), src);
    assert!(p.diagnostics.is_empty(), "{:#?}", p.diagnostics);
    let module =
        train_ast::Module { name: train_types::ENTRY_MODULE.into(), file: FileId(0), items: p.program.items.clone() };
    let (info, diags) = train_types::check_modules(std::slice::from_ref(&module), p.expr_count, &core_prelude());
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

#[test]
fn task_handles_must_be_joined_once_and_cannot_escape() {
    let source = "async fn f(x: i64) -> i64 { x } depart { track { let a = f(1); let b = f(2); } say(a + b); }";
    let (mut p, info) = build(source);
    let main = p.bodies.iter_mut().find(|b| b.is_main).unwrap();
    let joins: Vec<_> = main
        .blocks
        .iter()
        .enumerate()
        .filter_map(|(i, b)| {
            if let Terminator::Call { func, .. } = &b.term {
                if matches!(info.native.get(func), Some(train_types::Native::Join(_))) {
                    return Some(i);
                }
            }
            None
        })
        .collect();
    assert_eq!(joins.len(), 2);
    let original = main.blocks[joins[1]].term.clone();
    let first_args = match &main.blocks[joins[0]].term {
        Terminator::Call { args, .. } => args.clone(),
        _ => unreachable!(),
    };
    if let Terminator::Call { args, .. } = &mut main.blocks[joins[1]].term {
        *args = first_args.clone();
    }
    assert!(validate(&p, &info).unwrap_err().contains("task handle"));
    let main = p.bodies.iter_mut().find(|b| b.is_main).unwrap();
    main.blocks[joins[1]].term = Terminator::Return;
    assert!(validate(&p, &info).unwrap_err().contains("unjoined"));
    let main = p.bodies.iter_mut().find(|b| b.is_main).unwrap();
    main.blocks[joins[1]].term = original;
    let span = main.span;
    main.blocks[joins[0]].stmts.push(Statement { kind: StmtKind::Print(vec![first_args[0].clone()]), span });
    assert!(validate(&p, &info).unwrap_err().contains("ordinary value"));
}

#[test]
fn structured_tasks_validate_across_branch_and_loop_backedges() {
    build("async fn f(x: i64) -> i64 { x } depart { for i in 0..3 { if i == 1 { track { let a = f(i); let b = f(i); } say(a + b); } else { say(await f(i)); } } }");
}

#[test]
fn task_launches_match_mixed_worker_signatures() {
    let src = "async fn f(a: bool, b: f64, c: u8) -> char { if a { 'y' } else { 'n' } } depart { track { let x = f(true, 1.5, 2); } say(x); }";
    let (mut p, info) = build(src);
    validate(&p, &info).unwrap();
    // Swapping two arguments breaks the launch signature.
    let main = p.bodies.iter_mut().find(|b| b.is_main).unwrap();
    for b in &mut main.blocks {
        if let Terminator::Call { func, args, .. } = &mut b.term {
            if matches!(info.native.get(func.as_str()), Some(train_types::Native::Start(_))) {
                args.swap(0, 1);
            }
        }
    }
    assert!(validate(&p, &info).unwrap_err().contains("invalid task launch signature"));
}

#[test]
fn vector_mutation_has_a_write_target() {
    let (p, _) = build("depart { let mut v: Vec<i64> = Vec.new(); v.push(5); say(v.pop()); }");
    assert_eq!(
        p.bodies[0]
            .blocks
            .iter()
            .flat_map(|b| &b.stmts)
            .filter(|s| matches!(s.kind, StmtKind::MutIntrinsic { .. }))
            .count(),
        2
    );
}

#[test]
fn both_successors_reinitialize_after_transfer() {
    let (p, _) = build("depart { let mut x = 1; let a = move x; if a == 0 { x = 3; } else { x = 5; } say(x); }");
    assert!(print(&p).contains("moved("));
    assert!(check_moves(&p).is_empty());
}

#[test]
fn back_edge_keeps_live_buffers_only() {
    let (program, info) = build(
        r#"depart { let a = String.from("keep"); let mut i = 0; while i < 3 { let tmp = String.new(); i += 1; continue; } say(a); }"#,
    );
    let body = &program.bodies[0];
    let points = cleanup_points(body, &info);
    let keep = body.locals.iter().position(|l| l.name.as_deref() == Some("a")).unwrap();
    let tmp = body.locals.iter().position(|l| l.name.as_deref() == Some("tmp")).unwrap();
    let mut found = false;
    for (i, block) in body.blocks.iter().enumerate() {
        if matches!(block.term,Terminator::Goto(next) if (next.0 as usize)<i) {
            let (_, roots) = points[i].last().unwrap();
            assert!(roots.contains(&Local(keep as u32)));
            assert!(!roots.contains(&Local(tmp as u32)));
            found = true;
        }
    }
    assert!(found);
}

#[test]
fn raw_primitives_lower_to_intrinsics() {
    let src = r#"depart {
    let p = unsafe("fresh") { Raw.alloc(16) };
    unsafe("live") { Raw.write8(p, 7); Raw.copy(p + 8, p, 8); };
    say(unsafe("live") { Raw.read8(p + 8) });
    unsafe("allocated above") { Raw.free(p); };
}"#;
    let p = train_parser::parse_source(FileId(0), src);
    assert!(p.diagnostics.is_empty(), "{:#?}", p.diagnostics);
    let module =
        train_ast::Module { name: train_types::ENTRY_MODULE.into(), file: FileId(0), items: p.program.items.clone() };
    let options = train_types::CheckOptions { unstable_raw: true, no_core: false };
    let (info, diags) =
        train_types::check_modules_with(std::slice::from_ref(&module), p.expr_count, Some(&core_prelude()), options);
    assert!(diags.is_empty(), "{diags:#?}");
    let locate = |s: Span| ("t.train".to_string(), 1, s.start + 1);
    let program = build_program(std::slice::from_ref(&module), &info, &locate);
    validate(&program, &info).unwrap();
    let text = print(&program);
    for op in ["Raw(Alloc)", "Raw(Write8)", "Raw(Copy)", "Raw(Read8)", "Raw(Free)"] {
        assert!(text.contains(op), "{op} missing in:\n{text}");
    }
}
