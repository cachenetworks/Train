//! `trainlint`, the Inspector (linter) written in Train
//! (`selfhost/src/lint.carriage`, `selfhost/src/trainlint.train`), compared
//! with `train_lint`, the Rust linter it was ported from.
//!
//! `trainlint` is built by `trainself`, which is itself built from the LLVM IR
//! seeds with clang alone (see `selfhost_trainself.rs`). It then lints every
//! `.train` and `.carriage` file in the repository plus the inputs of the Rust
//! linter's own unit tests, and its diagnostics (code, message, span, help and
//! fix) must equal `train_lint`'s exactly, in the same order.
//!
//! A file is compared only when both parsers accept it and `trainlint` does
//! not declare it unsupported. `trainlint` declares a file unsupported when
//! trainc lowers a construct that the Train parser keeps (tasks, `track`,
//! comparisons inside string interpolations); those files
//! are counted and listed, never linted wrongly. Without clang the test prints
//! a notice and passes without checking.
use std::collections::BTreeMap;
use std::path::{Path, PathBuf};
use std::process::Command;
use train_diagnostics::FileId;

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

/// Run a Train-built tool; on Unix lift the stack limit the compiler needs.
fn command(exe: &Path) -> Command {
    if cfg!(unix) {
        let mut c = Command::new("sh");
        c.arg("-c").arg("ulimit -s unlimited 2>/dev/null; exec \"$0\" \"$@\"").arg(exe);
        c
    } else {
        Command::new(exe)
    }
}

/// Every `.train` and `.carriage` file under the repository, sorted, as
/// forward-slash paths relative to the root.
fn corpus(root: &Path) -> Vec<String> {
    fn walk(dir: &Path, root: &Path, out: &mut Vec<String>) {
        let mut entries: Vec<_> = std::fs::read_dir(dir).unwrap().map(|e| e.unwrap().path()).collect();
        entries.sort();
        for path in entries {
            let name = path.file_name().unwrap().to_string_lossy().to_string();
            if path.is_dir() {
                if name.starts_with('.') || name.starts_with("target") || name == "node_modules" {
                    continue;
                }
                walk(&path, root, out);
            } else if name.ends_with(".train") || name.ends_with(".carriage") {
                out.push(path.strip_prefix(root).unwrap().to_string_lossy().replace('\\', "/"));
            }
        }
    }
    let mut out = Vec::new();
    walk(root, root, &mut out);
    out
}

fn escape(s: &str) -> String {
    s.replace('\\', "\\\\").replace('\n', "\\n").replace('\r', "\\r").replace('\t', "\\t")
}

/// The Rust linter's diagnostics for `text` in `trainlint`'s output format
/// (without the trailing summary), or `None` when trainc rejects the file.
fn rust_lints(path: &str, text: &str) -> Option<String> {
    let parsed = train_parser::parse_source(FileId(0), text);
    if !parsed.diagnostics.is_empty() {
        return None;
    }
    let mut out = String::new();
    for l in train_lint::lint(&parsed.program.items, text) {
        let d = &l.diagnostic;
        let (start, end) = (d.span.start as usize, d.span.end as usize);
        let before = &text[..start];
        let line = 1 + before.matches('\n').count();
        let col = 1 + before.rsplit('\n').next().unwrap().chars().count();
        out += &format!("warning[{}]: {}\n", d.code, escape(&d.message));
        out += &format!("  --> {path}:{line}:{col} ({start}..{end})\n");
        out += &format!("  = help: {}\n", escape(d.help.as_deref().unwrap_or("")));
        if let Some(f) = &l.fix {
            out += &format!("  = fix: {}..{} => \"{}\"\n", f.span.start, f.span.end, escape(&f.replacement));
        }
    }
    Some(out)
}

#[derive(Default)]
struct Verdict {
    /// Lints printed for the file, as in `rust_lints`.
    lints: String,
    /// Set when `trainlint` printed `unsupported:` or `error:` instead.
    skipped: Option<String>,
}

