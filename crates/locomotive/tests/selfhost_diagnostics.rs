//! Diagnostics of `trainself` against `trainc`, byte for byte.
//!
//! Every case of `tests/compile-fail` (single files, and directories with a
//! `main.train`) is checked by both compilers: `trainc --check --style
//! professional --color never` and `trainself --check`. The whole standard
//! error text (headers, locations, source snippets, carets, labels, notes and
//! help) and the exit status must be identical; only the absolute path of the
//! repository is removed from both before comparing.
//!
//! `ALLOWED` lists the cases that are known to differ, each with the reason.
//! The test fails when a case outside the list differs, and also when a
//! listed case no longer differs (so the list can only shrink).
//!
//! `trainself` is built from the IR seeds in `selfhost/seed` with clang, as
//! in `selfhost_trainself.rs`. Without clang the test prints a notice and
//! passes without checking.
use std::path::{Path, PathBuf};
use std::process::Command;

/// Cases whose output is known to differ from trainc's, and why.
const ALLOWED: &[(&str, &str)] = &[
    (
        "railway_unknown.train",
        "trainc adds the notes `available: ...` and `Railway directory: ...`; they need a directory listing, and \
         trainself is linked without the file-system shims (selfhost/rt/fs.ll)",
    ),
    (
        "task_break_live.train",
        "T0087: the reason after the colon comes from trainc's control-flow graph of the lowered body (`return with \
         unjoined tasks`); the self-hosted analysis walks the syntax tree and names the `break` itself",
    ),
    (
        "task_loop_carry.train",
        "T0087: same cause; trainc reaches the end of the handle's storage first (`duplicated, missing or overwritten \
         live task handle`), the self-hosted analysis reports the loop's back edge",
    ),
    (
        "tasks_closure_loop.train",
        "T0087: same cause as task_loop_carry (the reason text follows trainc's control-flow graph)",
    ),
    (
        "tasks_closure_argument.train",
        "T0087 inside a closure value: trainc names the closure by its parser expression number (`main.@closure8`), \
         gives the reason from the lowered closure body and points at the closure; the self-hosted analysis reports \
         `a closure in depart` at the enclosing body",
    ),
    ("tasks_closure_leak.train", "T0087 inside a closure value: same cause as tasks_closure_argument"),
    ("tasks_closure_value.train", "T0087 inside a closure value: same cause as tasks_closure_argument"),
];

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..").canonicalize().unwrap()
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

/// Link `trainself` from the seeds into `home`.
fn build_trainself(clang: &Path, root: &Path, home: &Path) -> PathBuf {
    let rt = root.join("selfhost/rt");
    let seed = root.join("selfhost/seed");
    std::fs::create_dir_all(home).unwrap();
    let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
    let trainself = home.join(locomotive::exe_name("trainself"));
    let mut link = Command::new(clang);
    link.args(["-O1", "-Wno-override-module"]).arg(seed.join("trainself.ll")).arg(seed.join("rt.ll"));
    for name in ["arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", platform] {
        link.arg(rt.join(name));
    }
    link.arg("-o").arg(&trainself);
    if cfg!(windows) {
        link.arg("-Wl,/STACK:268435456");
    }
    let linked = link.output().unwrap();
    assert!(linked.status.success(), "clang rejected the seed: {}", String::from_utf8_lossy(&linked.stderr));
    trainself
}

/// Every compile-fail case: its name and its entry file.
fn cases(root: &Path) -> Vec<(String, PathBuf)> {
    let mut out = Vec::new();
    for entry in std::fs::read_dir(root.join("tests/compile-fail")).unwrap() {
        let path = entry.unwrap().path();
        let name = path.file_name().unwrap().to_string_lossy().to_string();
        if path.is_dir() {
            let main = path.join("main.train");
            if main.is_file() {
                out.push((name, main));
            }
        } else if name.ends_with(".train") {
            out.push((name, path));
        }
    }
    out.sort();
    out
}

/// Standard error and exit status, with the repository's path removed.
fn shown(out: &std::process::Output, root: &Path) -> String {
    let text = String::from_utf8_lossy(&out.stderr).replace("\r\n", "\n");
    let native = format!("{}{}", root.display(), std::path::MAIN_SEPARATOR);
    let slashed = native.replace('\\', "/");
    format!("{}exit {:?}\n", text.replace(&native, "").replace(&slashed, ""), out.status.code())
}

#[test]
fn trainself_prints_the_diagnostics_trainc_prints() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let root = repo();
    let home = std::env::temp_dir().join(format!("trainself-diagnostics-{}", std::process::id()));
    let trainself = build_trainself(&clang, &root, &home);
    let trainc = env!("CARGO_BIN_EXE_trainc");

    let mut same = 0;
    let mut differing: Vec<String> = Vec::new();
    let mut problems: Vec<String> = Vec::new();
    let all = cases(&root);
    for (name, file) in &all {
        let reference = Command::new(trainc)
            .args(["--check", "--style", "professional", "--color", "never"])
            .arg(file)
            .env("TRAIN_CORE", root.join("core"))
            .env("TRAIN_RAILWAY", root.join("railway"))
            .output()
            .unwrap();
        let ours = Command::new(&trainself)
            .arg("--check")
            .arg(file)
            .env("TRAIN_CORE", root.join("core"))
            .env("TRAIN_RAILWAY", root.join("railway"))
            .output()
            .unwrap();
        let want = shown(&reference, &root);
        let got = shown(&ours, &root);
        let allowed = ALLOWED.iter().any(|(n, _)| n == name);
        if want == got {
            same += 1;
            if allowed {
                problems
                    .push(format!("{name}: is in ALLOWED but its output is identical now; remove it from the list"));
            }
        } else {
            differing.push(name.clone());
            if !allowed {
                problems.push(format!("{name}: output differs\n--- trainc\n{want}--- trainself\n{got}"));
            }
        }
    }
    for (name, _) in ALLOWED {
        if !all.iter().any(|(n, _)| n == name) {
            problems.push(format!("{name}: is in ALLOWED but is not a compile-fail case"));
        }
    }
    println!("diagnostics: {same} of {} compile-fail cases identical to trainc", all.len());
    for name in &differing {
        let reason = ALLOWED.iter().find(|(n, _)| n == name).map_or("NOT ALLOWED", |(_, r)| r);
        println!("  differs: {name} ({reason})");
    }
    let _ = std::fs::remove_dir_all(&home);
    assert!(problems.is_empty(), "{}", problems.join("\n"));
}
