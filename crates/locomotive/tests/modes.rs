//! Cases that need a compiler switch (RFC 0004): `tests/modes/<switch>/`
//! holds `run-pass`, `run-fail` and `compile-fail` directories with the same
//! conventions as `tests/` (see `suite.rs`), and every case in it is compiled
//! with `--<switch>`: `--unstable-raw` (the raw storage primitives) and
//! `--no-core` (no core prelude).
//!
//! They live apart from `tests/run-pass` and friends because the other
//! harnesses compile those with no switches. Each case is checked three ways:
//!
//! - `trainc` as a library, like `suite.rs`: expected diagnostic codes, or the
//!   expected output or panic in both profiles and through both back ends;
//! - `trainc` and `trainself` as programs, like `selfhost_diagnostics.rs`: the
//!   rendered diagnostics of every compile-fail case must be byte-identical;
//! - `trainself` builds and runs every run-pass and run-fail case, like
//!   `parity.rs`: same output, exit status and panic message. Run-pass cases
//!   run with `TRAIN_STATS` and must leave no string, vector, box or raw block.
//!
//! `trainself` is built from the IR seeds with clang. Without clang the
//! second and third parts print a notice and are skipped.

use std::path::{Path, PathBuf};
use std::process::Command;

use locomotive::{LibraryOptions, OptLevel};
use train_codegen::Backend;

const MODES: [&str; 2] = ["unstable-raw", "no-core"];

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..").canonicalize().unwrap()
}

fn options(mode: &str) -> LibraryOptions {
    let mut libs = LibraryOptions { core: Some(repo().join("core")), ..LibraryOptions::default() };
    match mode {
        "unstable-raw" => libs.unstable_raw = true,
        "no-core" => libs.no_core = true,
        other => panic!("unknown mode `{other}`"),
    }
    libs
}

