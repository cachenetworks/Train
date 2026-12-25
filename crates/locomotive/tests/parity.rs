//! Differential parity harness: self-hosted compiler vs `trainc` on every
//! case in `tests/` (run-pass, run-fail, compile-fail). See D-051.
//!
//! The reference side is `trainc` itself (`check_file` diagnostics, and the
//! expected `.out` / `// panic:` / `// error:` data that `suite.rs` already
//! verifies against trainc). The self-hosted side is `trainself`, the compiler
//! written in Train, built once from the LLVM IR seeds in `selfhost/seed` with
//! clang (no Rust-built compiler and no C). `trainself --check` gives the
//! diagnostic codes and `trainself file -o exe` builds the program through
//! LLVM IR and the Train runtime. Each case is classified:
//!
//! - MATCH: same diagnostic codes (compile-fail) or same output and exit
//!   status (run-pass / run-fail, through LLVM IR, clang, run).
//! - MISMATCH: they differ. A real bug in the self-hosted compiler.
//! - UNSUPPORTED: no clang, or the self-host reported T0099.
//!
//! Default `cargo test` runs only the fast guard (`baseline_is_well_formed`).
//! The full run is `cargo test -p locomotive --test parity -- --ignored
//! --nocapture`. It writes `target/parity-report.json` and a summary table,
//! and fails if a case listed in `tests/parity-baseline.txt` stops matching or
//! any MISMATCH appears. `TRAIN_PARITY_UPDATE=1` rewrites the baseline from
//! the current MATCH set.

use std::collections::BTreeSet;
use std::path::{Path, PathBuf};
use std::process::Command;

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

fn baseline_path() -> PathBuf {
    repo().join("tests/parity-baseline.txt")
}

/// Case ids like `run-pass/hello` (directory cases use their directory name).
fn cases() -> Vec<(String, PathBuf)> {
    let mut v = Vec::new();
    for kind in ["run-pass", "run-fail", "compile-fail"] {
        let mut entries: Vec<_> = std::fs::read_dir(repo().join("tests").join(kind)).unwrap().flatten().collect();
        entries.sort_by_key(|e| e.path());
        for e in entries {
            let p = e.path();
            let (name, file) = if p.is_dir() {
                (p.file_name().unwrap().to_string_lossy().to_string(), p.join("main.train"))
            } else if p.extension().is_some_and(|x| x == "train") {
                (p.file_stem().unwrap().to_string_lossy().to_string(), p.clone())
            } else {
                continue;
            };
            if file.is_file() {
                v.push((format!("{kind}/{name}"), file));
            }
        }
    }
    v
}

fn baseline() -> BTreeSet<String> {
    std::fs::read_to_string(baseline_path())
        .unwrap_or_default()
        .lines()
        .map(str::trim)
        .filter(|l| !l.is_empty() && !l.starts_with('#'))
        .map(String::from)
        .collect()
}

/// Fast, always-on guard: every baseline entry names a real case.
#[test]
fn baseline_is_well_formed() {
    let ids: BTreeSet<String> = cases().into_iter().map(|(id, _)| id).collect();
    for b in baseline() {
        assert!(ids.contains(&b), "tests/parity-baseline.txt names unknown case `{b}`");
    }
}

#[derive(Clone, Debug, PartialEq)]
enum Class {
    Match,
    Mismatch(String),
    Unsupported(String),
}

impl Class {
    fn name(&self) -> &'static str {
        match self {
            Class::Match => "MATCH",
            Class::Mismatch(_) => "MISMATCH",
            Class::Unsupported(_) => "UNSUPPORTED",
        }
    }
    fn detail(&self) -> &str {
        match self {
            Class::Match => "",
            Class::Mismatch(d) | Class::Unsupported(d) => d,
        }
    }
}

