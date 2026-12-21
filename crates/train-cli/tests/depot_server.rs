//! Runs the registry server's own tests (scripts/depot_test.py): accounts,
//! tokens, publishing rules, yanking, owners, search and the website.
use std::path::PathBuf;
use std::process::Command;

#[test]
fn depot_server_and_website_tests_pass() {
    let python = ["python3", "python"].into_iter().find(|p| {
        Command::new(p).arg("--version").output().is_ok_and(|o| {
            o.status.success()
                && format!("{}{}", String::from_utf8_lossy(&o.stdout), String::from_utf8_lossy(&o.stderr))
                    .starts_with("Python 3")
        })
    });
    let Some(python) = python else {
        println!("skipped: no Python 3");
        return;
    };
    let script = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../scripts/depot_test.py");
    let out = Command::new(python).arg("-B").arg(script).output().unwrap();
    assert!(
        out.status.success(),
        "{}{}",
        String::from_utf8_lossy(&out.stdout),
        String::from_utf8_lossy(&out.stderr)
    );
}