/// Run `trainlint` over `files` (relative to `cwd`) and split its output per file.
fn run_trainlint(exe: &Path, cwd: &Path, list: &Path, files: &[String]) -> BTreeMap<String, Verdict> {
    std::fs::write(list, files.join("\n")).unwrap();
    let out = command(exe).arg("--list").arg(list).current_dir(cwd).output().unwrap();
    let stdout = String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n");
    assert!(
        matches!(out.status.code(), Some(0 | 1)),
        "trainlint failed with {:?}: {}{}",
        out.status.code(),
        stdout.chars().rev().take(2000).collect::<String>().chars().rev().collect::<String>(),
        String::from_utf8_lossy(&out.stderr)
    );
    let mut verdicts: BTreeMap<String, Verdict> = BTreeMap::new();
    let mut lines = stdout.lines().peekable();
    while let Some(line) = lines.next() {
        if let Some(rest) = line.strip_prefix("unsupported: ").or_else(|| line.strip_prefix("error: ")) {
            let (path, why) = rest.split_once(": ").expect("skip line");
            verdicts.entry(path.to_string()).or_default().skipped =
                Some(format!("{}{why}", &line[..line.find(':').unwrap() + 2]));
        } else if line.starts_with("warning[") {
            let place = lines.next().expect("location line");
            let path = place.strip_prefix("  --> ").and_then(|p| p.rsplitn(3, ':').nth(2)).expect("path").to_string();
            let v = verdicts.entry(path).or_default();
            v.lints += &format!("{line}\n{place}\n");
            while let Some(next) = lines.peek() {
                if next.starts_with("  = ") {
                    v.lints += &format!("{next}\n");
                    lines.next();
                } else {
                    break;
                }
            }
        }
    }
    verdicts
}

