//! Code in the core library (D-095, RFC 0004): `tests/core/<name>/` is a core
//! library directory (`core.toml`, `prelude.carriage`) that also holds
//! `run-pass`, `run-fail` and `compile-fail` directories with the conventions
//! of `tests/` (see `suite.rs`). Every case in them is compiled with
//! `--core tests/core/<name>`.
//!
//! - `methods` is a core library with functions, private types, methods on
//!   its own types and on `String`, and uses of the raw primitives;
//! - `broken` holds what a core library cannot contain.
//!
//! Each case is checked three ways, like `modes.rs`:
//!
//! - `trainc` as a library: expected diagnostic codes, or the expected output
//!   or panic in both profiles and through both back ends;
//! - `trainc` and `trainself` as programs: the rendered diagnostics of every
//!   compile-fail case must be byte-identical;
//! - `trainself` builds and runs every run-pass and run-fail case: same
//!   output, exit status and panic message. Run-pass cases run with
//!   `TRAIN_STATS` and must leave no string, vector, box or raw block.
//!
//! The tests at the end check that core code nothing uses is not compiled
//! into a program, by either compiler.
//!
//! `trainself` is built from the IR seeds with clang. Without clang its parts
//! print a notice and are skipped.

use std::path::{Path, PathBuf};
use std::process::Command;

use locomotive::{LibraryOptions, OptLevel};
use train_codegen::Backend;

const CORES: [&str; 2] = ["methods", "broken"];

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..").canonicalize().unwrap()
}

fn core_dir(core: &str) -> PathBuf {
    repo().join("tests/core").join(core)
}

fn options(core: &str) -> LibraryOptions {
    LibraryOptions { core: Some(core_dir(core)), ..LibraryOptions::default() }
}

/// The cases of `tests/core/<core>/<kind>`: files, or directories with a `main.train`.
fn cases(core: &str, kind: &str) -> Vec<PathBuf> {
    let Ok(entries) = std::fs::read_dir(core_dir(core).join(kind)) else { return Vec::new() };
    let mut v: Vec<_> = entries
        .flatten()
        .map(|e| e.path())
        .map(|p| if p.is_dir() { p.join("main.train") } else { p })
        .filter(|p| p.is_file() && p.extension().is_some_and(|e| e == "train"))
        .collect();
    v.sort();
    v
}

