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
//! Every case is built with both the debug and release profiles, and with
//! both code generation backends (AST and TIR), which must agree.

use std::path::{Path, PathBuf};
use std::process::Command;

use locomotive::OptLevel;
use train_codegen::Backend;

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

const BACKENDS: [Backend; 2] = [Backend::Ast, Backend::Tir];

fn build_and_run(path: &Path, opt: OptLevel, backend: Backend) -> std::process::Output {
    let checked = locomotive::check_file(path).unwrap();
    assert_eq!(checked.error_count(), 0, "{}:\n{}", path.display(), checked.render(plain()));
    let tag = format!("{}-{backend:?}", if opt == OptLevel::Release { "release" } else { "debug" });
    let work = std::env::temp_dir().join(format!("train-suite-{}-{tag}", std::process::id()));
    let stem = path.file_stem().unwrap().to_string_lossy();
    let exe = work.join(locomotive::exe_name(&format!("{stem}-{tag}")));
    let obj_dir = work.join(format!("obj-{stem}-{tag}"));
    locomotive::build_executable_backend(&checked, opt, None, false, backend, &obj_dir, &exe).unwrap();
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
            for backend in BACKENDS {
                let out = build_and_run(&case, opt, backend);
                let what = format!("{} ({opt:?}, {backend:?})", case.display());
                assert!(out.status.success(), "{what} failed: {}", normalize(&out.stderr));
                assert_eq!(normalize(&out.stdout), expected, "{what}");
            }
        }
    }
}

#[test]
fn run_fail() {
    for case in cases("run-fail") {
        let want = header(&case, "panic");
        for opt in [OptLevel::Debug, OptLevel::Release] {
            for backend in BACKENDS {
                let out = build_and_run(&case, opt, backend);
                let what = format!("{} ({opt:?}, {backend:?})", case.display());
                assert_eq!(out.status.code(), Some(101), "{what}");
                let stderr = normalize(&out.stderr);
                assert!(stderr.starts_with(&format!("train: panic: {want}")), "{what}: stderr was {stderr:?}");
            }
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

/// Exercise both debug formats and the non-debug path.
#[test]
fn debug_info_for_elf_objects() {
    let path = root().join("run-pass/hello.train");
    let checked = locomotive::check_file(&path).unwrap();
    let plain =
        locomotive::emit_object_with(&checked, OptLevel::Debug, Some("x86_64-unknown-linux-gnu"), false).unwrap();
    let debug =
        locomotive::emit_object_with(&checked, OptLevel::Debug, Some("x86_64-unknown-linux-gnu"), true).unwrap();
    let has = |obj: &[u8], name: &[u8]| obj.windows(name.len()).any(|w| w == name);
    assert!(!has(&plain, b".debug_line"));
    assert!(has(&debug, b".debug_line") && has(&debug, b".debug_info"));
    assert!(has(&debug, b".debug_loc"));
    // Cranelift cannot emit the page relocations for ARM64 COFF.
    let arm =
        locomotive::emit_object_with(&checked, OptLevel::Debug, Some("aarch64-pc-windows-msvc"), true).unwrap_err();
    assert!(format!("{arm:?}").contains("unsupported target"));
    for (target, section) in [
        ("aarch64-unknown-linux-gnu", ".debug_info"),
        ("x86_64-pc-windows-msvc", ".debug$S"),
        ("x86_64-apple-darwin", "__debug_line"),
        ("aarch64-apple-darwin", "__debug_info"),
    ] {
        let obj = locomotive::emit_object_with(&checked, OptLevel::Debug, Some(target), true).unwrap();
        assert!(has(&obj, section.as_bytes()));
        assert!(has(&obj, b"hello.train"));
        if target.contains("windows") {
            assert!(has(&obj, b"depart\0"));
            // S_LOCAL, signed 64-bit primitive type, flags, name.
            assert!(has(&obj, b"\x3e\x11\x76\0\0\0\0\0a\0"));
        }
    }
}

/// Objects for every supported target start with the right file magic.
#[test]
fn cross_targets_produce_objects() {
    let path = root().join("run-pass/arrays.train");
    let checked = locomotive::check_file(&path).unwrap();
    for target in train_codegen::SUPPORTED_TARGETS {
        let obj = locomotive::emit_object_for(&checked, OptLevel::Release, Some(target)).unwrap();
        let ok = if target.contains("linux") {
            obj.starts_with(b"\x7fELF")
        } else if target.contains("apple") {
            obj.starts_with(&[0xcf, 0xfa, 0xed, 0xfe])
        } else {
            obj.starts_with(&[0x64, 0x86])
        };
        assert!(ok, "{target}: unexpected object header");
    }
    assert!(locomotive::emit_object_for(&checked, OptLevel::Debug, Some("riscv64gc-unknown-linux-gnu")).is_err());
}

/// Every program that compiles also lowers to valid TIR.
#[test]
fn tir_builds_and_validates_for_every_program() {
    for dir in ["run-pass", "run-fail"] {
        for path in cases(dir) {
            let checked = locomotive::check_file(&path).unwrap();
            assert_eq!(checked.error_count(), 0, "{}", path.display());
            let tir = locomotive::build_tir(&checked).unwrap_or_else(|e| panic!("{}: {e}", path.display()));
            assert!(!train_tir::print(&tir).is_empty());
        }
    }
}
