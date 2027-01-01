use super::*;

fn f(src: &str) -> String {
    format(src).unwrap()
}

#[test]
fn indents_blocks_and_splits_statements() {
    assert_eq!(
        f("fn main_loop(n:i32)->i32{\nlet x=n*2; let y=x+1;\nif y>3{return y;}\ny}\n"),
        "fn main_loop(n: i32) -> i32 {\n    let x = n * 2;\n    let y = x + 1;\n    if y>3 { return y; }\n    y\n}\n"
    );
}

#[test]
fn keeps_one_line_blocks_and_literals() {
    assert_eq!(f("depart { say(\"hi {1+2}\"); }"), "depart { say(\"hi {1+2}\"); }\n");
    assert_eq!(f("let p = Point{x:1,y:-2};"), "let p = Point { x: 1, y: -2 };\n");
    assert_eq!(f("fn e() {}"), "fn e() {}\n");
}

#[test]
fn unary_and_binary_minus() {
    assert_eq!(
        f("let a = b-1; let c = -d; let e = f(-1, x- -2);"),
        "let a = b - 1; let c = -d; let e = f(-1, x - -2);\n"
    );
}

#[test]
fn preserves_comments_and_collapses_blank_lines() {
    let src = "// header\n\n\n\nfn a() {   // trailing\n\n    /* block */ let x = 1;\n  // last\n}\n\n\n";
    assert_eq!(f(src), "// header\n\nfn a() { // trailing\n    /* block */ let x = 1;\n    // last\n}\n");
}

#[test]
fn generic_angles_follow_the_source() {
    assert_eq!(f("let v: Vec<i64> = Vec.new(); let b = a < c;"), "let v: Vec<i64> = Vec.new(); let b = a < c;\n");
}

#[test]
fn else_and_match_layout() {
    let src = "depart {\nif a {\nb();\n}\nelse {\nc();\n}\nmatch x {\nSome(v) => v,\nNone => 0,\n}\n}";
    assert_eq!(
        f(src),
        "depart {\n    if a {\n        b();\n    }\n    else {\n        c();\n    }\n    match x {\n        Some(v) => v,\n        None => 0,\n    }\n}\n"
    );
}

#[test]
fn rejects_unlexable_input() {
    assert!(format("/* open").is_err());
}

/// Every Train file in the repository formats, verifies, and is a fixed point.
#[test]
fn repository_files_are_idempotent() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../..");
    let mut stack = vec![root.join("tests"), root.join("examples")];
    let mut seen = 0;
    while let Some(dir) = stack.pop() {
        let Ok(entries) = std::fs::read_dir(&dir) else { continue };
        for e in entries.flatten() {
            let p = e.path();
            if p.is_dir() {
                stack.push(p);
            } else if p.extension().is_some_and(|x| x == "train" || x == "carriage" || x == "ticket") {
                let src = std::fs::read_to_string(&p).unwrap();
                if lex(FileId(0), &src).1.is_empty() {
                    let once = format(&src).unwrap_or_else(|e| panic!("{}: {e}", p.display()));
                    let twice = format(&once).unwrap();
                    assert_eq!(once, twice, "not idempotent: {}", p.display());
                    seen += 1;
                }
            }
        }
    }
    assert!(seen > 50, "only {seen} files formatted");
}

/// The external standard library and core prelude are already in Rail style.
#[test]
fn railway_sources_are_formatted() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../..");
    let files = ["railway", "core"].iter().flat_map(|d| std::fs::read_dir(root.join(d)).unwrap().flatten());
    for e in files.filter(|e| e.path().extension().is_some_and(|x| x == "carriage")) {
        let src = std::fs::read_to_string(e.path()).unwrap().replace("\r\n", "\n");
        assert_eq!(format(&src).unwrap(), src, "{}", e.path().display());
    }
}

#[test]
fn contextual_postfix_spacing() {
    assert_eq!(f("depart { var x=1; x + +; x --; say(x--1); }"), "depart { var x = 1; x++; x--; say(x - -1); }\n");
}

#[test]
fn compact_spellings() {
    assert_eq!(
        f("f::proc(a,b:i64)->i64{a+b} depart {x:=f(1,2);say(x);}"),
        "f :: proc(a, b: i64) -> i64 { a + b } depart { x := f(1, 2); say(x); }\n"
    );
}