/// A name for the case's build products: a directory case is named after its directory.
fn case_name(case: &Path) -> String {
    let stem = case.file_stem().unwrap().to_string_lossy().to_string();
    if stem != "main" {
        return stem;
    }
    case.parent().and_then(Path::file_name).unwrap().to_string_lossy().to_string()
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

fn build_and_run(case: &Path, core: &str, opt: OptLevel, backend: Backend, work: &Path) -> std::process::Output {
    let checked = locomotive::check_file_in(case, &options(core)).unwrap();
    assert_eq!(checked.error_count(), 0, "{}:\n{}", case.display(), checked.render(plain()));
    let tag = format!("{}-{backend:?}", if opt == OptLevel::Release { "release" } else { "debug" });
    let name = case_name(case);
    let exe = work.join(locomotive::exe_name(&format!("{core}-{name}-{tag}")));
    let obj_dir = work.join(format!("obj-{core}-{name}-{tag}"));
    locomotive::build_executable_backend(&checked, opt, None, false, backend, &obj_dir, &exe).unwrap();
    Command::new(&exe).output().unwrap()
}

#[test]
fn the_core_libraries_have_cases() {
    assert!(cases("methods", "run-pass").len() >= 4);
    assert!(!cases("methods", "run-fail").is_empty());
    assert!(!cases("methods", "compile-fail").is_empty());
    assert!(!cases("broken", "compile-fail").is_empty());
}

#[test]
fn trainc_runs_programs_that_use_core_code() {
    let work = locomotive::private_temp_dir("train-core").unwrap();
    for core in CORES {
        for case in cases(core, "run-pass") {
            let expected = expected_output(&case);
            for opt in [OptLevel::Debug, OptLevel::Release] {
                for backend in [Backend::Ast, Backend::Tir] {
                    let out = build_and_run(&case, core, opt, backend, &work);
                    let what = format!("{} ({opt:?}, {backend:?})", case.display());
                    assert!(out.status.success(), "{what} failed: {}", norm(&out.stderr));
                    assert_eq!(norm(&out.stdout), expected, "{what}");
                }
            }
        }
        for case in cases(core, "run-fail") {
            let want = header(&case, "panic");
            for opt in [OptLevel::Debug, OptLevel::Release] {
                for backend in [Backend::Ast, Backend::Tir] {
                    let out = build_and_run(&case, core, opt, backend, &work);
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

/// Two runs of one program hash differently, so nobody can prepare keys that collide.
#[test]
fn every_run_has_its_own_hashes() {
    let work = locomotive::private_temp_dir("train-secret").unwrap();
    let source = work.join("main.train");
    std::fs::write(
        &source,
        "board railway.hash;\ndepart { say(hash.mix(1)); say(hash.of_string(String.from(\"a\"))); }\n",
    )
    .unwrap();
    let checked = locomotive::check_file(&source).unwrap();
    assert_eq!(checked.error_count(), 0, "{}", checked.render(plain()));
    let exe = work.join(locomotive::exe_name("main"));
    locomotive::build_executable_backend(&checked, OptLevel::Debug, None, false, Backend::Tir, &work, &exe).unwrap();
    let run = || norm(&Command::new(&exe).output().unwrap().stdout);
    let (first, second) = (run(), run());
    assert!(first.lines().zip(second.lines()).all(|(a, b)| a != b), "{first}{second}");
    assert_eq!(first.lines().count(), 2);
    let _ = std::fs::remove_dir_all(&work);
}

#[test]
fn trainc_rejects_the_core_cases() {
    for core in CORES {
        for case in cases(core, "compile-fail") {
            let want: Vec<String> = header(&case, "error").split_whitespace().map(String::from).collect();
            let checked = locomotive::check_file_in(&case, &options(core)).unwrap();
            let got: Vec<String> = checked.diagnostics.iter().map(|d| d.code.to_string()).collect();
            assert_eq!(got, want, "{}:\n{}", case.display(), checked.render(plain()));
        }
    }
}

/// Core functions that nothing reaches are not lowered: the program that uses
/// no core method has no core function, and one that uses some has only what
/// they reach.
#[test]
fn trainc_compiles_only_the_core_code_a_program_reaches() {
    let functions = |case: &str| -> Vec<String> {
        let path = core_dir("methods").join("run-pass").join(case);
        let checked = locomotive::check_file_in(&path, &options("methods")).unwrap();
        assert_eq!(checked.error_count(), 0, "{}", checked.render(plain()));
        let tir = locomotive::build_tir(&checked).unwrap();
        tir.bodies.iter().map(|b| b.key.clone()).filter(|k| k.starts_with(train_types::PRELUDE_MODULE)).collect()
    };
    assert_eq!(functions("core_unused.train"), Vec::<String>::new());
    let mut used = functions("core_own_types.train");
    used.sort();
    let mut want = vec![
        "@prelude.Option.is_some<i64>",
        "@prelude.Option.is_some<String>",
        "@prelude.Option.or<i64>",
        "@prelude.Option.or<String>",
        "@prelude.Result.is_ok<u64, String>",
        "@prelude.Span.len",
        "@prelude.Span.of",
    ];
    want.sort();
    assert_eq!(used, want);
    let strings = functions("core_string_methods.train");
    assert!(strings.contains(&"@prelude.twice".to_string()), "{strings:?}");
    assert!(strings.contains(&"@prelude.Counter.bump".to_string()), "{strings:?}");
    assert!(strings.iter().all(|k| !k.contains("never_called")), "{strings:?}");
}

/// The real core library costs a program nothing it does not use either.
#[test]
fn the_shipped_core_adds_nothing_to_a_program_that_uses_none_of_it() {
    let path = repo().join("tests/run-pass/hello.train");
    let libs = LibraryOptions { core: Some(repo().join("core")), ..LibraryOptions::default() };
    let checked = locomotive::check_file_in(&path, &libs).unwrap();
    assert_eq!(checked.error_count(), 0, "{}", checked.render(plain()));
    let tir = locomotive::build_tir(&checked).unwrap();
    let core: Vec<&String> =
        tir.bodies.iter().map(|b| &b.key).filter(|k| k.starts_with(train_types::PRELUDE_MODULE)).collect();
    assert!(core.is_empty(), "{core:?}");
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
fn trainself_agrees_with_trainc_on_core_code() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let root = repo();
    let home = locomotive::private_temp_dir("train-core-self").unwrap();
    let trainself = build_trainself(&clang, &home);
    let trainc = env!("CARGO_BIN_EXE_trainc");
    let self_command = |core: &str| {
        let mut c = Command::new(&trainself);
        c.env("TRAIN_RAILWAY", root.join("railway")).env("TRAIN_CLANG", &clang);
        c.env_remove("TRAIN_RT").env_remove("TRAIN_CORE");
        c.arg("--core").arg(core_dir(core));
        c
    };
    let mut problems: Vec<String> = Vec::new();
    let (mut rejected, mut ran) = (0, 0);
    for core in CORES {
        for case in cases(core, "compile-fail") {
            let reference = Command::new(trainc)
                .args(["--check", "--style", "professional", "--color", "never", "--core"])
                .arg(core_dir(core))
                .arg(&case)
                .env("TRAIN_RAILWAY", root.join("railway"))
                .env_remove("TRAIN_CORE")
                .output()
                .unwrap();
            let ours = self_command(core).arg("--check").arg(&case).output().unwrap();
            let (want, got) = (shown(&reference, &root), shown(&ours, &root));
            if want != got {
                problems.push(format!("{}: output differs\n--- trainc\n{want}--- trainself\n{got}", case.display()));
            }
            rejected += 1;
        }
        for kind in ["run-pass", "run-fail"] {
            for case in cases(core, kind) {
                ran += 1;
                let exe = home.join(locomotive::exe_name(&format!("{core}-{}", case_name(&case))));
                let built = self_command(core).arg(&case).arg("-o").arg(&exe).output().unwrap();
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
    // Core code nothing reaches is not in the IR: no function of the core
    // library (`fn_0core.*`), no method of `String` (`mt_3_*`).
    let ir_of = |case: &str| -> String {
        let path = core_dir("methods").join("run-pass").join(case);
        let ir = home.join(format!("{}.ll", case_name(&path)));
        let out = self_command("methods").arg("--emit-ir").arg(&path).arg("-o").arg(&ir).output().unwrap();
        assert!(out.status.success(), "{}{}", norm(&out.stdout), norm(&out.stderr));
        std::fs::read_to_string(&ir).unwrap()
    };
    let unused = ir_of("core_unused.train");
    if unused.contains("0core.") || unused.contains("@mt_") {
        problems.push("core_unused.train: unused core code was emitted".to_string());
    }
    let strings = ir_of("core_string_methods.train");
    // Private helpers are now internal to their generated LLVM module;
    // the public String method retains its original callable linkage.
    for needed in ["define internal i64 @fn_0core.twice(", "define i64 @mt_3_shout(ptr %self)"] {
        if !strings.contains(needed) {
            problems.push(format!("core_string_methods.train: `{needed}` is missing from the IR"));
        }
    }
    if strings.contains("never_called") {
        problems.push("core_string_methods.train: `never_called` was emitted".to_string());
    }
    println!("core: {rejected} compile-fail cases identical to trainc, {ran} programs built and run by trainself");
    let _ = std::fs::remove_dir_all(&home);
    assert!(problems.is_empty(), "{}", problems.join("\n"));
}

/// The drivers that read no files (the stdin test drivers, the language
/// server's fallback) carry the core library inside the front end:
/// `selfhost/src/prelude.carriage` holds the bytes of `core/prelude.carriage`.
/// `scripts/embed_core.py` rewrites them.
#[test]
fn the_embedded_core_is_the_core_library() {
    let root = repo();
    let core = norm(&std::fs::read(root.join("core/prelude.carriage")).unwrap());
    let host = norm(&std::fs::read(root.join("selfhost/src/prelude.carriage")).unwrap());
    let open = "fn embedded() -> Vec<i64> {\n";
    let start = host.find(open).expect("`embedded` is declared") + open.len();
    let end = start + host[start..].find("\n}\n").expect("`embedded` ends");
    let body = &host[start..end];
    let embedded: Vec<u8> = body
        .lines()
        .map(str::trim)
        .filter(|line| line.starts_with(|c: char| c.is_ascii_digit()))
        .flat_map(|line| line.split(',').map(str::trim).filter(|n| !n.is_empty()).map(|n| n.parse().unwrap()))
        .collect();
    assert!(
        embedded == core.as_bytes(),
        "selfhost/src/prelude.carriage does not hold core/prelude.carriage: run scripts/embed_core.py, then scripts/trainself_bootstrap.py --update"
    );
}