/// Inputs of the Rust linter's unit tests (`crates/train-lint/src/tests.rs`)
/// and a few more that exercise each rule and the spans around parentheses.
const SNIPPETS: &[&str] = &[
    "fn add(a: i32, b: i32) -> i32 { a + b }\ndepart { let r = add(1, 2); say(r); }",
    "depart { let mut n = 0; while n < 3 { n += 1; } say(n); }",
    "depart { let _unused = 4; }",
    "depart { let x = 2; say(\"{x}\"); }",
    "depart { let x = 4; }",
    "depart { let x = 1; let x = 2; say(x); }",
    "fn f(a: i32) {}\ndepart { f(1); }",
    "depart { let mut x = 4; say(x); }",
    "depart { let mut a = [1, 2]; a[0] = 3; say(a[0]); }",
    "depart { let mut v = Vec.new(); v.push(1); say(v.len()); }",
    "fn DoIt() {}\ndepart { DoIt(); }",
    "struct point { x: i32 }\ndepart {}",
    "depart { let myValue = 1; say(myValue); }",
    "fn ok() -> bool { true }\ndepart { let b = ok(); if b == true { say(1); } if ok() != true { say(2); } }",
    "depart { let f: fn(i64) -> i64 = |x| x + 1; say(f(2)); }",
    // Contextual declarations retain exact name spans and lint semantics.
    "i64 BadName(i64 a) { return a; }\ndepart { i64 BadName = 1; say(BadName); }",
    "function BadName(x: i64): i64 { return x; }\nfunc OtherName(x i64) i64 { return x; }\ndef ThirdName(x: i64) -> i64 { return x; }\ndepart { var /* mut stays in comment */ MixedCase = 1; const StillUnused = 2; say(MixedCase); }",
    "fn function() {}\ndepart { let var = 1; var const = 2; const def = 3; const++; say(var + const + def); }",
    "async fn worker(n: i64) -> i64 { n }\ndepart { const TaskHandle = spawn worker(1); say(await TaskHandle); }",
    "BadProc :: proc(a, b: i64) -> i64 { return a + b; }\ndepart { BadLocal := BadProc(1, 2); say(BadLocal); }",
    "get_value :: proc() -> Result<i64, str> { Result.Ok(4) }\nrun :: proc() -> Result<i64, str> { unused := get_value() or_return; Result.Ok(1) }\ndepart { say(run().is_ok()); }",
    // Closure statements, lowered by both parsers to hidden bindings and a
    // block per call: captures count as uses, hidden names are never linted.
    "depart { let k = 3; let unused = 4; let add = |x| x + k; say(add(1)); say(add(2)); }",
    "depart { let k = 3; let mut m = 1; let never = |x| x + k + m; let flag = true; let test = |b| b == true; if test(flag) { say(1); } }",
    "depart { let myBase = 2; let scale = |someValue: i64| someValue * myBase; let mut out = 0; for i in 0..3 { out = scale(out + i); } say(\"{scale(out)}\"); }",
    "depart { let b = true; if (b) == true { say(1); } if ((b == false)) { say(2); } if true == b { say(3); } }",
    "depart { let v = Vec.new(); if (v.len() > 0) == true { say(1); } if false != v.is_empty() { say(2); } }",
    "enum shape { circle_one, Square(i64), Tri }\ntrait shape_like { fn Area(&self) -> i64; fn Perimeter(&self) -> i64 { 0 } }\ndepart {}",
    "struct S { n: i64 }\nimpl S { fn getN(&self) -> i64 { self.n } fn Set(&mut self, v: i64) { self.n = v; } }\ndepart { let mut s = S { n: 1 }; s.Set(2); say(s.getN()); }",
    "depart { let mut total = 0; for i in 0..3 { total += i; } let mut seen = 0; for _ in 0..2 { seen = 1; } say(total); }",
    "fn pick(o: Option<i64>) -> i64 { match o { Option.Some(v) => v, Option.None => 0 } }\ndepart { let unused = Option.Some(1); say(pick(Option.None)); }",
    "depart { let a = 1; let r = &a; let mut b = 2; let w = &mut b; say(a); }",
    "depart { let mut a = Vec.new(); let x = 1; a.push(x); let y = a; }",
    "depart {\n    let value = 3;\n    let flag = value > 2;\n    if flag == true {\n        say(\"yes\");\n    }\n    let   mut   padded = 1;\n    say(padded);\n}\n",
    "depart { let mut x = 1; let mut y = 2; let mut z = 3; say(x + y + z); }",
    "fn Outer() { let Inner_Var = 1; }\ndepart { let CamelCase = 1; say(CamelCase); Outer(); }",
    "fn count(v: Vec<i64>) -> i64 { let mut n = 0; for x in v { n += x; } n }\ndepart { say(count(Vec.from([1, 2]))); }",
    "fn parse(s: i64) -> Result<i64, String> { Result.Ok(s) }\nfn run() -> Result<i64, String> { let v = parse(1)?; let unused = parse(2)?; Result.Ok(v) }\ndepart { say(run().is_ok() == true); }",
    "struct P { ok: bool, xs: Vec<bool> }\ndepart { let p = P { ok: true, xs: Vec.new() }; if p.ok == false { say(1); } if (p).ok == true { say(2); } if p.xs[0] != false { say(3); } if ((p.ok)) == true { say(4); } }",
    "depart {\n    let v: Vec<bool> = Vec.new();\n    if v\n        .is_empty() == true {\n        say(1);\n    }\n    let r = if v.is_empty() == false { 1 } else { 2 };\n    say(r);\n}\n",
    "fn t() -> bool { true }\ndepart { while t() == true { break; } let n = unsafe(\"reason\") { t() == false }; say(n); }",
    "signal Ping: i64;\nsignal pong: i64;\ndepart {}",
    // Tasks, `track`, `cancel` and signals, which both parsers lower to
    // internal calls and generated bindings; lints inside and around them.
    "async fn w(n: i64) -> i64 { n }\ndepart { let h = spawn w(1); let unused = spawn w(2); let mut k = 3; say(await h); say(k); }",
    "async fn w(n: i64) -> i64 { if cancelled() == true { return 0; } n }\ndepart { let flag = true; let h = spawn w(1); cancel h; let r = await w(2); if flag == false { say(r); } }",
    "async fn w(n: i64) -> i64 { n }\nasync fn pair(x: i64) -> i64 { let mut seed = x; track { let a = w(seed); let b = w((x == 1) == true); let TooBig = w(3); } a + TooBig }\ndepart { let b = true; say(await pair(1)); }",
    "async fn w(n: i64) -> i64 { n }\ndepart { let mut input = 2; track { let first = w(input); } let unused_too = 0; say(first); }",
    "signal Ready: bool;\nsignal count: i64;\nasync fn put(n: i64) -> i64 { let mut sent = n; emit count(sent); emit Ready((n == 0) == false); n }\nasync fn get(n: i64) -> i64 { let ok = listen Ready(); if ok == true { return listen count(); } let drop = listen count(); n }\ndepart { track { let a = put(1); let b = get(0); } say(a + b); }",
    // Comparisons with boolean literals inside string interpolations.
    "depart { let b = true; say(\"{b == true} and {(b) != false} and {false == b}\"); }",
    "fn ok() -> bool { true }\ndepart { let v = Vec.new(); say(\"a{{b}} {ok() == false}\\t{v.is_empty() != true} {1 + 1}\"); let unused = \"{v.len()}\"; }",
    "async fn w(n: i64) -> i64 { n }\ndepart { let h = spawn w(1); say(\"{await h} {(1 == 1) == true}\"); }",
];