/// The cases of `tests/modes/<mode>/<kind>`: files, or directories with a `main.train`.
fn cases(mode: &str, kind: &str) -> Vec<PathBuf> {
    let dir = repo().join("tests/modes").join(mode).join(kind);
    let Ok(entries) = std::fs::read_dir(&dir) else { return Vec::new() };
    let mut v: Vec<_> = entries
        .flatten()
        .map(|e| e.path())
        .map(|p| if p.is_dir() { p.join("main.train") } else { p })
        .filter(|p| p.is_file() && p.extension().is_some_and(|e| e == "train"))
        .collect();
    v.sort();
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

fn plain() -> locomotive::ReportOptions {
    locomotive::ReportOptions {
        format: locomotive::MessageFormat::Human,
        style: train_diagnostics::Style::Professional,
        color: false,
    }
}

fn norm(bytes: &[u8]) -> String {
    String::from_utf8_lossy(bytes).replace("\r\n", "\n")
}

fn expected_output(case: &Path) -> String {
    std::fs::read_to_string(case.with_extension("out"))
        .unwrap_or_else(|_| panic!("{} has no .out file", case.display()))
        .replace("\r\n", "\n")
}

fn build_and_run(case: &Path, mode: &str, opt: OptLevel, backend: Backend, work: &Path) -> std::process::Output {
    let checked = locomotive::check_file_in(case, &options(mode)).unwrap();
    assert_eq!(checked.error_count(), 0, "{}:\n{}", case.display(), checked.render(plain()));
    let tag = format!("{}-{backend:?}", if opt == OptLevel::Release { "release" } else { "debug" });
    let stem = case.file_stem().unwrap().to_string_lossy();
    let exe = work.join(locomotive::exe_name(&format!("{mode}-{stem}-{tag}")));
    let obj_dir = work.join(format!("obj-{mode}-{stem}-{tag}"));
    locomotive::build_executable_backend(&checked, opt, None, false, backend, &obj_dir, &exe).unwrap();
    Command::new(&exe).output().unwrap()
}

#[test]
fn every_mode_has_cases() {
    for mode in MODES {
        assert!(!cases(mode, "run-pass").is_empty(), "no run-pass cases for --{mode}");
        assert!(!cases(mode, "compile-fail").is_empty(), "no compile-fail cases for --{mode}");
    }
}

#[test]
fn trainc_runs_the_mode_cases() {
    let work = locomotive::private_temp_dir("train-modes").unwrap();
    for mode in MODES {
        for case in cases(mode, "run-pass") {
            let expected = expected_output(&case);
            for opt in [OptLevel::Debug, OptLevel::Release] {
                for backend in [Backend::Ast, Backend::Tir] {
                    let out = build_and_run(&case, mode, opt, backend, &work);
                    let what = format!("{} ({opt:?}, {backend:?})", case.display());
                    assert!(out.status.success(), "{what} failed: {}", norm(&out.stderr));
                    assert_eq!(norm(&out.stdout), expected, "{what}");
                }
            }
        }
        for case in cases(mode, "run-fail") {
            let want = header(&case, "panic");
            for opt in [OptLevel::Debug, OptLevel::Release] {
                for backend in [Backend::Ast, Backend::Tir] {
                    let out = build_and_run(&case, mode, opt, backend, &work);
                    let what = format!("{} ({opt:?}, {backend:?})", case.display());
                    assert_eq!(out.status.code(), Some(101), "{what}");
                    let stderr = norm(&out.stderr);
                    assert!(stderr.starts_with(&format!("train: panic: {want}")), "{what}: stderr was {stderr:?}");
                }
            }
        }
    }
    let _ = std::fs::remove_dir_all(&work);
}

#[test]
fn trainc_rejects_the_mode_cases() {
    for mode in MODES {
        for case in cases(mode, "compile-fail") {
            let want: Vec<String> = header(&case, "error").split_whitespace().map(String::from).collect();
            let checked = locomotive::check_file_in(&case, &options(mode)).unwrap();
            let got: Vec<String> = checked.diagnostics.iter().map(|d| d.code.to_string()).collect();
            assert_eq!(got, want, "{}:\n{}", case.display(), checked.render(plain()));
        }
    }
}

/// `--unstable-raw` only adds a namespace that nothing else names: every
/// ordinary run-pass program still checks cleanly with it on.
#[test]
fn unstable_raw_does_not_change_ordinary_programs() {
    let raw = options("unstable-raw");
    let mut seen = 0;
    for entry in std::fs::read_dir(repo().join("tests/run-pass")).unwrap().flatten() {
        let path = entry.path();
        let path = if path.is_dir() { path.join("main.train") } else { path };
        if !path.is_file() || path.extension().is_none_or(|e| e != "train") {
            continue;
        }
        let checked = locomotive::check_file_in(&path, &raw).unwrap();
        assert_eq!(checked.error_count(), 0, "{}:\n{}", path.display(), checked.render(plain()));
        seen += 1;
    }
    assert!(seen > 40, "run-pass corpus not found");
}

/// `--no-core` does not look for the core library at all: a directory that
/// does not exist stops an ordinary build (`T0089`) and is ignored with the
/// switch. Returns the problems found with `compiler`.
fn no_core_ignores_core(compiler: &Path, missing: &Path, switches: &[&str]) -> Vec<String> {
    let mut problems = Vec::new();
    let case = repo().join("tests/modes/no-core/run-pass/nocore_plain.train");
    let run = |extra: &[&str]| {
        Command::new(compiler)
            .args(switches)
            .args(extra)
            .arg("--check")
            .arg(&case)
            .env("TRAIN_CORE", missing)
            .env("TRAIN_RAILWAY", repo().join("railway"))
            .output()
            .unwrap()
    };
    let plain = run(&[]);
    if plain.status.success() || !norm(&plain.stderr).contains("T0089") {
        problems.push(format!("a missing core directory was accepted: {}", norm(&plain.stderr)));
    }
    let without = run(&["--no-core"]);
    if !without.status.success() {
        problems.push(format!("--no-core still needed the core directory: {}", norm(&without.stderr)));
    }
    problems
}

#[test]
fn trainc_no_core_ignores_the_core_directory() {
    let missing = std::env::temp_dir().join(format!("train-no-such-core-{}", std::process::id()));
    let problems = no_core_ignores_core(
        Path::new(env!("CARGO_BIN_EXE_trainc")),
        &missing,
        &["--style", "professional", "--color", "never"],
    );
    assert!(problems.is_empty(), "{}", problems.join("\n"));
}

fn clang() -> Option<PathBuf> {
    if let Some(named) = std::env::var_os("TRAIN_CLANG") {
        return Some(PathBuf::from(named));
    }
    if Command::new("clang").arg("--version").output().is_ok_and(|o| o.status.success()) {
        return Some(PathBuf::from("clang"));
    }
    let installed = Path::new(r"C:\Program Files\LLVM\bin\clang.exe");
    installed.is_file().then(|| installed.to_path_buf())
}

/// `trainself` linked from the seeds into `home`, with its runtime beside it
/// (the layout `scripts/trainself_bootstrap.py --install` produces).
fn build_trainself(clang: &Path, home: &Path) -> PathBuf {
    let root = repo();
    let rt = root.join("selfhost/rt");
    let seed = root.join("selfhost/seed");
    std::fs::create_dir_all(home.join("rt")).unwrap();
    let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
    let fs_platform = if cfg!(windows) { "fs_windows.ll" } else { "fs_unix.ll" };
    for name in ["arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", fs_platform, platform] {
        std::fs::copy(rt.join(name), home.join("rt").join(name)).unwrap();
    }
    std::fs::copy(seed.join("rt.ll"), home.join("rt/rt.ll")).unwrap();
    let trainself = home.join(locomotive::exe_name("trainself"));
    let mut link = Command::new(clang);
    link.args(["-O1", "-Wno-override-module"]).arg(seed.join("trainself.ll"));
    for name in ["rt.ll", "arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", fs_platform, platform] {
        link.arg(home.join("rt").join(name));
    }
    link.arg("-o").arg(&trainself);
    if cfg!(windows) {
        link.arg("-Wl,/STACK:268435456");
    }
    let linked = link.output().unwrap();
    assert!(linked.status.success(), "clang rejected the seed: {}", String::from_utf8_lossy(&linked.stderr));
    trainself
}

/// Standard error and exit status, with the repository's path removed.
fn shown(out: &std::process::Output, root: &Path) -> String {
    let text = norm(&out.stderr);
    let native = format!("{}{}", root.display(), std::path::MAIN_SEPARATOR);
    let slashed = native.replace('\\', "/");
    format!("{}exit {:?}\n", text.replace(&native, "").replace(&slashed, ""), out.status.code())
}

#[test]
fn trainself_agrees_with_trainc_on_the_mode_cases() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let root = repo();
    let home = locomotive::private_temp_dir("train-modes-self").unwrap();
    let trainself = build_trainself(&clang, &home);
    let trainc = env!("CARGO_BIN_EXE_trainc");
    let self_command = || {
        let mut c = Command::new(&trainself);
        c.env("TRAIN_CORE", root.join("core")).env("TRAIN_RAILWAY", root.join("railway")).env("TRAIN_CLANG", &clang);
        c.env_remove("TRAIN_RT");
        c
    };
    let mut problems: Vec<String> = Vec::new();
    let (mut rejected, mut ran) = (0, 0);
    for mode in MODES {
        let switch = format!("--{mode}");
        for case in cases(mode, "compile-fail") {
            let reference = Command::new(trainc)
                .args(["--check", "--style", "professional", "--color", "never", &switch])
                .arg(&case)
                .env("TRAIN_CORE", root.join("core"))
                .env("TRAIN_RAILWAY", root.join("railway"))
                .output()
                .unwrap();
            let ours = self_command().args(["--check", &switch]).arg(&case).output().unwrap();
            let (want, got) = (shown(&reference, &root), shown(&ours, &root));
            if want != got {
                problems.push(format!("{}: output differs\n--- trainc\n{want}--- trainself\n{got}", case.display()));
            }
            rejected += 1;
        }
        for kind in ["run-pass", "run-fail"] {
            for case in cases(mode, kind) {
                ran += 1;
                let stem = case.file_stem().unwrap().to_string_lossy().to_string();
                let exe = home.join(locomotive::exe_name(&format!("{mode}-{stem}")));
                let built = self_command().arg(&switch).arg(&case).arg("-o").arg(&exe).output().unwrap();
                if !built.status.success() {
                    problems.push(format!(
                        "{}: trainself could not build it:\n{}{}",
                        case.display(),
                        norm(&built.stdout),
                        norm(&built.stderr)
                    ));
                    continue;
                }
                let run = Command::new(&exe).env("TRAIN_STATS", "1").output().unwrap();
                let stderr = norm(&run.stderr);
                if kind == "run-pass" {
                    if run.status.code() != Some(0) || norm(&run.stdout) != expected_output(&case) {
                        problems.push(format!(
                            "{}: output or exit differs (exit {:?})\n{}{stderr}",
                            case.display(),
                            run.status.code(),
                            norm(&run.stdout)
                        ));
                    }
                    if !stderr.contains("live strings=0 vecs=0 boxes=0") {
                        problems.push(format!("{}: leak: {stderr}", case.display()));
                    }
                } else {
                    let want = header(&case, "panic");
                    if run.status.code() != Some(101) || !stderr.starts_with(&format!("train: panic: {want}")) {
                        problems.push(format!(
                            "{}: panic differs (exit {:?}): {stderr}",
                            case.display(),
                            run.status.code()
                        ));
                    }
                }
            }
        }
    }
    let missing = home.join("no-such-core");
    problems.extend(no_core_ignores_core(&trainself, &missing, &[]));
    println!("modes: {rejected} compile-fail cases identical to trainc, {ran} programs built and run by trainself");
    let _ = std::fs::remove_dir_all(&home);
    assert!(problems.is_empty(), "{}", problems.join("\n"));
}
