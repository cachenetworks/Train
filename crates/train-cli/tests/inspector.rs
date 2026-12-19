use std::{fs, path::Path, process::Command};

fn project(name: &str, main: &str) -> std::path::PathBuf {
    let root = std::env::temp_dir().join(format!("train inspector {name} {}", std::process::id()));
    let _ = fs::remove_dir_all(&root);
    fs::create_dir_all(root.join("src")).unwrap();
    fs::write(root.join("manifest.freight"), "freight { name: \"lints\", version: \"0.1.0\" }").unwrap();
    fs::write(root.join("src/main.train"), main).unwrap();
    root
}

fn train(root: &Path, args: &[&str]) -> (bool, String) {
    let out = Command::new(env!("CARGO_BIN_EXE_train")).current_dir(root).args(args).output().unwrap();
    (out.status.success(), String::from_utf8_lossy(&out.stderr).replace("\r\n", "\n"))
}

const MESSY: &str = "fn ready() -> bool { true }
depart {
    let mut count = 3;
    let spare = 1;
    if ready() == true { say(count); }
}
";

#[test]
fn lint_reports_and_strict_fails() {
    let root = project("lint", MESSY);
    let (ok, err) = train(&root, &["lint", "--color", "never"]);
    assert!(ok, "{err}");
    for code in ["L0001", "L0002", "L0005"] {
        assert!(err.contains(code), "missing {code}: {err}");
    }
    assert!(err.contains("Inspector found 3 issue(s); `train repair` can fix 3."), "{err}");
    let (ok, _) = train(&root, &["lint", "--strict"]);
    assert!(!ok);
    fs::remove_dir_all(root).unwrap();
}

#[test]
fn repair_applies_fixes_that_still_compile() {
    let root = project("repair", MESSY);
    let (ok, err) = train(&root, &["repair", "--dry-run"]);
    assert!(ok && err.contains("Would apply 3 repair(s) in 1 file(s)."), "{err}");
    assert_eq!(fs::read_to_string(root.join("src/main.train")).unwrap(), MESSY);

    let (ok, err) = train(&root, &["repair"]);
    assert!(ok, "{err}");
    let fixed = fs::read_to_string(root.join("src/main.train")).unwrap();
    assert_eq!(
        fixed,
        "fn ready() -> bool { true }
depart {
    let count = 3;
    let _spare = 1;
    if ready() { say(count); }
}
"
    );
    let (ok, err) = train(&root, &["lint", "--strict"]);
    assert!(ok, "{err}");
    let (ok, err) = train(&root, &["repair"]);
    assert!(ok && err.contains("Nothing to repair."), "{err}");
    fs::remove_dir_all(root).unwrap();
}

#[test]
fn repair_refuses_programs_with_errors() {
    let root = project("broken", "depart { let x: i32 = true; }\n");
    let (ok, err) = train(&root, &["repair"]);
    assert!(!ok && err.contains("nothing was changed"), "{err}");
    fs::remove_dir_all(root).unwrap();
}

#[test]
fn fmt_rewrites_and_check_reports() {
    let root = project("fmt", "// keep me\ndepart{let x=1+2;\nsay(x);}\n");
    let (ok, err) = train(&root, &["fmt", "--check"]);
    assert!(!ok && err.contains("would reformat src/main.train"), "{err}");
    let (ok, err) = train(&root, &["fmt"]);
    assert!(ok, "{err}");
    assert_eq!(
        fs::read_to_string(root.join("src/main.train")).unwrap(),
        "// keep me\ndepart {\n    let x = 1 + 2;\n    say(x);\n}\n"
    );
    let (ok, err) = train(&root, &["fmt", "--check"]);
    assert!(ok && err.contains("1 file(s) checked, 0 need formatting."), "{err}");
    fs::remove_dir_all(root).unwrap();
}
