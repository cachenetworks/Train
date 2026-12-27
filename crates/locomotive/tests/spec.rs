//! Conformance: every `train` code block in the specification and the other
//! user-facing documents (`DOCS`) compiles, and runs successfully.
//!
//! A block whose first line is `// error: T0000` must instead fail to check
//! with that code. Without a `depart`, top-level statements of a block are
//! moved into one; `carriage` module files are skipped.
use std::path::Path;
use std::process::Command;

/// Documents whose `train` examples are part of the suite.
const DOCS: &[&str] = &[
    "docs/SPECIFICATION.md",
    "README.md",
    "docs/RAILWAY.md",
    "docs/FREIGHT.md",
    "docs/rfcs/0003-first-class-closures.md",
];

fn blocks() -> Vec<(String, String)> {
    DOCS.iter()
        .flat_map(|doc| blocks_in(doc).into_iter().map(move |(line, code)| (format!("{doc}:{line}"), code)))
        .collect()
}

fn blocks_in(doc: &str) -> Vec<(usize, String)> {
    let spec = std::fs::read_to_string(Path::new(env!("CARGO_MANIFEST_DIR")).join("../..").join(doc))
        .unwrap()
        .replace("\r\n", "\n");
    let mut out = Vec::new();
    let mut rest = spec.as_str();
    let mut line = 1;
    while let Some(at) = rest.find("```train\n") {
        line += rest[..at].matches('\n').count() + 1;
        let body = &rest[at + 9..];
        let end = body.find("```").expect("unterminated code block");
        out.push((line, body[..end].to_string()));
        line += body[..end].matches('\n').count();
        rest = &body[end..];
    }
    out
}

#[test]
fn documentation_examples_compile_and_run() {
    let work = std::env::temp_dir().join(format!("train-spec-{}", std::process::id()));
    std::fs::create_dir_all(&work).unwrap();
    let mut failures = Vec::new();
    let all = blocks();
    assert!(all.len() >= 15, "found only {} examples", all.len());
    for (i, (line, code)) in all.iter().enumerate() {
        let expected_error = code.lines().next().and_then(|l| l.strip_prefix("// error: ")).map(str::trim);
        let mut src = code.clone();
        let item = |l: &str| {
            [
                "fn ",
                "struct ",
                "enum ",
                "impl",
                "trait ",
                "pub ",
                "board ",
                "async ",
                "signal ",
                "unsafe extern",
                "extern ",
            ]
            .iter()
            .any(|k| l.starts_with(k))
        };
        if !src.contains("depart") && !src.contains("carriage ") {
            // Top-level declarations stay; top-level statements (and their
            // continuation lines) move into `depart`.
            let (mut items, mut stmts) = (String::new(), String::new());
            let (mut depth, mut in_item) = (0i32, false);
            for l in src.lines() {
                if depth == 0 && !l.trim().is_empty() {
                    in_item = item(l);
                }
                let target = if in_item { &mut items } else { &mut stmts };
                target.push_str(l);
                target.push('\n');
                depth += l.matches('{').count() as i32 - l.matches('}').count() as i32;
            }
            src = format!("{items}\ndepart {{\n{stmts}}}\n");
        }
        // Module files, and programs boarding project modules, need files that
        // the document does not show.
        let project_board = src.lines().any(|l| l.starts_with("board ") && !l.starts_with("board railway."));
        if src.contains("carriage ") || project_board {
            continue;
        }
        let checked = locomotive::check_source(&work.join(format!("spec{i}.train")), src);
        let codes: Vec<&str> = checked.diagnostics.iter().map(|d| d.code).collect();
        match expected_error {
            Some(code) => {
                if !codes.contains(&code) {
                    failures.push(format!("{line}: expected {code}, got {codes:?}"));
                }
                continue;
            }
            None if checked.error_count() > 0 => {
                failures
                    .push(format!("{line}: {:?}", checked.diagnostics.iter().map(|d| &d.message).collect::<Vec<_>>()));
                continue;
            }
            None => {}
        }
        let exe = work.join(locomotive::exe_name(&format!("spec{i}")));
        if let Err(e) = locomotive::build_executable(&checked, locomotive::OptLevel::Debug, &work.join("obj"), &exe) {
            failures.push(format!("{line}: build failed: {e}"));
            continue;
        }
        let out = Command::new(&exe).output().unwrap();
        if !out.status.success() {
            failures.push(format!(
                "{line}: exited with {:?}: {}",
                out.status.code(),
                String::from_utf8_lossy(&out.stderr)
            ));
        }
    }
    let _ = std::fs::remove_dir_all(&work);
    assert!(
        failures.is_empty(),
        "{} of {} documentation examples failed:\n{}",
        failures.len(),
        all.len(),
        failures.join("\n")
    );
}