#[test]
fn trainlint_matches_the_rust_linter() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let root = repo();
    let rt = root.join("selfhost/rt");
    let seed = root.join("selfhost/seed");
    let home = std::env::temp_dir().join(format!("trainlint-{}", std::process::id()));
    std::fs::create_dir_all(home.join("rt")).unwrap();
    std::fs::create_dir_all(home.join("railway")).unwrap();
    let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
    // trainself lists the Railway directory for an unknown `board railway.*`.
    let fs_platform = if cfg!(windows) { "fs_windows.ll" } else { "fs_unix.ll" };
    for name in ["arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", fs_platform, platform] {
        std::fs::copy(rt.join(name), home.join("rt").join(name)).unwrap();
    }
    std::fs::copy(seed.join("rt.ll"), home.join("rt/rt.ll")).unwrap();
    for entry in std::fs::read_dir(root.join("railway")).unwrap() {
        let path = entry.unwrap().path();
        if path.is_file() {
            std::fs::copy(&path, home.join("railway").join(path.file_name().unwrap())).unwrap();
        }
    }
    // trainself from the seeds, then trainlint from trainself.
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
    let trainlint = home.join(locomotive::exe_name("trainlint"));
    let mut build = command(&trainself);
    build
        .arg(root.join("selfhost/src/trainlint.train"))
        .arg("-o")
        .arg(&trainlint)
        .env_remove("TRAIN_RAILWAY")
        .env_remove("TRAIN_RT")
        .env("TRAIN_CORE", root.join("core"))
        .env("TRAIN_CLANG", &clang);
    for shim in ["io.ll", "cli.ll"] {
        build.arg("--link").arg(home.join("rt").join(shim));
    }
    if cfg!(windows) {
        build.arg("--link").arg("-Wl,/STACK:268435456");
    }
    let built = build.output().unwrap();
    assert!(
        built.status.success(),
        "trainself rejected trainlint: {}{}",
        String::from_utf8_lossy(&built.stdout),
        String::from_utf8_lossy(&built.stderr)
    );

    // The command line: usage, a missing file, and exit statuses.
    let out = command(&trainlint).output().unwrap();
    assert_eq!(out.status.code(), Some(1));
    assert!(String::from_utf8_lossy(&out.stdout).contains("usage: trainlint"));
    let one = home.join("one.train");
    std::fs::write(&one, "depart { let x = 4; }\n").unwrap();
    let out = command(&trainlint).arg(&one).output().unwrap();
    assert_eq!(out.status.code(), Some(0), "warnings alone do not fail");
    let text = String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n");
    assert!(text.contains("warning[L0001]: variable `x` is never used"), "{text}");
    assert!(text.contains("= fix: 13..14 => \"_x\""), "{text}");
    assert!(text.contains("Inspector found 1 issue(s); `train repair` can fix 1."), "{text}");
    let out = command(&trainlint).arg("--strict").arg(&one).output().unwrap();
    assert_eq!(out.status.code(), Some(1), "--strict fails on warnings");
    let out = command(&trainlint).arg(home.join("nothing.train")).output().unwrap();
    assert_eq!(out.status.code(), Some(1));
    assert!(String::from_utf8_lossy(&out.stdout).contains("cannot read the file"));

    // Compare over the corpus and the snippets.
    let mut inputs: Vec<(String, String)> = Vec::new();
    for (i, text) in SNIPPETS.iter().enumerate() {
        let name = format!("snippet_{i:02}.train");
        std::fs::write(home.join(&name), text).unwrap();
        inputs.push((name, text.to_string()));
    }
    let mut files = corpus(&root);
    let total_files = files.len();
    for path in files.drain(..) {
        let bytes = std::fs::read(root.join(&path)).unwrap();
        // Files that are not UTF-8 cannot be parsed by trainc either.
        if let Ok(text) = String::from_utf8(bytes) {
            inputs.push((format!("@{path}"), text));
        }
    }
    let compared = std::cell::Cell::new(0usize);
    let mut with_lints = 0usize;
    let mut total_lints = 0usize;
    let mut rust_rejected: Vec<String> = Vec::new();
    let mut unsupported: Vec<String> = Vec::new();
    let mut failures: Vec<String> = Vec::new();
    // Snippets run from the temp directory, repository files from the root.
    let mut run_set = |cwd: &Path, items: &[&(String, String)], list: &Path| {
        for chunk in items.chunks(80) {
            let names: Vec<String> = chunk.iter().map(|(n, _)| n.trim_start_matches('@').to_string()).collect();
            let verdicts = run_trainlint(&trainlint, cwd, list, &names);
            for ((label, text), name) in chunk.iter().zip(&names) {
                let Some(expected) = rust_lints(name, text) else {
                    rust_rejected.push(name.clone());
                    continue;
                };
                let got = verdicts.get(name);
                if let Some(why) = got.and_then(|v| v.skipped.as_ref()) {
                    unsupported.push(format!("{name}: {why}"));
                    continue;
                }
                let actual = got.map(|v| v.lints.clone()).unwrap_or_default();
                compared.set(compared.get() + 1);
                if !expected.is_empty() {
                    with_lints += 1;
                    total_lints += expected.matches("warning[").count();
                }
                if actual != expected {
                    failures.push(format!("{label}\n--- rust\n{expected}--- train\n{actual}"));
                }
            }
        }
    };
    let snippet_items: Vec<&(String, String)> = inputs.iter().filter(|(n, _)| !n.starts_with('@')).collect();
    let file_items: Vec<&(String, String)> = inputs.iter().filter(|(n, _)| n.starts_with('@')).collect();
    run_set(&home, &snippet_items, &home.join("snippets.list"));
    let snippet_compared = compared.get();
    run_set(&root, &file_items, &home.join("files.list"));
    let compared = compared.get();
    println!(
        "trainlint vs train_lint: {total_files} repository files, {} snippets; compared {compared} \
         ({snippet_compared} snippets), {with_lints} with lints, {total_lints} lints in all; skipped {} unsupported by \
         trainlint, {} rejected by trainc's parser",
        SNIPPETS.len(),
        unsupported.len(),
        rust_rejected.len()
    );
    for u in &unsupported {
        println!("unsupported: {u}");
    }
    std::fs::remove_dir_all(&home).ok();
    assert!(
        failures.is_empty(),
        "{} file(s) differ:\n{}",
        failures.len(),
        failures.iter().take(8).cloned().collect::<Vec<_>>().join("\n")
    );
    assert_eq!(
        snippet_compared,
        SNIPPETS.len(),
        "every snippet must be linted (rejected by trainc: {rust_rejected:?})"
    );
    assert!(compared > 100, "too few files compared: {compared}");
    assert!(unsupported.is_empty(), "trainlint declared files unsupported: {unsupported:?}");
    assert!(total_lints > 20, "the corpus should produce lints: {total_lints}");
}
