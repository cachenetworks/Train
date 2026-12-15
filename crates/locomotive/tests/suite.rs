//! File-driven end-to-end tests over `tests/` at the repository root.
//!
//! A case is either `X.train` or a directory `X/` holding `main.train` plus
//! the `.carriage` modules it boards.
//!
//! - `run-pass/X.train`: must compile, run, exit 0 and print exactly `X.out`.
//! - `run-fail/X.train`: first line `// panic: <text>`; must compile, exit
//!   with code 101 and print `train: panic: <text>...` to stderr.
//! - `compile-fail/X.train`: first line `// error: T0001 T0002 ...`; must
//!   fail to compile with exactly those diagnostic codes, in that order.
//!
//! Every case is built with both the debug and release profiles.

use std::path::{Path, PathBuf};
use std::process::Command;

use locomotive::OptLevel;

fn root() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests")
}

fn cases(dir: &str) -> Vec<PathBuf> {
    let mut v: Vec<_> = std::fs::read_dir(root().join(dir))
        .unwrap()
        .flatten()
        .map(|e| e.path())
        // A directory case is a multi-module program whose entry is `main.train`.
        .map(|p| if p.is_dir() { p.join("main.train") } else { p })
        .filter(|p| p.is_file() && p.extension().is_some_and(|e| e == "train"))
        .collect();
    v.sort();
    assert!(!v.is_empty(), "no cases in {dir}");
    v
}

fn header(path: &Path, key: &str) -> String {
    let text = std::fs::read_to_string(path).unwrap();
    let first = text.lines().next().unwrap_or_default();
    first
        .strip_prefix(&format!("// {key}:"))
        .unwrap_or_else(|| panic!("{} must start with `// {key}:`", path.display()))
        .trim()
        .to_string()
}

fn build_and_run(path: &Path, opt: OptLevel) -> std::process::Output {
    let checked = locomotive::check_file(path).unwrap();
    assert_eq!(checked.error_count(), 0, "{}:\n{}", path.display(), checked.render(plain()));
    let tag = if opt == OptLevel::Release { "release" } else { "debug" };
    let work = std::env::temp_dir().join(format!("train-suite-{}-{tag}", std::process::id()));
    let stem = path.file_stem().unwrap().to_string_lossy();
    let exe = work.join(locomotive::exe_name(&format!("{stem}-{tag}")));
    locomotive::build_executable(&checked, opt, &work.join(format!("obj-{stem}")), &exe).unwrap();
    Command::new(&exe).output().unwrap()
}

fn plain() -> locomotive::ReportOptions {
    locomotive::ReportOptions {
        format: locomotive::MessageFormat::Human,
        style: train_diagnostics::Style::Professional,
        color: false,
    }
}

fn normalize(bytes: &[u8]) -> String {
    String::from_utf8_lossy(bytes).replace("\r\n", "\n")
}

#[test]
fn run_pass() {
    for case in cases("run-pass") {
        let expected = std::fs::read_to_string(case.with_extension("out")).unwrap().replace("\r\n", "\n");
        for opt in [OptLevel::Debug, OptLevel::Release] {
            let out = build_and_run(&case, opt);
            assert!(out.status.success(), "{} ({opt:?}) failed: {}", case.display(), normalize(&out.stderr));
            assert_eq!(normalize(&out.stdout), expected, "{} ({opt:?})", case.display());
        }
    }
}

#[test]
fn run_fail() {
    for case in cases("run-fail") {
        let want = header(&case, "panic");
        for opt in [OptLevel::Debug, OptLevel::Release] {
            let out = build_and_run(&case, opt);
            assert_eq!(out.status.code(), Some(101), "{} ({opt:?})", case.display());
            let stderr = normalize(&out.stderr);
            assert!(
                stderr.starts_with(&format!("train: panic: {want}")),
                "{} ({opt:?}): stderr was {stderr:?}",
                case.display()
            );
        }
    }
}

#[test]
fn compile_fail() {
    for case in cases("compile-fail") {
        let want: Vec<String> = header(&case, "error").split_whitespace().map(String::from).collect();
        let checked = locomotive::check_file(&case).unwrap();
        let got: Vec<String> = checked.diagnostics.iter().map(|d| d.code.to_string()).collect();
        assert_eq!(got, want, "{}:\n{}", case.display(), checked.render(plain()));
    }
}
