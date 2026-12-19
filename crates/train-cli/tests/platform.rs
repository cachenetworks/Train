use std::io::Write;
use std::process::{Command, Stdio};

fn session(input: &str) -> (String, String) {
    let mut child = Command::new(env!("CARGO_BIN_EXE_train"))
        .arg("repl")
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .unwrap();
    child.stdin.take().unwrap().write_all(input.as_bytes()).unwrap();
    let out = child.wait_with_output().unwrap();
    assert!(out.status.success());
    let text = |b: &[u8]| String::from_utf8_lossy(b).replace("\r\n", "\n");
    (text(&out.stdout), text(&out.stderr))
}

#[test]
fn evaluates_expressions_items_and_statements() {
    let (out, err) = session("let x = 20\nx + 22\nfn sq(n: i64) -> i64 {\n    n * n\n}\nsq(x)\nsay(\"hi {x}\")\n");
    assert_eq!(out, "42\n400\nhi 20\n", "{err}");
}

#[test]
fn rejected_input_is_forgotten() {
    let (out, err) = session("let y: i32 = true\nlet y = 5\ny\n:reset\ny\n");
    assert!(err.contains("T0021"), "{err}");
    assert!(err.contains("T0020"), "{err}");
    assert_eq!(out, "5\n");
}
