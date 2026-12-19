use std::{fs, path::Path, process::Command};

fn project(name: &str, ticket: &str) -> std::path::PathBuf {
    let root = std::env::temp_dir().join(format!("train ticket {name} {}", std::process::id()));
    let _ = fs::remove_dir_all(&root);
    fs::create_dir_all(root.join("src")).unwrap();
    fs::create_dir_all(root.join("tests")).unwrap();
    fs::write(root.join("manifest.freight"), "freight { name: \"tickets\", version: \"0.1.0\" }").unwrap();
    fs::write(root.join("src/main.train"), "depart { say(\"hi\"); }\n").unwrap();
    fs::write(root.join("tests/cases.ticket"), ticket).unwrap();
    root
}

fn train(root: &Path, args: &[&str]) -> (bool, String) {
    let out = Command::new(env!("CARGO_BIN_EXE_train")).current_dir(root).arg("test").args(args).output().unwrap();
    (out.status.success(), String::from_utf8_lossy(&out.stderr).replace("\r\n", "\n"))
}

const CASES: &str = "fn helper() -> i32 { 2 }
fn test_adds() { assert(helper() + 1 == 3); }
fn test_breaks() { assert(helper() == 5); }
fn test_hangs() { loop {} }
fn test_with_arg(x: i32) { assert(x == x); }
depart { assert(false); }
";

#[test]
fn named_tests_run_separately_and_replace_depart() {
    let root = project("named", CASES);
    let (ok, err) = train(&root, &["--timeout", "2"]);
    assert!(!ok, "{err}");
    assert!(err.contains("tests/cases.ticket::test_adds ... punched"), "{err}");
    assert!(err.contains("tests/cases.ticket::test_breaks ... REJECTED"), "{err}");
    assert!(err.contains("tests/cases.ticket::test_hangs ... REJECTED: timed out after 2s"), "{err}");
    // Functions with parameters are not tests; `depart` is replaced, not run.
    assert!(!err.contains("test_with_arg"), "{err}");
    assert!(err.contains("result: 1 passed, 2 failed"), "{err}");
    fs::remove_dir_all(root).unwrap();
}

#[test]
fn filters_select_tests_by_substring() {
    let root = project("filter", CASES);
    let (ok, err) = train(&root, &["adds"]);
    assert!(ok, "{err}");
    assert!(err.contains("result: 1 passed, 0 failed, 2 filtered out"), "{err}");
    fs::remove_dir_all(root).unwrap();
}

#[test]
fn tickets_without_named_tests_run_depart() {
    let root = project("depart", "depart { assert(1 + 1 == 2); }\n");
    let (ok, err) = train(&root, &[]);
    assert!(ok, "{err}");
    assert!(err.contains("ticket tests/cases.ticket ... punched"), "{err}");
    let (ok, err) = train(&root, &["--timeout", "0"]);
    assert!(!ok && err.contains("--timeout must be a positive"), "{err}");
    fs::remove_dir_all(root).unwrap();
}
