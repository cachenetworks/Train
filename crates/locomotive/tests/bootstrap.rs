use std::io::Write;
use std::path::{Path, PathBuf};
use std::process::{Command, Output, Stdio};

fn build(root: &Path, work: &Path, source: &str, name: &str) -> PathBuf {
    let exe = work.join(locomotive::exe_name(name));
    let status = Command::new(env!("CARGO_BIN_EXE_trainc"))
        .current_dir(work)
        .arg(root.join(source))
        .arg("--release")
        .arg("-o")
        .arg(&exe)
        .status()
        .unwrap();
    assert!(status.success());
    exe
}

fn run(exe: &Path, input: &[u8]) -> Output {
    let mut child =
        Command::new(exe).stdin(Stdio::piped()).stdout(Stdio::piped()).stderr(Stdio::piped()).spawn().unwrap();
    child.stdin.take().unwrap().write_all(input).unwrap();
    child.wait_with_output().unwrap()
}

#[test]
fn train_compiler_matches_native_and_rejects_before_execution() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../..").canonicalize().unwrap();
    let work = locomotive::private_temp_dir("bootstrap").unwrap();
    let stage = build(&root, &work, "bootstrap/main.train", "stage1");
    for name in ["math", "overflow", "zero"] {
        let file = format!("tests/bootstrap/{name}.train");
        let native = build(&root, &work, &file, name);
        let reference = run(&native, b"");
        let actual = run(&stage, &std::fs::read(root.join(file)).unwrap());
        assert_eq!(actual.status.code(), Some(if name == "math" { 0 } else { 101 }));
        assert_eq!(actual.status.code(), reference.status.code());
        assert_eq!(actual.stdout, reference.stdout);
        if name == "math" {
            assert_eq!(String::from_utf8(actual.stdout).unwrap().replace("\r\n", "\n"), "14\n6\n4\n-3\n7\n");
        }
    }
    for (src, message) in [
        ("depart { say(99); say(1+); }", "expected integer"),
        ("depart { let a = a; }", "undefined local"),
        ("depart { say(9223372036854775808); }", "integer out of range"),
        ("depart {} junk", "unexpected trailing"),
        ("depart { say(1) }", "syntax error"),
        ("depart { let abc = 1; }", "syntax error"),
        ("depart { say(----------------------------------------------------1); }", "expression nesting limit"),
    ] {
        let result = run(&stage, src.as_bytes());
        assert_eq!(result.status.code(), Some(101), "{src}");
        let out = String::from_utf8(result.stdout).unwrap();
        assert!(out.starts_with(message), "{src}: {out}");
    }
    std::fs::remove_dir_all(work).unwrap();
}

// Compile the same Train functions with an independent unit-test entry point.
#[test]
fn train_precedence_and_postfix_words() {
    let work = locomotive::private_temp_dir("bootstrap-unit").unwrap();
    let (definitions, _) = include_str!("../../../bootstrap/main.train").rsplit_once("depart {").unwrap();
    let entry = r#"depart {
        assert(precedence(')' as i32) == -1);
        assert(precedence('+' as i32) < precedence('*' as i32));
        assert(precedence('%' as i32) == precedence('/' as i32));
        let words: Vec<i64> = Vec.new();
        let mut c = Compiler { ch: read_byte(), pos: 0, code: words, defined: [false; 26] };
        c.expr(0, 0);
        assert(c.code.len() == 8);
        assert(c.code[0] == 0 && c.code[1] == 2);
        assert(c.code[2] == 0 && c.code[3] == 3);
        assert(c.code[4] == 0 && c.code[5] == 4);
        assert(c.code[6] == ('*' as i64));
        assert(c.code[7] == ('+' as i64));
    }"#;
    std::fs::write(work.join("unit.train"), format!("{definitions}{entry}")).unwrap();
    let exe = build(&work, &work, "unit.train", "unit");
    assert!(run(&exe, b"2+3*4").status.success());
    let too_long = run(&exe, &[b' '; 4097]);
    assert!(too_long.stdout.starts_with(b"source exceeds 4096 bytes"));
    std::fs::remove_dir_all(work).unwrap();
}

#[test]
fn self_hosting_sources_typecheck_with_the_seed() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../..");
    for source in ["bootstrap/self/compiler.train", "tests/bootstrap/self/main.train"] {
        let status = Command::new(env!("CARGO_BIN_EXE_trainc")).arg("--check").arg(root.join(source)).status().unwrap();
        assert!(status.success(), "{source}");
    }
}

#[cfg(all(target_os = "linux", target_arch = "x86_64"))]
#[test]
fn self_hosting_fixed_point_and_native_parity() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../..");
    let status = Command::new("python3")
        .current_dir(root)
        .args(["-B", "bootstrap/self/verify.py", env!("CARGO_BIN_EXE_trainc")])
        .status()
        .unwrap();
    assert!(status.success());
}