/// `trainself`, the compiler written in Train, built once per run from the
/// LLVM IR seeds with clang and installed with its runtime, Railway and core
/// library beside it (the layout `scripts/trainself_bootstrap.py --install` produces).
struct Tools {
    trainself: PathBuf,
    clang: PathBuf,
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

/// `None` when clang or the seeds are missing.
fn tools(work: &Path) -> Option<Tools> {
    let clang = clang()?;
    let rt = repo().join("selfhost/rt");
    let seed = repo().join("selfhost/seed");
    if !seed.join("trainself.ll").is_file() {
        return None;
    }
    let home = work.join("train");
    std::fs::create_dir_all(home.join("rt")).unwrap();
    std::fs::create_dir_all(home.join("railway")).unwrap();
    let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
    // trainself lists the Railway directory for an unknown `board railway.*`.
    let fs_platform = if cfg!(windows) { "fs_windows.ll" } else { "fs_unix.ll" };
    for name in ["arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", fs_platform, platform] {
        std::fs::copy(rt.join(name), home.join("rt").join(name)).unwrap();
    }
    std::fs::copy(seed.join("rt.ll"), home.join("rt/rt.ll")).unwrap();
    copy_tree(&repo().join("railway"), &home.join("railway"));
    copy_tree(&repo().join("core"), &home.join("core"));
    let trainself = home.join(locomotive::exe_name("trainself"));
    let mut link = Command::new(&clang);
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
    Some(Tools { trainself, clang })
}

fn copy_tree(from: &Path, to: &Path) {
    std::fs::create_dir_all(to).unwrap();
    for entry in std::fs::read_dir(from).unwrap() {
        let path = entry.unwrap().path();
        let target = to.join(path.file_name().unwrap());
        if path.is_dir() {
            copy_tree(&path, &target);
        } else {
            std::fs::copy(&path, &target).unwrap();
        }
    }
}

/// Run `trainself` with `args`; its runtime and Railway are beside it.
fn run_driver(tools: &Tools, args: &[&std::ffi::OsStr]) -> Result<std::process::Output, String> {
    Command::new(&tools.trainself)
        .args(args)
        .env_remove("TRAIN_RAILWAY")
        .env_remove("TRAIN_CORE")
        .env_remove("TRAIN_RT")
        .env("TRAIN_CLANG", &tools.clang)
        .output()
        .map_err(|e| format!("cannot run {}: {e}", tools.trainself.display()))
}

fn codes(text: &str) -> Vec<String> {
    let mut v = Vec::new();
    for tok in text.split(|c: char| !c.is_ascii_alphanumeric()) {
        let b = tok.as_bytes();
        if b.len() == 5 && b[0] == b'T' && b[1..].iter().all(u8::is_ascii_digit) {
            v.push(tok.to_string());
        }
    }
    v
}

fn norm(b: &[u8]) -> String {
    String::from_utf8_lossy(b).replace("\r\n", "\n")
}

fn header(path: &Path, key: &str) -> String {
    let text = std::fs::read_to_string(path).unwrap();
    text.lines().next().and_then(|l| l.strip_prefix(&format!("// {key}:"))).unwrap_or_default().trim().to_string()
}

fn classify(id: &str, file: &Path, work: &Path, tools: Option<&Tools>) -> Class {
    let Some(tools) = tools else {
        return Class::Unsupported("clang or the trainself seeds are missing".into());
    };
    // Front end: trainc's diagnostic codes versus the self-host's.
    let reference = locomotive::check_file(file).unwrap();
    let want: Vec<String> = reference.diagnostics.iter().map(|d| d.code.to_string()).collect();
    let got = match run_driver(tools, &[std::ffi::OsStr::new("--check"), file.as_os_str()]) {
        Ok(o) => {
            // Diagnostics are on stderr in trainc's format, with source
            // lines; only the header lines (`error [T0021]: ...`) carry codes.
            let text = norm(&o.stderr);
            let found: Vec<String> = text
                .lines()
                .filter_map(|l| l.strip_prefix("error ["))
                .flat_map(|l| codes(&l[..l.len().min(5)]))
                .collect();
            if norm(&o.stdout).contains("T0099") || found.iter().any(|c| c == "T0099") {
                return Class::Unsupported("self-host reported T0099".into());
            }
            found
        }
        Err(e) => return Class::Unsupported(e),
    };
    if got != want {
        return Class::Mismatch(format!("diagnostics: trainc {want:?}, self-host {got:?}"));
    }
    if id.starts_with("compile-fail/") {
        return Class::Match;
    }
    let stem = id.replace('/', "_");
    let exe = work.join(locomotive::exe_name(&stem));
    let out = match run_driver(tools, &[file.as_os_str(), std::ffi::OsStr::new("-o"), exe.as_os_str()]) {
        Ok(o) => o,
        Err(e) => return Class::Unsupported(e),
    };
    let text = norm(&out.stdout);
    // Code generation rejections are rendered diagnostics on stderr.
    if text.contains("T0099") || norm(&out.stderr).contains("[T0099]") {
        return Class::Unsupported("self-host reported T0099".into());
    }
    if !out.status.success() {
        return Class::Mismatch(format!(
            "trainself could not build it: {} {}",
            text.lines().next().unwrap_or(""),
            norm(&out.stderr).lines().next().unwrap_or("")
        ));
    }
    let run = Command::new(&exe).output().unwrap();
    if id.starts_with("run-pass/") {
        let expected = norm(&std::fs::read(file.with_extension("out")).unwrap_or_default());
        if run.status.code() != Some(0) || norm(&run.stdout) != expected {
            return Class::Mismatch(format!("run output or exit differs (exit {:?})", run.status.code()));
        }
    } else {
        let want = header(file, "panic");
        let err = norm(&run.stderr);
        if run.status.code() != Some(101) || !err.starts_with(&format!("train: panic: {want}")) {
            return Class::Mismatch(format!("panic behaviour differs (exit {:?})", run.status.code()));
        }
    }
    Class::Match
}

fn json_str(s: &str) -> String {
    let mut o = String::from("\"");
    for c in s.chars() {
        match c {
            '"' => o.push_str("\\\""),
            '\\' => o.push_str("\\\\"),
            '\n' => o.push_str("\\n"),
            c if (c as u32) < 0x20 => o.push(' '),
            c => o.push(c),
        }
    }
    o + "\""
}

#[test]
#[ignore = "full parity run; see module docs"]
fn parity_full() {
    let work = locomotive::private_temp_dir("train-parity").unwrap();
    let tools = tools(&work);
    // Cases are independent (each builds its own executable), so they run on
    // several threads; the report keeps the order of `cases`.
    let cases = cases();
    let next = std::sync::atomic::AtomicUsize::new(0);
    let done = std::sync::Mutex::new(Vec::new());
    let workers = std::thread::available_parallelism().map_or(2, |n| n.get()).min(8);
    std::thread::scope(|scope| {
        for _ in 0..workers {
            scope.spawn(|| loop {
                let i = next.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
                let Some((id, file)) = cases.get(i) else { break };
                let class = classify(id, file, &work, tools.as_ref());
                done.lock().unwrap().push((i, class));
            });
        }
    });
    let mut done = done.into_inner().unwrap();
    done.sort_by_key(|(i, _)| *i);
    assert_eq!(done.len(), cases.len(), "every case is classified");
    let results: Vec<(String, Class)> = done.into_iter().map(|(i, c)| (cases[i].0.clone(), c)).collect();
    let count = |n: &str| results.iter().filter(|(_, c)| c.name() == n).count();
    let (m, x, u) = (count("MATCH"), count("MISMATCH"), count("UNSUPPORTED"));
    println!("{:<14} {:>5}", "class", "cases");
    println!(
        "{:<14} {m:>5}\n{:<14} {x:>5}\n{:<14} {u:>5}\n{:<14} {:>5}",
        "MATCH",
        "MISMATCH",
        "UNSUPPORTED",
        "total",
        results.len()
    );
    for kind in ["run-pass", "run-fail", "compile-fail"] {
        let n = |c: &str| results.iter().filter(|(id, k)| id.starts_with(kind) && k.name() == c).count();
        println!("  {kind:<13} match {} mismatch {} unsupported {}", n("MATCH"), n("MISMATCH"), n("UNSUPPORTED"));
    }
    for (id, c) in results.iter().filter(|(_, c)| matches!(c, Class::Mismatch(_))) {
        println!("MISMATCH {id}: {}", c.detail());
    }
    let rows: Vec<String> = results
        .iter()
        .map(|(id, c)| {
            format!("{{\"case\":{},\"class\":\"{}\",\"detail\":{}}}", json_str(id), c.name(), json_str(c.detail()))
        })
        .collect();
    let json = format!(
        "{{\"match\":{m},\"mismatch\":{x},\"unsupported\":{u},\"total\":{},\"cases\":[{}]}}\n",
        results.len(),
        rows.join(",")
    );
    let report = repo().join("target/parity-report.json");
    std::fs::create_dir_all(report.parent().unwrap()).unwrap();
    std::fs::write(&report, json).unwrap();
    let _ = std::fs::remove_dir_all(&work);

    let matching: BTreeSet<String> =
        results.iter().filter(|(_, c)| *c == Class::Match).map(|(id, _)| id.clone()).collect();
    if std::env::var("TRAIN_PARITY_UPDATE").is_ok() {
        let mut text = String::from("# Cases the self-hosted compiler must keep matching trainc (one per line).\n# Regenerate: TRAIN_PARITY_UPDATE=1 cargo test -p locomotive --test parity -- --ignored\n");
        for id in &matching {
            text.push_str(id);
            text.push('\n');
        }
        std::fs::write(baseline_path(), text).unwrap();
        return;
    }
    let regressed: Vec<_> = baseline().difference(&matching).cloned().collect();
    assert!(regressed.is_empty(), "baseline cases no longer MATCH: {regressed:?}");
    assert_eq!(x, 0, "{x} MISMATCH case(s); see target/parity-report.json");
}
