//! The Train-written project tool (`selfhost/src/train.train`, D-072) against
//! the Rust `train` on real project trees.
//!
//! The tool is built the way a user would build it: the LLVM IR seeds in
//! `selfhost/seed` are linked into `trainself` with clang alone, and
//! `trainself` compiles `train.train`. The Rust tool is the reference: the
//! manifest reader, dependency resolution (every error message), SHA-256
//! checksums, `freight.lock` bytes, the Depot, `new`/`init`/`clean`, tickets
//! and the exit codes must agree. Compiler diagnostics are drawn the
//! same way (source line, carets, label, notes, advice) and compared whole
//! for sample programs; elsewhere the exit status and the diagnostic code are
//! compared. With `--message-format json` both write the same objects. `fmt`, `lint`
//! and `repair` must give the same bytes: messages, exit codes and files.
//!
//! This test lives in train-cli (not locomotive) because it needs the
//! `CARGO_BIN_EXE_train` binary. Without clang it prints a notice and passes.
//! With `TRAIN_TOOL_BACKEND=native` the tools are built by `trainself`'s
//! native back end instead (see `native_backend`).
use std::path::{Path, PathBuf};
use std::process::{Command, Output};
use std::sync::OnceLock;

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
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

/// `TRAIN_TOOL_BACKEND=native` builds the Train-written tools with
/// `trainself --backend native` (D-091, Linux x86-64 only) instead of clang,
/// so that this whole file checks natively generated code. The programs the
/// tool itself builds still go through clang.
fn native_backend() -> bool {
    std::env::var("TRAIN_TOOL_BACKEND").is_ok_and(|v| v == "native")
}

struct Tool {
    #[allow(dead_code)]
    home: PathBuf,
    train: PathBuf,
    clang: PathBuf,
}

/// Builds `trainself` from the seeds and then `train` from source, once.
fn tool() -> Option<&'static Tool> {
    static TOOL: OnceLock<Option<Tool>> = OnceLock::new();
    TOOL.get_or_init(build_tool).as_ref()
}

fn build_tool() -> Option<Tool> {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return None;
    };
    let root = repo();
    let rt = root.join("selfhost/rt");
    let seed = root.join("selfhost/seed");
    let home = std::env::temp_dir().join(format!("train-tool-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&home);
    std::fs::create_dir_all(home.join("rt")).unwrap();
    std::fs::create_dir_all(home.join("railway")).unwrap();
    let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
    let fs_platform = if cfg!(windows) { "fs_windows.ll" } else { "fs_unix.ll" };
    for name in ["arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", fs_platform, platform] {
        std::fs::copy(rt.join(name), home.join("rt").join(name)).unwrap();
    }
    std::fs::copy(seed.join("rt.ll"), home.join("rt/rt.ll")).unwrap();
    // The core library sits beside the tool, where it looks without a flag
    // or TRAIN_CORE (the Rust tool falls back to the repository's copy).
    std::fs::create_dir_all(home.join("core")).unwrap();
    for entry in std::fs::read_dir(root.join("core")).unwrap() {
        let path = entry.unwrap().path();
        if path.is_file() {
            std::fs::copy(&path, home.join("core").join(path.file_name().unwrap())).unwrap();
        }
    }
    for entry in std::fs::read_dir(root.join("railway")).unwrap() {
        let path = entry.unwrap().path();
        if path.is_file() {
            std::fs::copy(&path, home.join("railway").join(path.file_name().unwrap())).unwrap();
        }
    }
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

    let train = home.join(locomotive::exe_name("train"));
    let mut compile = if cfg!(unix) {
        let mut c = Command::new("sh");
        c.arg("-c").arg("ulimit -s unlimited 2>/dev/null; exec \"$0\" \"$@\"").arg(&trainself);
        c
    } else {
        Command::new(&trainself)
    };
    compile
        .arg(root.join("selfhost/src/train.train"))
        .arg("-o")
        .arg(&train)
        .env_remove("TRAIN_RAILWAY")
        .env_remove("TRAIN_RT")
        .env("TRAIN_CORE", root.join("core"))
        .env("TRAIN_CLANG", &clang);
    if native_backend() {
        compile.args(["--backend", "native"]);
    }
    for name in ["fs.ll", fs_platform, "io.ll", "cli.ll"] {
        compile.arg("--link").arg(home.join("rt").join(name));
    }
    if cfg!(windows) {
        compile.arg("--link").arg("-Wl,/STACK:268435456");
    }
    let built = compile.output().unwrap();
    assert!(
        built.status.success(),
        "trainself could not build train.train: {}{}",
        String::from_utf8_lossy(&built.stdout),
        String::from_utf8_lossy(&built.stderr)
    );
    Some(Tool { home, train, clang })
}

#[derive(Clone, Copy, PartialEq, Debug)]
enum Which {
    Rust,
    Train,
}

struct Run {
    code: i32,
    out: String,
    err: String,
}

fn command_in(which: Which, tool: &Tool, dir: &Path, args: &[&str]) -> Command {
    let exe = match which {
        Which::Rust => PathBuf::from(env!("CARGO_BIN_EXE_train")),
        Which::Train => tool.train.clone(),
    };
    let mut command = Command::new(exe);
    command
        .current_dir(dir)
        .args(args)
        .env("TRAIN_RAILWAY", repo().join("railway"))
        .env("TRAIN_CLANG", &tool.clang)
        .env("TRAIN_REGISTRY", "http://127.0.0.1:1")
        .env_remove("TRAIN_CORE")
        .env("NO_COLOR", "1");
    command
}

fn run_in(which: Which, tool: &Tool, dir: &Path, depot: Option<&Path>, args: &[&str]) -> Run {
    let mut command = command_in(which, tool, dir, args);
    if let Some(depot) = depot {
        command.env("TRAIN_DEPOT", depot);
    }
    finish(command)
}

fn finish(mut command: Command) -> Run {
    let out: Output = command.output().unwrap();
    // Line endings are compared as LF: on Windows cmd.exe and the C tools
    // that are run write CRLF.
    Run {
        code: out.status.code().unwrap_or(-1),
        out: String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"),
        err: String::from_utf8_lossy(&out.stderr).replace("\r\n", "\n"),
    }
}

/// Text with every mention of `roots` replaced, `\r` dropped and `\` turned
/// into `/`, so the two tools' workspaces compare equal.
fn norm(text: &str, roots: &[&Path]) -> String {
    let mut t = text.replace('\r', "");
    // A root is mentioned as it was given or in its canonical form (on
    // Windows the temporary directory has a short `RUNNER~1`-style name).
    let canonical: Vec<PathBuf> = roots.iter().filter_map(|root| std::fs::canonicalize(root).ok()).collect();
    for root in canonical.iter().map(PathBuf::as_path).chain(roots.iter().copied()) {
        let r = root.to_string_lossy().into_owned();
        let r = r.strip_prefix("\\\\?\\").unwrap_or(&r).to_string();
        // Also the verbatim form with `/`, as the tools show canonical paths.
        for variant in [format!("\\\\?\\{r}"), format!("//?/{}", r.replace('\\', "/")), r.clone(), r.replace('\\', "/")]
        {
            t = t.replace(&variant, "WS");
        }
    }
    t.replace('\\', "/")
}

fn write(path: &Path, text: &str) {
    std::fs::create_dir_all(path.parent().unwrap()).unwrap();
    std::fs::write(path, text).unwrap();
}

/// `app` depends on `geo` (path), which depends on `units`: the workspace of
/// crates/train-cli/tests/freight.rs.
fn workspace(base: &Path) {
    let _ = std::fs::remove_dir_all(base);
    write(
        &base.join("app/manifest.freight"),
        "freight { name: \"app\", version: \"0.1.0\", dependencies { geo { path: \"../geo\", version: \"^1.2\" } } }",
    );
    write(
        &base.join("app/src/main.train"),
        "board geo;\nboard geo.shapes;\n\ndepart {\n    say(shapes.square(geo.double(3)));\n}\n",
    );
    write(
        &base.join("geo/manifest.freight"),
        "freight { name: \"geo\", version: \"1.4.0\", dependencies { units { path: \"../units\" } } }",
    );
    write(
        &base.join("geo/src/lib.carriage"),
        "carriage geo;\n\nboard units;\n\npub fn double(x: i64) -> i64 {\n    units.scale(x, 2)\n}\n",
    );
    write(
        &base.join("geo/src/shapes.carriage"),
        "carriage geo.shapes;\n\npub fn square(x: i64) -> i64 {\n    x * x\n}\n",
    );
    write(&base.join("units/manifest.freight"), "freight { name: \"units\", version: \"0.3.1\" }");
    write(
        &base.join("units/src/lib.carriage"),
        "carriage units;\n\npub fn scale(x: i64, k: i64) -> i64 {\n    x * k\n}\n",
    );
}

fn scratch(name: &str) -> PathBuf {
    let dir = std::env::temp_dir().join(format!("train-tool-{name}-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    dir
}

/// Runs `args` in `<which>/app` of two fresh copies of the workspace, after
/// `setup` has changed each one, and returns both results.
fn both(tool: &Tool, name: &str, setup: &dyn Fn(&Path), args: &[&str]) -> (Run, Run, PathBuf, PathBuf) {
    let base = scratch(name);
    let (a, b) = (base.join("rust"), base.join("train"));
    for ws in [&a, &b] {
        workspace(ws);
        setup(ws);
    }
    let ra = run_in(Which::Rust, tool, &a.join("app"), None, args);
    let rb = run_in(Which::Train, tool, &b.join("app"), None, args);
    (ra, rb, a, b)
}

fn assert_same_failure(label: &str, a: &Run, b: &Run, ra: &Path, rb: &Path) {
    assert_eq!(a.code, b.code, "{label}: exit status\nrust: {}\ntrain: {}", a.err, b.err);
    assert_eq!(norm(&a.err, &[ra]), norm(&b.err, &[rb]), "{label}: messages differ");
    assert_eq!(norm(&a.out, &[ra]), norm(&b.out, &[rb]), "{label}: output differs");
}

#[test]
fn path_dependencies_resolve_lock_and_run_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    let base = scratch("lock");
    let (a, b) = (base.join("rust"), base.join("train"));
    workspace(&a);
    workspace(&b);
    let ra = run_in(Which::Rust, tool, &a.join("app"), None, &["depart", "-q"]);
    let rb = run_in(Which::Train, tool, &b.join("app"), None, &["depart", "-q"]);
    assert_eq!((ra.code, rb.code), (0, 0), "{}{}", ra.err, rb.err);
    assert_eq!(rb.out.replace("\r\n", "\n"), "36\n");
    assert_eq!(ra.out.replace("\r\n", "\n"), "36\n");
    let lock_a = std::fs::read(a.join("app/freight.lock")).unwrap();
    let lock_b = std::fs::read(b.join("app/freight.lock")).unwrap();
    assert_eq!(String::from_utf8_lossy(&lock_a), String::from_utf8_lossy(&lock_b), "freight.lock differs");
    assert!(String::from_utf8_lossy(&lock_b).contains("checksum = \"sha256:"));

    // Unchanged sources keep the lockfile valid under --locked.
    let ok = run_in(Which::Train, tool, &b.join("app"), None, &["inspect", "--locked", "-q"]);
    assert_eq!(ok.code, 0, "{}", ok.err);
    // Editing a dependency changes its checksum: --locked fails, a plain run updates the lock.
    for ws in [&a, &b] {
        write(
            &ws.join("units/src/lib.carriage"),
            "carriage units;\n\npub fn scale(x: i64, k: i64) -> i64 {\n    k * x\n}\n",
        );
    }
    let la = run_in(Which::Rust, tool, &a.join("app"), None, &["inspect", "--locked", "-q"]);
    let lb = run_in(Which::Train, tool, &b.join("app"), None, &["inspect", "--locked", "-q"]);
    assert_eq!(lb.code, 2);
    assert!(lb.err.contains("freight.lock is out of date and --locked was given"), "{}", lb.err);
    assert_same_failure("locked", &la, &lb, &a, &b);
    run_in(Which::Rust, tool, &a.join("app"), None, &["inspect", "-q"]);
    let update = run_in(Which::Train, tool, &b.join("app"), None, &["inspect", "-q"]);
    assert_eq!(update.code, 0, "{}", update.err);
    assert_ne!(std::fs::read(b.join("app/freight.lock")).unwrap(), lock_b);
    assert_eq!(
        std::fs::read_to_string(a.join("app/freight.lock")).unwrap(),
        std::fs::read_to_string(b.join("app/freight.lock")).unwrap()
    );
    // A project without dependencies gets no lockfile.
    let bare = base.join("bare");
    write(&bare.join("manifest.freight"), "freight { name: \"bare\", version: \"1.0.0\" }");
    write(&bare.join("src/main.train"), "depart { say(1); }\n");
    assert_eq!(run_in(Which::Train, tool, &bare, None, &["inspect", "-q"]).code, 0);
    assert!(!bare.join("freight.lock").exists());
    // Run from a subdirectory: the project is found by walking up.
    let sub = run_in(Which::Train, tool, &b.join("app/src"), None, &["depart", "-q"]);
    assert_eq!(sub.out.replace("\r\n", "\n"), "36\n", "{}", sub.err);
    let _ = std::fs::remove_dir_all(base);
}

#[test]
fn resolution_errors_have_the_rust_tools_messages() {
    let Some(tool) = tool() else { return };
    let manifest = |deps: &str| format!("freight {{ name: \"app\", version: \"0.1.0\", dependencies {{ {deps} }} }}");
    #[allow(clippy::type_complexity)]
    let cases: Vec<(&str, Box<dyn Fn(&Path)>, &str)> = vec![
        (
            "version requirement",
            Box::new({
                let m = manifest("geo { path: \"../geo\", version: \"^2\" }");
                move |ws| write(&ws.join("app/manifest.freight"), &m)
            }),
            "requires version `^2`",
        ),
        (
            "wrong package name",
            Box::new({
                let m = manifest("shapes { path: \"../geo\" }");
                move |ws| write(&ws.join("app/manifest.freight"), &m)
            }),
            "dependency `shapes` points at package `geo`",
        ),
        (
            "cycle",
            Box::new({
                let m = manifest("geo { path: \"../geo\" }");
                move |ws| {
                    write(&ws.join("app/manifest.freight"), &m);
                    write(
                        &ws.join("units/manifest.freight"),
                        "freight { name: \"units\", version: \"0.3.1\", dependencies { geo { path: \"../geo\" } } }",
                    );
                }
            }),
            "dependency cycle: app -> geo -> units -> geo",
        ),
        (
            "missing directory",
            Box::new({
                let m = manifest("nope { path: \"../nope\" }");
                move |ws| write(&ws.join("app/manifest.freight"), &m)
            }),
            "dependency `nope`: cannot open",
        ),
        (
            "missing deeper directory",
            Box::new({
                let m = manifest("nope { path: \"../nope/deeper\" }");
                move |ws| write(&ws.join("app/manifest.freight"), &m)
            }),
            "dependency `nope`: cannot open",
        ),
        (
            "no path and no version",
            Box::new({
                let m = manifest("nope { }");
                move |ws| write(&ws.join("app/manifest.freight"), &m)
            }),
            "T0032",
        ),
        (
            "same package twice from two directories",
            Box::new({
                let m = manifest("geo { path: \"../geo\" }, units { path: \"../units2\" }");
                move |ws| {
                    write(&ws.join("app/manifest.freight"), &m);
                    write(&ws.join("units2/manifest.freight"), "freight { name: \"units\", version: \"0.3.1\" }");
                    write(
                        &ws.join("units2/src/lib.carriage"),
                        "carriage units;\npub fn scale(x: i64, k: i64) -> i64 { x * k }\n",
                    );
                }
            }),
            "resolves to two directories",
        ),
        (
            "dependency version mismatch",
            Box::new(|ws| {
                write(
                    &ws.join("geo/manifest.freight"),
                    "freight { name: \"geo\", version: \"1.4.0\", dependencies { units { path: \"../units\", version: \"9\" } } }",
                )
            }),
            "dependency `units` requires version `9`",
        ),
        (
            "native input in a dependency",
            Box::new(|ws| {
                write(
                    &ws.join("units/manifest.freight"),
                    "freight { name: \"units\", version: \"0.3.1\", native { a: \"x.lib\" } }",
                )
            }),
            "dependency `units`: native input `x.lib` is not a system library (`lib:NAME`), the only kind a package may have",
        ),
        (
            "a string where a key belongs",
            Box::new({
                let m = manifest("\"bad name\": \"1\"");
                move |ws| write(&ws.join("app/manifest.freight"), &m)
            }),
            "line 1: expected a key or `}`",
        ),
        (
            "no manifest at all",
            Box::new(|ws| std::fs::remove_file(ws.join("app/manifest.freight")).unwrap()),
            "no `manifest.freight` found in this directory or any parent",
        ),
    ];
    for (label, setup, needle) in &cases {
        let (a, b, ra, rb) = both(tool, "errors", setup.as_ref(), &["inspect", "-q"]);
        assert!(b.err.contains(needle) || b.out.contains(needle), "{label}: {needle:?} not in {:?}", b.err);
        if *label == "no path and no version" {
            // Resolves (an empty dependency table entry is only a name), so
            // the failure is a compiler diagnostic: compare the status only.
            assert_eq!(a.code, b.code, "{label}");
            continue;
        }
        if *label == "no manifest at all" {
            // The search walks up to the filesystem root: only compare the
            // wording and status.
            assert_eq!(a.code, b.code, "{label}");
            continue;
        }
        assert_same_failure(label, &a, &b, &ra, &rb);
        let _ = std::fs::remove_dir_all(ra.parent().unwrap());
    }
}

#[test]
fn manifest_reader_reports_the_rust_tools_errors() {
    let Some(tool) = tool() else { return };
    let base = scratch("manifest");
    let texts = [
        "freight { name: \"a\", version: \"1\" }",
        "freight {\n // a comment\n name: \"a\",\n version: \"1\",\n edition: \"2026\", license: \"MIT\",\n native { b: \"lib:m\", a: \"lib:c\" }\n}\n",
        "",
        "frieght { name: \"a\" }",
        "freight { version: \"1\" }",
        "freight { name: \"a b\", version: \"1\" }",
        "freight { name: \"a\" }",
        "freight { name: \"a\", version: \"1\", bogus: \"x\" }",
        "freight { name: \"a\", name: \"b\", version: \"1\" }",
        "freight { name: \"a\", version: \"1\"",
        "freight { name: \"a\"\n version 1 }",
        "freight { name: \"a\",\n version: 1 }",
        "freight { name: \"a\", version: \"1\n\" }",
        "freight { name: \"a\", version: \"1\\q\" }",
        "freight { name: \"a\", version: \"1\" } trailing",
        "freight { name: \"a\", version: \"1\", native { x: \"\" } }",
        "freight { name: \"a\", version: \"1\", native { x { y: \"a.lib\" } } }",
        "freight { name: \"a\", version: \"1\", dependencies { geo { git: \"x\" } } }",
        "freight { name: \"a\", version: \"1\", dependencies { geo { path: \"../geo\" path2: \"x\" } } }",
        "freight { name: \"a\", version: \"1\", dependencies { geo { path: \"x\", path: \"y\" } } }",
        "freight { name: \"a\", version: \"1\", dependencies: \"x\" }",
        "freight { name: \"a\", version: \"1\", @ }",
        "freight { name: \"a\", version: \"1\", 5 }",
        "freight { name: \"a\", version: \"1\", dependencies { x: \"1\" } dependencies { y: \"1\" } }",
    ];
    for (i, text) in texts.iter().enumerate() {
        let dir = base.join(format!("m{i}"));
        write(&dir.join("manifest.freight"), text);
        write(&dir.join("src/main.train"), "depart { say(1); }\n");
        let a = run_in(Which::Rust, tool, &dir, None, &["inspect", "-q"]);
        let b = run_in(Which::Train, tool, &dir, None, &["inspect", "-q"]);
        // Depot dependencies are not resolvable here; compare the manifest's own messages.
        let manifest_error =
            |r: &Run| r.err.lines().find(|l| l.starts_with("train: manifest.freight:")).map(str::to_string);
        if a.code == 2 && manifest_error(&a).is_some() && !a.err.contains("Depot") {
            assert_eq!(manifest_error(&a), manifest_error(&b), "{text:?}");
            assert_eq!(b.code, 2, "{text:?}");
        } else if !a.err.contains("Depot") {
            assert_eq!(a.code, b.code, "{text:?}: rust: {} train: {}", a.err, b.err);
        } else {
            assert_eq!(b.code, 2, "{text:?}");
            assert!(b.err.contains("is not in the Depot"), "{text:?}: {}", b.err);
        }
    }
    let _ = std::fs::remove_dir_all(base);
}

#[test]
fn depot_publish_resolve_and_lock_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    let base = scratch("depot");
    let mut transcripts = Vec::new();
    for which in [Which::Rust, Which::Train] {
        let ws = base.join(if which == Which::Rust { "rust" } else { "train" });
        workspace(&ws);
        let depot = ws.join("depot");
        let log = std::cell::RefCell::new(String::new());
        let step = |dir: &str, args: &[&str]| {
            let r = run_in(which, tool, &ws.join(dir), Some(&depot), args);
            log.borrow_mut().push_str(&format!("{} [{}]\n{}", dir, r.code, norm(&r.err, &[&ws])));
            r
        };
        step("units", &["publish", "--local"]);
        let again = step("units", &["publish", "--local"]);
        assert!(again.err.contains("already published"), "{}", again.err);
        let geo = step("geo", &["publish", "--local"]);
        assert!(geo.err.contains("path dependency"), "{}", geo.err);
        write(
            &ws.join("app/manifest.freight"),
            "freight { name: \"app\", version: \"0.1.0\", dependencies { units: \"^0.3.0\" } }",
        );
        write(&ws.join("app/src/main.train"), "board units;\n\ndepart {\n    say(units.scale(5, 3));\n}\n");
        let depart = step("app", &["depart", "-q"]);
        assert_eq!(depart.out.replace("\r\n", "\n"), "15\n", "{}", depart.err);
        log.borrow_mut().push_str(&std::fs::read_to_string(ws.join("app/freight.lock")).unwrap());
        assert!(log.borrow().contains("name = \"units\"\nversion = \"0.3.1\"\nsource = \"depot\""), "{}", log.borrow());
        // A newer release does not move a locked build.
        write(&ws.join("units/manifest.freight"), "freight { name: \"units\", version: \"0.3.2\" }");
        step("units", &["publish", "--local"]);
        let locked = step("app", &["inspect", "--locked", "-q"]);
        assert_eq!(locked.code, 0, "{}", locked.err);
        // Tampering with a published package is detected, with or without its checksum file.
        write(
            &depot.join("units/0.3.1/src/lib.carriage"),
            "carriage units;\npub fn scale(x: i64, k: i64) -> i64 { 0 }\n",
        );
        let tampered = step("app", &["inspect", "-q"]);
        assert!(tampered.err.contains("differs from the version recorded in freight.lock"), "{}", tampered.err);
        std::fs::remove_file(depot.join("units/0.3.1/.checksum")).unwrap();
        let again = step("app", &["inspect", "-q"]);
        assert!(again.err.contains("differs from the version recorded in freight.lock"), "{}", again.err);
        // Without the lock the newest matching version is taken.
        std::fs::remove_file(ws.join("app/freight.lock")).unwrap();
        step("app", &["inspect", "-q"]);
        log.borrow_mut().push_str(&std::fs::read_to_string(ws.join("app/freight.lock")).unwrap());
        // A requirement nothing in the Depot satisfies.
        write(
            &ws.join("app/manifest.freight"),
            "freight { name: \"app\", version: \"0.1.0\", dependencies { units: \"^7.0\" } }",
        );
        // Both tools then ask the (unreachable) registry and say so; only the
        // network library's wording of the failure differs.
        let none = run_in(which, tool, &ws.join("app"), Some(&depot), &["inspect", "-q"]);
        assert_eq!(none.code, 2);
        assert!(none.err.contains("package `units` is not in the Depot at"), "{}", none.err);
        assert!(
            none.err.contains("and the registry http://127.0.0.1:1 could not be used: cannot reach the registry at http://127.0.0.1:1/depot/api/v1/units/index: "),
            "{}",
            none.err
        );
        write(
            &ws.join("app/manifest.freight"),
            "freight { name: \"app\", version: \"0.1.0\", dependencies { ghost: \"1.0\" } }",
        );
        let ghost = run_in(which, tool, &ws.join("app"), Some(&depot), &["inspect", "-q"]);
        assert_eq!(ghost.code, 2);
        assert!(ghost.err.contains("package `ghost` is not in the Depot at"), "{}", ghost.err);
        transcripts.push(log.into_inner());
    }
    assert_eq!(transcripts[0], transcripts[1]);
    let _ = std::fs::remove_dir_all(base);
}

#[test]
fn scaffolding_clean_exit_codes_and_options_match() {
    let Some(tool) = tool() else { return };
    let base = scratch("scaffold");
    let (a, b) = (base.join("rust"), base.join("train"));
    for dir in [&a, &b] {
        std::fs::create_dir_all(dir.join("inited")).unwrap();
    }
    let mut trees = Vec::new();
    for (which, dir) in [(Which::Rust, &a), (Which::Train, &b)] {
        let mut log = String::new();
        let mut step = |cwd: &Path, args: &[&str]| {
            let r = run_in(which, tool, cwd, None, args);
            log.push_str(&format!("{:?} [{}]\n{}{}", args, r.code, norm(&r.out, &[dir]), norm(&r.err, &[dir])));
        };
        step(dir, &["new", "my-app"]);
        step(dir, &["new", "my-app"]);
        step(dir, &["new", "bad name"]);
        step(dir, &["new"]);
        step(&dir.join("inited"), &["init"]);
        step(&dir.join("inited"), &["init"]);
        step(dir, &["frobnicate"]);
        step(dir, &["inspect", "--nope"]);
        step(dir, &["inspect", "--runs", "x"]);
        step(dir, &["inspect", "--timeout", "0"]);
        step(dir, &["inspect", "--color", "purple"]);
        step(dir, &["inspect", "--message-format"]);
        step(dir, &["inspect", "--railway"]);
        step(dir, &["clean"]);
        step(&dir.join("my-app"), &["inspect", "-q", "--target", "foo-bar"]);
        step(&dir.join("my-app"), &["depart", "-q"]);
        step(&dir.join("my-app"), &["test", "-q"]);
        step(&dir.join("my-app"), &["clean"]);
        assert!(!dir.join("my-app/build").exists());
        // The files `new` and `init` wrote are the same bytes.
        let mut tree = String::new();
        for rel in ["my-app", "inited"] {
            for file in ["manifest.freight", "src/main.train", "tests/basics.ticket", ".gitignore"] {
                let path = dir.join(rel).join(file);
                tree.push_str(&format!("{rel}/{file}\n{}\n", std::fs::read_to_string(&path).unwrap_or_default()));
            }
        }
        trees.push((log, tree));
    }
    // `init` names the project after its directory, which differs here.
    assert_eq!(trees[0].0.replace("inited", "X"), trees[1].0.replace("inited", "X"));
    assert_eq!(trees[0].1, trees[1].1);
    // `depart` exits with the program's own status.
    let panics = b.join("panics");
    write(&panics.join("manifest.freight"), "freight { name: \"panics\", version: \"0.1.0\" }");
    write(&panics.join("src/main.train"), "depart {\n    let v: Vec<i64> = Vec.new();\n    say(v[3]);\n}\n");
    let run = run_in(Which::Train, tool, &panics, None, &["depart", "-q"]);
    assert_eq!(run.code, 101, "{}", run.err);
    assert!(run.err.contains("index out of bounds"), "{}", run.err);
    // A type error: status 1, the diagnostic code, no executable.
    write(&panics.join("src/main.train"), "depart { let x: i64 = \"a\"; }\n");
    let bad = run_in(Which::Train, tool, &panics, None, &["assemble"]);
    assert_eq!(bad.code, 1);
    assert!(bad.err.contains("T0021") && bad.err.contains("Departure cancelled."), "{}", bad.err);
    assert!(bad.err.contains("1 error, 0 warnings."), "{}", bad.err);
    let rust_bad = run_in(Which::Rust, tool, &panics, None, &["assemble"]);
    assert_eq!(rust_bad.code, 1);
    // The diagnostic is drawn as the Rust tool draws it: source line, carets,
    // label, in both styles.
    assert!(bad.err.contains("this is `str`"), "{}", bad.err);
    assert_eq!(rust_bad.err, bad.err);
    let plain = run_in(Which::Train, tool, &panics, None, &["assemble", "--professional"]);
    let rust_plain = run_in(Which::Rust, tool, &panics, None, &["assemble", "--professional"]);
    assert!(plain.err.contains("error [T0021]") && plain.err.contains("   |"), "{}", plain.err);
    assert_eq!(rust_plain.err, plain.err);
    // Progress output of a successful build.
    write(&panics.join("src/main.train"), "depart { say(7); }\n");
    let built = run_in(Which::Train, tool, &panics, None, &["assemble", "--release"]);
    assert_eq!(built.code, 0, "{}", built.err);
    let exe = if cfg!(windows) { "build\\release\\panics.exe" } else { "build/release/panics" };
    for line in [
        "[OK] Starting locomotive",
        "[OK] Inspecting tracks",
        "[OK] Checking signals (types)",
        "[OK] Generating machine code",
        "[OK] Coupling carriages (linking)",
        "[OK] All signals green",
        "ALL ABOARD!",
        &format!("Departure successful: {exe} [release]"),
    ] {
        assert!(built.err.replace('\r', "").contains(line), "missing {line:?} in {}", built.err);
    }
    assert!(panics.join(exe.replace('\\', "/")).is_file());
    let _ = std::fs::remove_dir_all(base);
}

#[test]
fn tickets_run_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    let base = scratch("tickets");
    let project = |dir: &Path| {
        write(&dir.join("manifest.freight"), "freight { name: \"tickets\", version: \"0.1.0\" }");
        write(&dir.join("src/main.train"), "pub fn helper() -> i32 { 2 }\ndepart { say(\"hi\"); }\n");
        write(&dir.join("src/util.carriage"), "carriage util;\npub fn three() -> i32 { 3 }\n");
        write(
            &dir.join("tests/cases.ticket"),
            "board util;\nfn helper() -> i32 { 2 }\nfn test_adds() { assert(helper() + 1 == util.three()); }\nfn test_breaks() { assert(helper() == 5); }\nfn test_hangs() { loop {} }\nfn test_with_arg(x: i32) { assert(x == x); }\ndepart { assert(false); }\n",
        );
        write(&dir.join("tests/deep/plain.ticket"), "depart { assert(1 + 1 == 2); }\n");
        write(&dir.join("tests/deep/broken.ticket"), "fn broken( {\ndepart {}\n");
    };
    let (a, b) = (base.join("rust"), base.join("train"));
    project(&a);
    project(&b);
    for args in
        [&["test", "--timeout", "2"][..], &["test", "--timeout", "2", "adds", "plain"], &["test", "nothing-matches"]]
    {
        let ra = run_in(Which::Rust, tool, &a, None, args);
        let rb = run_in(Which::Train, tool, &b, None, args);
        assert_eq!(ra.code, rb.code, "{args:?}\nrust: {}\ntrain: {}", ra.err, rb.err);
        // The result lines: ticket verdicts, then the summary. The compiler
        // diagnostics and panic detail lines are rendered differently.
        let verdicts = |r: &Run, root: &Path| -> Vec<String> {
            norm(&r.err, &[root])
                .lines()
                .filter(|l| l.starts_with("ticket ") || l.starts_with("result:") || l.starts_with("Checking "))
                .map(|l| l.split(": exited").next().unwrap().to_string())
                .collect()
        };
        assert_eq!(verdicts(&ra, &a), verdicts(&rb, &b), "{args:?}");
    }
    let rb = run_in(Which::Train, tool, &b, None, &["test", "--timeout", "2"]);
    assert!(rb.err.contains("tests/cases.ticket::test_adds ... punched"), "{}", rb.err);
    assert!(rb.err.contains("test_hangs ... REJECTED: timed out after 2s"), "{}", rb.err);
    assert!(rb.err.contains("test_breaks ... REJECTED: exited with 101"), "{}", rb.err);
    assert!(rb.err.contains("result: 2 passed, 3 failed"), "{}", rb.err);
    assert!(!rb.err.contains("test_with_arg"));
    assert!(rb.err.contains("broken.ticket"), "{}", rb.err);
    let _ = std::fs::remove_dir_all(base);
}

/// `train run FILE.train` (D-112): no project, no executable left behind, the
/// arguments and the exit status passed through.
#[test]
fn a_source_file_runs_without_a_project() {
    let Some(tool) = tool() else { return };
    let base = scratch("run-file");
    workspace(&base);
    let temp = base.join("temp dir");
    std::fs::create_dir_all(&temp).unwrap();
    let lone = base.join("lone dir");
    write(&lone.join("help.carriage"), "carriage help;\n\npub fn two() -> i64 {\n    2\n}\n");
    write(&lone.join("it's.train"), "#!/usr/bin/env train\nboard help;\n\ndepart {\n    say(help.two());\n}\n");
    write(&lone.join("bad.train"), "depart {\n    let x: i64 = \"a\";\n}\n");
    write(&lone.join("trap.train"), "depart {\n    let v: Vec<i64> = Vec.new();\n    say(v[3]);\n}\n");
    // Reads its own arguments, one per line.
    write(
        &lone.join("args.train"),
        if cfg!(windows) {
            r#"unsafe extern "C" fn __p___argc() -> Ptr<i32>;
unsafe extern "C" fn __p___argv() -> Ptr<Ptr<Ptr<u8>>>;

depart {
    unsafe("reads the arguments the C runtime keeps") {
        let n = __p___argc().read();
        let all = __p___argv().read();
        let mut i: i64 = 0;
        while i < n as i64 {
            match all.offset(i).read().text() {
                Option.Some(text) => say("[{text}]"),
                Option.None => say("not UTF-8"),
            }
            i += 1;
        }
    }
}
"#
        } else {
            r#"unsafe extern "C" fn fopen(path: str, mode: str) -> i64;
unsafe extern "C" fn fgetc(file: i64) -> i32;

depart {
    let file = unsafe("opens a file that exists") { fopen("/proc/self/cmdline", "r") };
    let mut line = String.new();
    loop {
        let c = unsafe("reads the open file") { fgetc(file) };
        if c < 0 { break; }
        if c == 0 {
            say("[{line}]");
            line = String.new();
        } else {
            line.push(c as u8 as char);
        }
    }
}
"#
        },
    );
    // A file in a project boards what the project can, wherever it is run.
    write(&base.join("app/scripts/area.train"), "board geo.shapes;\n\ndepart {\n    say(shapes.square(7));\n}\n");
    let run = |which: Which, dir: &Path, args: &[&str]| {
        let mut c = command_in(which, tool, dir, args);
        for name in ["TMPDIR", "TEMP", "TMP"] {
            c.env(name, &temp);
        }
        let r = finish(c);
        let left: Vec<_> = std::fs::read_dir(&temp).unwrap().map(|e| e.unwrap().path()).collect();
        assert!(left.is_empty(), "{which:?} {args:?} left {left:?}");
        r
    };
    let absolute = lone.join("bad.train").to_string_lossy().into_owned();
    let cases: &[(&Path, &[&str], i32, &str)] = &[
        (&lone, &["run", "it's.train"], 0, "2\n"),
        (&lone, &["it's.train", "--release"], 0, "2\n"),
        (&lone, &["depart", "--release", "-v", "it's.train"], 0, "2\n"),
        (&base, &["run", "lone dir/it's.train"], 0, "2\n"),
        (&base, &["run", "app/scripts/area.train"], 0, "49\n"),
        (&lone, &["run", "bad.train"], 1, ""),
        (&lone, &["run", "--professional", &absolute], 1, ""),
        (&lone, &["run", "missing.train"], 2, ""),
        (&lone, &["run", "--target", "foo-bar", "it's.train"], 2, ""),
        (&lone, &["run", "--nope", "it's.train"], 64, ""),
    ];
    for (dir, args, code, out) in cases {
        let (a, b) = (run(Which::Rust, dir, args), run(Which::Train, dir, args));
        assert_eq!((a.code, a.out.as_str()), (*code, *out), "{args:?}: {}", a.err);
        assert_eq!((b.code, b.out.as_str()), (*code, *out), "{args:?}: {}", b.err);
        assert_eq!(norm(&a.err, &[&base]), norm(&b.err, &[&base]), "{args:?}");
    }
    for which in [Which::Rust, Which::Train] {
        let r = run(which, &lone, &["run", "trap.train"]);
        assert_eq!(r.code, 101, "{}", r.err);
        assert!(r.err.contains("index out of bounds"), "{}", r.err);
        if cfg!(any(windows, target_os = "linux")) {
            let odd = [
                "--release",
                "--",
                "a b",
                "",
                "$HOME",
                "`id`",
                "it's",
                "say \"x\"",
                "back\\",
                "back\\\\\"and \\on\\",
                "a&b|c>d^e!f",
                "*",
                "%PATH%",
                "two\nlines",
            ];
            let shown: String = odd.iter().map(|a| format!("[{a}]\n")).collect();
            let mut args = vec!["run", "args.train"];
            args.extend(odd);
            let r = run(which, &lone, &args);
            assert_eq!(r.code, 0, "{}", r.err);
            assert_eq!(r.out.split_once('\n').unwrap().1, shown, "{which:?}");
            // A project's program gets its arguments too; `--` lets the first
            // one look like an option or a source file.
            std::fs::copy(lone.join("args.train"), base.join("app/src/main.train")).unwrap();
            for args in [&["run", "x", "-q"][..], &["run", "-q", "--", "x", "-q"], &["run", "--", "x", "-q"]] {
                let r = run(which, &base.join("app"), args);
                assert_eq!((r.code, r.out.split_once('\n').unwrap().1), (0, "[x]\n[-q]\n"), "{}", r.err);
            }
            let r = run(which, &base.join("app"), &["run", "--", "y.train"]);
            assert_eq!((r.code, r.out.split_once('\n').unwrap().1), (0, "[y.train]\n"), "{}", r.err);
        }
    }
    let mut names: Vec<_> = std::fs::read_dir(&lone).unwrap().map(|e| e.unwrap().file_name()).collect();
    names.sort();
    assert_eq!(names, ["args.train", "bad.train", "help.carriage", "it's.train", "trap.train"]);
    // The `#!` line starts the tool that is on PATH.
    #[cfg(unix)]
    {
        use std::os::unix::fs::PermissionsExt;
        let script = lone.join("it's.train");
        std::fs::set_permissions(&script, std::fs::Permissions::from_mode(0o755)).unwrap();
        for exe in [Path::new(env!("CARGO_BIN_EXE_train")), &tool.train] {
            let mut path = std::ffi::OsString::from(exe.parent().unwrap());
            path.push(":");
            path.push(std::env::var_os("PATH").unwrap_or_default());
            let mut c = Command::new(&script);
            c.current_dir(&base)
                .env("PATH", path)
                .env("TRAIN_CLANG", &tool.clang)
                .env("TRAIN_RAILWAY", repo().join("railway"));
            let r = finish(c);
            assert_eq!((r.code, r.out.as_str()), (0, "2\n"), "{}", r.err);
        }
    }
    let _ = std::fs::remove_dir_all(base);
}

#[test]
fn native_inputs_in_the_manifest_reach_the_linker() {
    let Some(tool) = tool() else { return };
    let base = scratch("native");
    let project = base.join("native project");
    std::fs::create_dir_all(project.join("native code")).unwrap();
    write(
        &project.join("native code/fixture.c"),
        "long long fixture_add(long long a, long long b) { return a + b; }\n",
    );
    let object = if cfg!(windows) { "fixture.obj" } else { "fixture.o" };
    let cc = Command::new(&tool.clang)
        .args(["-c", "-O1"])
        .arg(project.join("native code/fixture.c"))
        .arg("-o")
        .arg(project.join("native code").join(object))
        .output()
        .unwrap();
    assert!(cc.status.success(), "{}", String::from_utf8_lossy(&cc.stderr));
    // A system library by name needs the platform's library search path
    // (`LIB` on Windows), which a plain clang run does not have there.
    let system = if cfg!(windows) { String::new() } else { ", system: \"lib:m\"".to_string() };
    write(
        &project.join("manifest.freight"),
        &format!(
            "freight {{ name: \"native-fixture\", version: \"0.1.0\", native {{ fixture: \"native code/{object}\"{system} }} }}"
        ),
    );
    let program = "unsafe extern \"C\" fn fixture_add(a: i64, b: i64) -> i64;\ndepart {\n    say(unsafe(\"matches the native fixture\") { fixture_add(40, 2) });\n}\n";
    write(&project.join("src/main.train"), program);
    write(&project.join("tests/native.ticket"), program);
    for release in [false, true] {
        for action in ["depart", "test"] {
            let mut args = vec![action];
            if release {
                args.push("--release");
            }
            let r = run_in(Which::Train, tool, &project.join("src"), None, &args);
            assert_eq!(r.code, 0, "{action} release={release}: {}", r.err);
            if action == "depart" {
                assert_eq!(r.out.replace("\r\n", "\n"), "42\n");
            }
        }
    }
    // A native input that is not an object or library, and one that is missing.
    write(&project.join("native code/text.txt"), "x");
    for (value, needle) in [
        ("native code/text.txt", "use a target object or static library"),
        ("native code/nothing.obj", "is not a file"),
    ] {
        let value = if cfg!(windows) { value.to_string() } else { value.replace(".obj", ".o") };
        write(
            &project.join("manifest.freight"),
            &format!("freight {{ name: \"native-fixture\", version: \"0.1.0\", native {{ x: \"{value}\" }} }}"),
        );
        let r = run_in(Which::Train, tool, &project, None, &["assemble", "-q"]);
        assert_eq!(r.code, 2, "{}", r.err);
        assert!(r.err.contains(needle), "{}", r.err);
    }
    // A system library name that cannot be one.
    write(
        &project.join("manifest.freight"),
        "freight { name: \"native-fixture\", version: \"0.1.0\", native { x: \"lib:-bad\" } }",
    );
    let r = run_in(Which::Train, tool, &project, None, &["assemble", "-q"]);
    assert_eq!(r.code, 2, "{}", r.err);
    assert!(r.err.contains("invalid system library name `-bad`"), "{}", r.err);
    let _ = std::fs::remove_dir_all(base);
}

/// A dependency may name system libraries (D-110), for all platforms or one.
#[test]
fn system_libraries_of_dependencies_reach_the_linker() {
    let Some(tool) = tool() else { return };
    let base = scratch("libraries");
    let kit = |native: &str| {
        write(
            &base.join("kit/manifest.freight"),
            &format!("freight {{ name: \"kit\", version: \"1.0.0\", native {{ {native} }} }}"),
        )
    };
    write(
        &base.join("app/manifest.freight"),
        "freight { name: \"app\", version: \"0.1.0\", dependencies { kit { path: \"../kit\" } } }",
    );
    write(&base.join("app/src/main.train"), "board kit;\ndepart { say(kit.root(49.0)); }\n");
    write(
        &base.join("kit/src/lib.carriage"),
        "carriage kit;\nunsafe extern \"C\" fn cbrt(x: f64) -> f64;\npub fn root(x: f64) -> f64 { unsafe(\"cbrt takes any number\") { cbrt(x * 7.0) } }\n",
    );
    let elsewhere = if cfg!(windows) { "linux" } else { "windows" };
    let here = locomotive::host_platform();
    let math = if cfg!(windows) { String::new() } else { "math: \"lib:m\", again: \"lib:m\", ".to_string() };
    for which in [Which::Rust, Which::Train] {
        // The library of another platform is not asked for.
        kit(&format!("{math}other: \"lib.{elsewhere}:train_no_such_library\""));
        let r = run_in(which, tool, &base.join("app"), None, &["depart", "-q"]);
        assert_eq!((r.code, r.out.replace("\r\n", "\n").as_str()), (0, "7\n"), "{}", r.err);
        // One that is asked for does reach the linker.
        for value in ["lib:train_no_such_library".to_string(), format!("lib.{here}:train_no_such_library")] {
            kit(&format!("gone: \"{value}\""));
            let r = run_in(which, tool, &base.join("app"), None, &["depart", "-q"]);
            assert!(r.code != 0 && r.err.contains("train_no_such_library"), "{value}: {} {}", r.code, r.err);
        }
    }
    let _ = std::fs::remove_dir_all(base);
}

/// `assemble --lib` (D-113): the same messages, header and answers from both
/// tools. The library uses a carriage of its own and a dependency, whose C
/// functions it exports too.
/// The tools may run with an unlimited stack; a program they start must not.
#[test]
fn endless_recursion_ends_with_a_panic() {
    let Some(tool) = tool() else { return };
    let base = scratch("endless");
    write(
        &base.join("deep.train"),
        "fn f(n: i64) -> i64 { f(n + 1) + f(n + 2) }\ndepart { say(\"start\"); say(f(0)); }\n",
    );
    write(
        &base.join("task.train"),
        "fn f(n: i64) -> i64 { f(n + 1) + f(n + 2) }\nasync fn deep(n: i64) -> i64 { f(n) }\ndepart { say(\"start\"); let a = spawn deep(1); say(await a); }\n",
    );
    for which in [Which::Rust, Which::Train] {
        for file in ["deep.train", "task.train"] {
            let r = run_in(which, tool, &base, None, &["run", file]);
            assert_eq!((r.code, r.out.trim()), (101, "start"), "{which:?} {file}: {}", r.err);
            assert!(r.err.contains("train: panic: stack overflow"), "{which:?} {file}: {}", r.err);
        }
    }
}

/// The Rust reference runtime must still panic when a Linux launcher lifts
/// the soft stack limit, independently of the CI runner's inherited limit.
#[cfg(target_os = "linux")]
#[test]
fn rust_program_launched_with_unlimited_stack_panics() {
    let hard = Command::new("sh").args(["-c", "ulimit -H -s"]).output().unwrap();
    if !hard.status.success() || String::from_utf8_lossy(&hard.stdout).trim() != "unlimited" {
        println!("skipped: this runner has a finite hard stack limit");
        return;
    }
    let Some(tool) = tool() else { return };
    let base = scratch("unlimited-stack");
    write(
        &base.join("deep.train"),
        "fn f(n: i64) -> i64 { f(n + 1) + f(n + 2) }\ndepart { say(\"start\"); say(f(0)); }\n",
    );
    let command = command_in(Which::Rust, tool, &base, &["run", "deep.train"]);
    // Pass every executable argument as a distinct shell positional value;
    // the fixed launcher only changes the child's soft resource limit.
    let mut launch = Command::new("sh");
    launch
        .args(["-c", "ulimit -S -s unlimited && exec \"$@\"", "train-stack-test"])
        .arg(command.get_program())
        .args(command.get_args())
        .current_dir(&base);
    for (name, value) in command.get_envs() {
        if let Some(value) = value {
            launch.env(name, value);
        } else {
            launch.env_remove(name);
        }
    }
    let r = finish(launch);
    assert_eq!((r.code, r.out.trim()), (101, "start"), "{}", r.err);
    assert!(r.err.contains("train: panic: stack overflow"), "{}", r.err);
    let _ = std::fs::remove_dir_all(base);
}

#[test]
fn a_library_for_other_languages_is_built_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    let base = scratch("c-library");
    let host = base.join(locomotive::exe_name("host"));
    write(
        &base.join("host.c"),
        r#"#include "my_lib.h"
#include <stdio.h>
#ifdef _WIN32
#include <windows.h>
static void *load(const char *path) { return (void *)LoadLibraryA(path); }
static void *find(void *lib, const char *name) { return (void *)GetProcAddress((HMODULE)lib, name); }
#else
#include <dlfcn.h>
static void *load(const char *path) { return dlopen(path, RTLD_NOW); }
static void *find(void *lib, const char *name) { return dlsym(lib, name); }
#endif
int main(int argc, char **argv) {
    void *lib = argc > 1 ? load(argv[1]) : NULL;
    if (!lib) return 2;
    printf("%d %d %g %d\n", (int)((int32_t (*)(int32_t))find(lib, "my_double"))(21),
           (int)((int64_t (*)(void))find(lib, "my_area"))(), ((double (*)(double))find(lib, "inner_half"))(3.0),
           find(lib, "quarter") == NULL);
    return 0;
}
"#,
    );
    let steps: [&[&str]; 4] = [
        &["assemble", "--lib"],
        &["assemble", "--lib", "--release", "--professional"],
        &["depart", "--lib"],
        &["inspect", "--lib"],
    ];
    let mut seen = Vec::new();
    for which in [Which::Rust, Which::Train] {
        let project = base.join(format!("{which:?}"));
        write(
            &project.join("manifest.freight"),
            "freight {\n name: \"my-lib\", version: \"0.1.0\",\n dependencies { shapes { path: \"dep\" } }\n}\n",
        );
        write(&project.join("dep/manifest.freight"), "freight { name: \"shapes\", version: \"0.1.0\" }\n");
        write(
            &project.join("dep/src/lib.carriage"),
            "carriage shapes;\npub extern \"C\" fn shapes_area(w: i64, h: i64) -> i64 { w * h }\n",
        );
        // Without src/lib.carriage there is no library to build.
        let none = run_in(which, tool, &project, None, &["assemble", "--lib", "-q"]);
        assert_eq!(none.code, 2, "{}", none.err);
        assert!(none.err.contains("src/lib.carriage"), "{}", none.err);
        write(&project.join("src/lib.carriage"), "carriage my_lib;\npub fn f() {}\n");
        let empty = run_in(which, tool, &project, None, &["assemble", "--lib", "-q"]);
        assert_eq!(empty.code, 2, "{}", empty.err);
        assert!(empty.err.contains("the library exports nothing"), "{}", empty.err);
        // `board 3d;` is not Train.
        let digit = base.join(format!("{which:?}-digit"));
        write(&digit.join("manifest.freight"), "freight { name: \"3d\", version: \"0.1.0\" }\n");
        write(&digit.join("src/lib.carriage"), "carriage lib;\n");
        let refused = run_in(which, tool, &digit, None, &["assemble", "--lib", "-q"]);
        assert_eq!(refused.code, 2, "{}", refused.err);
        assert!(refused.err.contains("cannot use the package name `3d`"), "{}", refused.err);
        // Text outside ASCII reads the same in both tools' messages.
        let name = run_in(which, tool, &project, None, &["new", "m\u{fc}nchen \u{2192} \u{1b}[1m"]);
        assert_eq!(name.code, 64, "{}", name.err);
        // On Windows the Train-written tool receives its arguments in the
        // system's code page (KNOWN_ISSUES).
        if which == Which::Rust || cfg!(not(windows)) {
            assert!(name.err.contains("invalid project name `m\u{fc}nchen \u{2192} "), "{}", name.err);
        }
        // A failure is reported with the system's reason, not a guess.
        if cfg!(target_os = "linux") {
            let long = run_in(which, tool, &project, None, &["new", &"a".repeat(300)]);
            assert_eq!((long.code, long.err.trim()), (2, "train: File name too long (os error 36)"));
        }
        write(
            &project.join("src/inner.carriage"),
            "carriage inner;\npub extern \"C\" fn inner_half(x: f64) -> f64 { x / 2.0 }\n",
        );
        write(
            &project.join("src/lib.carriage"),
            "carriage my_lib;\nboard inner;\nboard shapes;\npub extern \"C\" fn my_double(int: i32) -> i32 { int * 2 }\npub fn quarter(x: f64) -> f64 { inner.inner_half(inner.inner_half(x)) }\npub extern \"C\" fn my_area() -> i64 { shapes.shapes_area(3, 4) }\n",
        );
        let mut results: Vec<String> = [none, empty].iter().map(|r| norm(&r.err, &[&project])).collect();
        for args in steps {
            let r = run_in(which, tool, &project, None, args);
            // Microsoft's linker names the import library it makes.
            let out: String = r.out.lines().filter(|l| !l.contains("Creating library")).collect();
            results.push(format!("{} {}{}", r.code, norm(&out, &[&project]), norm(&r.err, &[&project])));
        }
        for profile in ["debug", "release"] {
            let out = project.join("build").join(profile);
            results.push(norm(&std::fs::read_to_string(out.join("my_lib.h")).expect("the C header"), &[]));
            let cc = Command::new(&tool.clang)
                .current_dir(&base)
                .arg("host.c")
                .args(if cfg!(windows) { &[][..] } else { &["-ldl"] })
                .arg("-I")
                .arg(&out)
                .arg("-o")
                .arg(&host)
                .output()
                .unwrap();
            assert!(cc.status.success(), "{}", String::from_utf8_lossy(&cc.stderr));
            let ran = Command::new(&host).arg(out.join(locomotive::library_name("my_lib", None))).output().unwrap();
            assert!(ran.status.success(), "{which:?} {profile}: {:?}", ran.status);
            results.push(norm(&String::from_utf8_lossy(&ran.stdout), &[]));
        }
        assert_eq!(results.last().unwrap(), "42 12 1.5 1\n");
        seen.push(results);
    }
    assert_eq!(seen[0], seen[1]);
    let _ = std::fs::remove_dir_all(base);
}

#[test]
fn dependency_names_with_dashes_are_boarded_with_underscores() {
    let Some(tool) = tool() else { return };
    let base = scratch("dashes");
    write(
        &base.join("app/manifest.freight"),
        "freight { name: \"app\", version: \"0.1.0\", dependencies { unit-kit { path: \"../unit-kit\" } } }",
    );
    write(&base.join("app/src/main.train"), "board unit_kit;\ndepart { say(unit_kit.twice(21)); }\n");
    write(&base.join("unit-kit/manifest.freight"), "freight { name: \"unit-kit\", version: \"2.0.0\" }");
    write(&base.join("unit-kit/src/lib.carriage"), "carriage unit_kit;\npub fn twice(x: i64) -> i64 { x + x }\n");
    let r = run_in(Which::Train, tool, &base.join("app"), None, &["depart", "-q"]);
    assert_eq!(r.out.replace("\r\n", "\n"), "42\n", "{}", r.err);
    let lock = std::fs::read_to_string(base.join("app/freight.lock")).unwrap();
    assert!(lock.contains("name = \"unit-kit\"\nversion = \"2.0.0\"\npath = \"../unit-kit\""), "{lock}");
    let _ = std::fs::remove_dir_all(base);
}

#[test]
fn a_library_is_a_package_to_its_own_tickets_and_programs() {
    let Some(tool) = tool() else { return };
    let base = scratch("ownlib");
    let project = |dir: &Path| {
        write(&dir.join("manifest.freight"), "freight { name: \"unit-kit\", version: \"0.1.0\" }");
        write(&dir.join("src/lib.carriage"), "carriage unit_kit;\npub fn twice(x: i64) -> i64 { x + x }\n");
        write(&dir.join("src/main.train"), "board unit_kit;\ndepart { say(unit_kit.twice(21)); }\n");
        write(
            &dir.join("tests/kit.ticket"),
            "board unit_kit;\nfn test_twice() { assert(unit_kit.twice(4) == 8); }\ndepart {}\n",
        );
    };
    let (a, b) = (base.join("rust"), base.join("train"));
    project(&a);
    project(&b);
    for args in [&["test"][..], &["depart", "-q"]] {
        let ra = run_in(Which::Rust, tool, &a, None, args);
        let rb = run_in(Which::Train, tool, &b, None, args);
        assert_eq!(ra.code, 0, "{args:?}: {}", ra.err);
        assert_eq!(rb.code, 0, "{args:?}: {}", rb.err);
        assert_eq!(ra.out.replace("\r\n", "\n"), rb.out.replace("\r\n", "\n"), "{args:?}");
    }
    let rb = run_in(Which::Train, tool, &b, None, &["test"]);
    assert!(rb.err.contains("tests/kit.ticket::test_twice ... punched"), "{}", rb.err);
    let rb = run_in(Which::Train, tool, &b, None, &["depart", "-q"]);
    assert_eq!(rb.out.replace("\r\n", "\n"), "42\n", "{}", rb.err);
    // A project without `src/lib.carriage` is no package: the name stays free.
    std::fs::remove_file(b.join("src/lib.carriage")).unwrap();
    let rb = run_in(Which::Train, tool, &b, None, &["depart", "-q"]);
    assert_ne!(rb.code, 0, "{}", rb.out);
    let _ = std::fs::remove_dir_all(base);
}

/// A carriage with a variant for the platform is loaded from the variant, in a
/// project's own carriages and in a package's `lib.carriage` (D-101), and two
/// carriages may import the same C function.
#[test]
fn platform_carriages_and_shared_imports_in_a_project() {
    let Some(tool) = tool() else { return };
    let base = scratch("platform");
    let host = if cfg!(windows) {
        "windows"
    } else if cfg!(target_os = "macos") {
        "macos"
    } else {
        "linux"
    };
    let other = if host == "linux" { "windows" } else { "linux" };
    let import = "unsafe extern \"C\" fn abs(value: i32) -> i32;\n";
    let project = |dir: &Path| {
        write(&dir.join("manifest.freight"), "freight { name: \"plat-kit\", version: \"0.1.0\" }");
        // The plain library would not compile: only the variant is read.
        write(&dir.join("src/lib.carriage"), "carriage plat_kit;\npub fn where_from() -> i64 { nothing }\n");
        write(
            &dir.join(format!("src/lib.{host}.carriage")),
            &format!("carriage plat_kit;\n{import}pub fn where_from() -> i32 {{ unsafe(\"abs of a small number\") {{ abs(-7) }} }}\n"),
        );
        write(
            &dir.join("src/gauge.carriage"),
            &format!("carriage gauge;\n{import}pub fn level() -> i32 {{ unsafe(\"abs of a small number\") {{ abs(-1) }} }}\n"),
        );
        write(&dir.join(format!("src/gauge.{other}.carriage")), "carriage gauge;\npub fn level() -> i32 { 99 }\n");
        write(
            &dir.join("src/main.train"),
            "board plat_kit;\nboard gauge;\ndepart { say(plat_kit.where_from()); say(gauge.level()); }\n",
        );
    };
    let (a, b) = (base.join("rust"), base.join("train"));
    project(&a);
    project(&b);
    let ra = run_in(Which::Rust, tool, &a, None, &["depart", "-q"]);
    let rb = run_in(Which::Train, tool, &b, None, &["depart", "-q"]);
    assert_eq!(ra.code, 0, "{}", ra.err);
    assert_eq!(rb.code, 0, "{}", rb.err);
    assert_eq!(ra.out.replace("\r\n", "\n"), "7\n1\n", "{}", ra.err);
    assert_eq!(rb.out.replace("\r\n", "\n"), "7\n1\n", "{}", rb.err);
    let _ = std::fs::remove_dir_all(base);
}

/// Every file under `dir` (but not `build/`), as `path\ncontents\n`, sorted.
fn tree(dir: &Path) -> String {
    fn walk(dir: &Path, root: &Path, out: &mut Vec<(String, Vec<u8>)>) {
        let Ok(entries) = std::fs::read_dir(dir) else { return };
        for entry in entries.flatten() {
            let path = entry.path();
            let rel = path.strip_prefix(root).unwrap().to_string_lossy().replace('\\', "/");
            if rel == "build" {
                continue;
            }
            if path.is_dir() {
                walk(&path, root, out);
            } else {
                out.push((rel, std::fs::read(&path).unwrap_or_else(|e| e.to_string().into_bytes())));
            }
        }
    }
    let mut files = Vec::new();
    walk(dir, dir, &mut files);
    files.sort();
    files.iter().map(|(rel, bytes)| format!("{rel}\n{}\n", String::from_utf8_lossy(bytes).escape_debug())).collect()
}

/// Runs each of `steps` in two copies of a project (`make` writes one), with
/// the Rust tool and the Train tool, and requires the same output, exit
/// status and files after every step. Returns the Train tool's runs.
fn same_steps(tool: &Tool, name: &str, make: &dyn Fn(&Path), steps: &[&[&str]]) -> Vec<Run> {
    let base = scratch(name);
    let (a, b) = (base.join("rust"), base.join("train"));
    make(&a);
    make(&b);
    let mut runs = Vec::new();
    for args in steps {
        let ra = run_in(Which::Rust, tool, &a, None, args);
        let rb = run_in(Which::Train, tool, &b, None, args);
        assert_eq!(ra.code, rb.code, "{args:?}: exit status\nrust: {}\ntrain: {}", ra.err, rb.err);
        assert_eq!(norm(&ra.err, &[&a]), norm(&rb.err, &[&b]), "{args:?}: messages differ");
        assert_eq!(norm(&ra.out, &[&a]), norm(&rb.out, &[&b]), "{args:?}: output differs");
        assert_eq!(tree(&a), tree(&b), "{args:?}: files differ");
        runs.push(rb);
    }
    let _ = std::fs::remove_dir_all(base);
    runs
}

#[test]
fn fmt_rewrites_and_reports_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    let project = |dir: &Path| {
        write(&dir.join("manifest.freight"), "freight { name: \"rail\", version: \"0.1.0\" }");
        write(&dir.join("src/main.train"), "depart {\nsay( 1 );\n   let v=[1,2 , 3];\n}\n");
        // Formatted already but with CRLF line ends: left alone.
        write(&dir.join("src/deep/a.carriage"), "carriage deep.a;\r\npub fn f() -> i64 {\r\n    1\r\n}\r\n");
        write(&dir.join("src/b.carriage"), "carriage b;\r\npub fn f()->i64{\r\n 1\r\n}\r\n");
        // Files that do not lex are skipped with the lexer's message.
        write(&dir.join("src/bad.train"), "depart { say(\"unterminated); }\n");
        write(&dir.join("tests/more/odd.ticket"), "depart { let x = 1 $ 2; }\n");
        // Not sources: no extension (a dot file), another extension.
        write(&dir.join("src/.train"), "depart {say(2);}\n");
        write(&dir.join("src/notes.txt"), "depart {say(2);}\n");
        write(&dir.join("src/x.train.bak"), "depart {say(2);}\n");
        write(&dir.join("src/.hidden/h.train"), "depart {say(2);}\n");
        write(&dir.join("tests/uni.ticket"), "// caf\u{e9} \u{2713}\ndepart {say(\"h\u{e9}\");}\n");
        write(&dir.join("tests/empty.ticket"), "");
        // Outside src/ and tests/: never touched.
        write(&dir.join("other/skip.train"), "depart {say(2);}\n");
    };
    for steps in [
        &[&["fmt", "--check"][..], &["fmt", "--check", "-q"], &["fmt"], &["fmt"], &["fmt", "--check"]][..],
        &[&["fmt", "-q"][..], &["fmt", "--check", "--quiet"]],
    ] {
        let runs = same_steps(tool, "fmt", &project, steps);
        assert_eq!(runs[0].code, 1, "{}", runs[0].err);
    }
    let runs = same_steps(tool, "fmt-once", &project, &[&["fmt", "--check"], &["fmt"], &["fmt", "--check"]]);
    assert!(runs[0].err.contains("would reformat src/main.train"), "{}", runs[0].err);
    assert!(runs[0].err.contains("8 file(s) checked, 5 need formatting."), "{}", runs[0].err);
    assert!(runs[1].err.contains("train fmt: skipped src/bad.train: T0002"), "{}", runs[1].err);
    assert!(runs[1].err.contains("8 file(s) checked, 5 reformatted."), "{}", runs[1].err);
    assert!(runs[2].err.contains("8 file(s) checked, 0 need formatting."), "{}", runs[2].err);

    // A clean project: status 0. No sources at all: nothing checked.
    let clean = |dir: &Path| {
        write(&dir.join("manifest.freight"), "freight { name: \"rail\", version: \"0.1.0\" }");
        write(&dir.join("src/main.train"), "depart {\n    say(1);\n}\n");
    };
    let runs = same_steps(tool, "fmt-clean", &clean, &[&["fmt", "--check"], &["fmt"]]);
    assert_eq!((runs[0].code, runs[1].code), (0, 0));
    let bare = |dir: &Path| write(&dir.join("manifest.freight"), "freight { name: \"rail\", version: \"0.1.0\" }");
    let runs = same_steps(tool, "fmt-bare", &bare, &[&["fmt"]]);
    assert!(runs[0].err.contains("0 file(s) checked, 0 reformatted."), "{}", runs[0].err);

    // A file that is not UTF-8 stops the run with a tool error; the files
    // before it were already rewritten, as by the Rust tool.
    let binary = |dir: &Path| {
        clean(dir);
        write(&dir.join("src/a.train"), "depart {say(2);}\n");
        std::fs::write(dir.join("src/zz.train"), b"// bad \xff\xfe\ndepart {}\n").unwrap();
    };
    let runs = same_steps(tool, "fmt-binary", &binary, &[&["fmt"]]);
    assert_eq!(runs[0].code, 2);
    assert!(runs[0].err.contains("cannot read `src/zz.train`: stream did not contain valid UTF-8"), "{}", runs[0].err);
    // No project.
    let nothing = |dir: &Path| std::fs::create_dir_all(dir).unwrap();
    let base = scratch("fmt-none");
    nothing(&base);
    let (ra, rb) =
        (run_in(Which::Rust, tool, &base, None, &["fmt"]), run_in(Which::Train, tool, &base, None, &["fmt"]));
    assert_eq!((ra.code, rb.code), (2, 2));
    assert_eq!(ra.err, rb.err);
    let _ = std::fs::remove_dir_all(base);
}

/// `trainfmt` (selfhost/src/trainfmt.train), built from the seeds beside the
/// tool by the same `trainself`.
fn trainfmt(tool: &Tool) -> &'static Path {
    static FMT: OnceLock<PathBuf> = OnceLock::new();
    FMT.get_or_init(|| {
        let root = repo();
        let path = tool.home.join(locomotive::exe_name("trainfmt"));
        let fs_platform = if cfg!(windows) { "fs_windows.ll" } else { "fs_unix.ll" };
        let trainself = tool.home.join(locomotive::exe_name("trainself"));
        let mut compile = if cfg!(unix) {
            let mut c = Command::new("sh");
            c.arg("-c").arg("ulimit -s unlimited 2>/dev/null; exec \"$0\" \"$@\"").arg(&trainself);
            c
        } else {
            Command::new(&trainself)
        };
        compile
            .arg(root.join("selfhost/src/trainfmt.train"))
            .arg("-o")
            .arg(&path)
            .env_remove("TRAIN_RAILWAY")
            .env_remove("TRAIN_RT")
            .env("TRAIN_CORE", root.join("core"))
            .env("TRAIN_CLANG", &tool.clang);
        if native_backend() {
            compile.args(["--backend", "native"]);
        }
        for name in ["fs.ll", fs_platform, "io.ll", "cli.ll"] {
            compile.arg("--link").arg(tool.home.join("rt").join(name));
        }
        if cfg!(windows) {
            compile.arg("--link").arg("-Wl,/STACK:268435456");
        }
        let built = compile.output().unwrap();
        assert!(
            built.status.success(),
            "trainself could not build trainfmt.train: {}{}",
            String::from_utf8_lossy(&built.stdout),
            String::from_utf8_lossy(&built.stderr)
        );
        path
    })
}

/// Runs `train fmt ARGS` in a copy of a project made by `make`, and
/// `trainfmt` with `fmt_args` in another, and requires the same exit status,
/// messages (with `trainfmt` read as `train fmt`) and files. Returns the
/// results of the Rust tool.
fn fmt_same(tool: &Tool, name: &str, make: &dyn Fn(&Path), rust_args: &[&str], fmt_args: &[&str]) -> Run {
    let base = scratch(name);
    let (a, b) = (base.join("rust"), base.join("trainfmt"));
    make(&a);
    make(&b);
    let ra = run_in(Which::Rust, tool, &a, None, rust_args);
    let out = Command::new(trainfmt(tool)).current_dir(&b).args(fmt_args).env("NO_COLOR", "1").output().unwrap();
    let code = out.status.code().unwrap_or(-1);
    let err = String::from_utf8_lossy(&out.stderr)
        .replace("trainfmt: skipped ", "train fmt: skipped ")
        .replace("trainfmt: ", "train: ");
    let label = format!("{name} {fmt_args:?}");
    assert_eq!(ra.code, code, "{label}: exit status\nrust: {}\ntrainfmt: {err}", ra.err);
    assert_eq!(norm(&ra.err, &[&a]), norm(&err, &[&b]), "{label}: messages differ");
    assert_eq!(ra.out, String::from_utf8_lossy(&out.stdout), "{label}: output differs");
    assert_eq!(tree(&a), tree(&b), "{label}: files differ");
    let _ = std::fs::remove_dir_all(base);
    ra
}

#[test]
fn trainfmt_formats_a_project_like_train_fmt() {
    let Some(tool) = tool() else { return };
    let manifest = |dir: &Path| write(&dir.join("manifest.freight"), "freight { name: \"rail\", version: \"0.1.0\" }");
    let project = |dir: &Path| {
        manifest(dir);
        write(&dir.join("src/main.train"), "depart {\nsay( 1 );\n   let v=[1,2 , 3];\n}\n");
        write(&dir.join("src/deep/a.carriage"), "carriage deep.a;\r\npub fn f() -> i64 {\r\n    1\r\n}\r\n");
        write(&dir.join("src/b.carriage"), "carriage b;\r\npub fn f()->i64{\r\n 1\r\n}\r\n");
        write(&dir.join("src/bad.train"), "depart { say(\"unterminated); }\n");
        write(&dir.join("tests/more/odd.ticket"), "depart { let x = 1 $ 2; }\n");
        write(&dir.join("src/.train"), "depart {say(2);}\n");
        write(&dir.join("src/notes.txt"), "depart {say(2);}\n");
        write(&dir.join("src/x.train.bak"), "depart {say(2);}\n");
        write(&dir.join("src/.hidden/h.train"), "depart {say(2);}\n");
        write(&dir.join("tests/uni.ticket"), "// caf\u{e9} \u{2713}\ndepart {say(\"h\u{e9}\");}\n");
        write(&dir.join("tests/empty.ticket"), "");
        write(&dir.join("tests/nonl.ticket"), "depart {say(1);}");
        write(&dir.join("other/skip.train"), "depart {say(2);}\n");
    };
    // No arguments: the project, like `train fmt`, also from a subdirectory.
    for (rust, ours) in [
        (&["fmt", "--check"][..], &["--check"][..]),
        (&["fmt", "--check", "-q"], &["--check", "-q"]),
        (&["fmt"], &[]),
        (&["fmt", "-q"], &["--quiet"]),
    ] {
        let r = fmt_same(tool, "tf-project", &project, rust, ours);
        assert!(r.code == 1 || r.code == 0);
    }
    // Directories named on the command line are walked in the same order.
    let r = fmt_same(tool, "tf-dirs", &project, &["fmt", "--check"], &["--check", "src", "tests"]);
    assert_eq!(r.code, 1);
    assert!(r.err.contains("would reformat src/main.train"), "{}", r.err);
    assert!(r.err.contains("9 file(s) checked, 6 need formatting."), "{}", r.err);
    let r = fmt_same(tool, "tf-dirs-write", &project, &["fmt"], &["src", "tests"]);
    assert!(r.err.contains("train fmt: skipped src/bad.train: T0002"), "{}", r.err);
    // Lexer differences: floats, integers beyond u64 (accepted up to u128),
    // hexadecimal and malformed literals.
    for (i, text) in [
        "depart { let x = 1e999; }\n",
        "depart { let x = 18446744073709551616; }\n",
        "depart { let x=340282366920938463463374607431768211455; }\n",
        "depart { let x = 340282366920938463463374607431768211456; }\n",
        "depart { let x = 0000_340282366920938463463374607431768211455; }\n",
        "depart { let x = 99999999999999999999999.5; let y=1e-999; }\n",
        "depart { let x = 0xFF; }\n",
        "depart { let x = 1e; let y = 18446744073709551616; }\n",
        "depart { let y = 18446744073709551616; let x = 1e; }\n",
        "depart { let x = 18446744073709551616u8; }\n",
        "depart { let x = 1.e5; let z = 1__0; let w = 0..5; }\n",
    ]
    .iter()
    .enumerate()
    {
        let make = |dir: &Path| {
            manifest(dir);
            write(&dir.join("src/main.train"), text);
        };
        fmt_same(tool, &format!("tf-lex{i}"), &make, &["fmt"], &[]);
    }
    // A file that is not UTF-8 stops the run with a tool error.
    let binary = |dir: &Path| {
        manifest(dir);
        write(&dir.join("src/a.train"), "depart {say(2);}\n");
        std::fs::write(dir.join("src/zz.train"), b"// bad \xff\xfe\ndepart {}\n").unwrap();
    };
    let r = fmt_same(tool, "tf-binary", &binary, &["fmt"], &[]);
    assert_eq!(r.code, 2);
    assert!(r.err.contains("cannot read `src/zz.train`: stream did not contain valid UTF-8"), "{}", r.err);
    // Only a project's `src/` and `tests/`: none present, nothing checked.
    let r = fmt_same(tool, "tf-bare", &manifest, &["fmt"], &[]);
    assert!(r.err.contains("0 file(s) checked, 0 reformatted."), "{}", r.err);
    // No project, a broken manifest.
    let r = fmt_same(tool, "tf-none", &|d| std::fs::create_dir_all(d).unwrap(), &["fmt"], &[]);
    assert_eq!(r.code, 2);
    let broken = |dir: &Path| write(&dir.join("manifest.freight"), "freight { name: ");
    let r = fmt_same(tool, "tf-broken", &broken, &["fmt"], &[]);
    assert_eq!(r.code, 2);
    // A dependency that cannot be resolved is a project error too.
    let missing = |dir: &Path| {
        write(
            &dir.join("manifest.freight"),
            "freight { name: \"a\", version: \"0.1.0\", dependencies { nope { path: \"../nope\" } } }",
        )
    };
    let r = fmt_same(tool, "tf-dep", &missing, &["fmt"], &[]);
    assert_eq!(r.code, 2);
    // Unreadable and dangling files: the same tool error as `train fmt`.
    #[cfg(unix)]
    {
        use std::os::unix::fs::PermissionsExt;
        let locked = |dir: &Path| {
            manifest(dir);
            write(&dir.join("src/a.train"), "depart {say(2);}\n");
            write(&dir.join("src/u.train"), "depart {say(3);}\n");
            std::fs::set_permissions(dir.join("src/u.train"), std::fs::Permissions::from_mode(0o000)).unwrap();
        };
        let probe = scratch("tf-probe");
        std::fs::create_dir_all(&probe).unwrap();
        std::fs::write(probe.join("f"), "x").unwrap();
        std::fs::set_permissions(probe.join("f"), std::fs::Permissions::from_mode(0o000)).unwrap();
        let is_root = std::fs::read(probe.join("f")).is_ok();
        if !is_root {
            let r = fmt_same(tool, "tf-locked", &locked, &["fmt"], &[]);
            assert_eq!(r.code, 2);
            assert!(r.err.contains("Permission denied (os error 13)"), "{}", r.err);
        }
        let dangling = |dir: &Path| {
            manifest(dir);
            write(&dir.join("src/a.train"), "depart {say(2);}\n");
            std::os::unix::fs::symlink("nowhere", dir.join("src/z.train")).unwrap();
        };
        let r = fmt_same(tool, "tf-dangling", &dangling, &["fmt"], &[]);
        assert_eq!(r.code, 2);
    }
}

/// A project whose two carriages have every kind of lint.
fn linty(dir: &Path) {
    write(&dir.join("manifest.freight"), "freight { name: \"linty\", version: \"0.1.0\" }");
    write(
        &dir.join("src/main.train"),
        "board util;\n\nstruct point { x: i64 }\n\nfn BadName(a: i64) -> i64 {\n    let unused = 3;\n    let mut never = 4;\n    let mut both = 5;\n    if (a == 1) == true { return never; }\n    if (a != 2) == false { return 0; }\n    // caf\u{e9}: a comment with wide characters before the next finding\n    let s = \"h\u{e9}\"; let gone = 1;\n    say(s);\n    a\n}\n\ndepart {\n    let p = point { x: 1 };\n    say(BadName(p.x));\n    say(util.three());\n}\n",
    );
    write(
        &dir.join("src/util.carriage"),
        "carriage util;\npub fn three() -> i32 {\n    let mut y: i32 = 3;\n    y\n}\n",
    );
    // Not boarded by the program: never inspected.
    write(&dir.join("src/stray.carriage"), "carriage stray;\npub fn f() -> i64 {\n    let mut z = 1;\n    z\n}\n");
}

#[test]
fn lint_reports_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    let runs = same_steps(
        tool,
        "lint",
        &linty,
        &[
            &["lint"],
            &["lint", "-q"],
            &["lint", "--verbose"],
            &["lint", "--professional"],
            &["lint", "--professional", "--strict", "-q"],
            &["lint", "--strict"],
            &["lint", "--color", "always"],
            &["lint", "--color", "always", "--professional"],
            &["lint", "--message-format", "json"],
            &["lint", "--message-format", "json", "--strict"],
        ],
    );
    assert_eq!(runs[0].code, 0);
    assert!(runs[0].err.contains("CAUTION [L0001]: variable `unused` is never used"), "{}", runs[0].err);
    assert!(runs[0].err.contains("  --> ./src/util.carriage:3:13"), "{}", runs[0].err);
    assert!(runs[0].err.contains("`train repair` can fix"), "{}", runs[0].err);
    assert!(!runs[0].err.contains("stray"), "{}", runs[0].err);
    assert_eq!(runs[5].code, 1);
    assert!(runs[8].err.lines().all(|l| l.starts_with("{\"code\":\"L000")), "{}", runs[8].err);

    // Nothing to report, with and without --strict.
    let clean = |dir: &Path| {
        write(&dir.join("manifest.freight"), "freight { name: \"clean\", version: \"0.1.0\" }");
        write(&dir.join("src/main.train"), "depart {\n    say(1);\n}\n");
    };
    let runs = same_steps(tool, "lint-clean", &clean, &[&["lint"], &["lint", "--strict", "--professional"]]);
    assert!(runs[0].err.contains("Inspector found nothing to report."), "{}", runs[0].err);
    assert_eq!(runs[1].code, 0);

    // Lints in a path dependency are not this project's: only `app` is
    // inspected, in both tools.
    let (a, b, ra, rb) = both(
        tool,
        "lint-deps",
        &|ws| {
            write(
                &ws.join("geo/src/lib.carriage"),
                "carriage geo;\n\nboard units;\n\npub fn double(x: i64) -> i64 {\n    let mut twice = units.scale(x, 2);\n    twice\n}\n",
            );
            write(
                &ws.join("app/src/main.train"),
                "board geo;\nboard geo.shapes;\n\ndepart {\n    let mut side = geo.double(3);\n    say(shapes.square(side));\n}\n",
            );
        },
        &["lint", "-q"],
    );
    assert_same_failure("lint with dependencies", &a, &b, &ra.join("app"), &rb.join("app"));
    assert!(b.err.contains("variable `side`") && !b.err.contains("twice"), "{}", b.err);
    let _ = std::fs::remove_dir_all(ra.parent().unwrap());

    // A program that does not compile: status 1 and the compiler's code from
    // both, no Inspector summary.
    let broken = |dir: &Path| {
        linty(dir);
        write(&dir.join("src/util.carriage"), "carriage util;\npub fn three() -> i32 {\n    true\n}\n");
    };
    let base = scratch("lint-broken");
    broken(&base);
    for which in [Which::Rust, Which::Train] {
        let r = run_in(which, tool, &base, None, &["lint"]);
        assert_eq!(r.code, 1, "{}", r.err);
        assert!(r.err.contains("T0021") && r.err.contains("Departure cancelled."), "{}", r.err);
        assert!(!r.err.contains("Inspector") && !r.err.contains("L000"), "{}", r.err);
    }
    let _ = std::fs::remove_dir_all(base);
}

#[test]
fn repair_applies_the_same_fixes_as_the_rust_tool() {
    let Some(tool) = tool() else { return };
    // The Rust tool lists the repaired files in hash order, so the lines are
    // compared sorted; the files themselves must be the same bytes.
    let base = scratch("repair");
    let (a, b) = (base.join("rust"), base.join("train"));
    linty(&a);
    linty(&b);
    let before = tree(&b);
    for (args, changes) in [
        (&["repair", "--dry-run"][..], false),
        (&["repair"], true),
        (&["repair"], false),
        (&["repair", "--dry-run"], false),
        (&["lint", "--strict", "-q"], false),
    ] {
        let was = tree(&b);
        let ra = run_in(Which::Rust, tool, &a, None, args);
        let rb = run_in(Which::Train, tool, &b, None, args);
        assert_eq!(ra.code, rb.code, "{args:?}\nrust: {}\ntrain: {}", ra.err, rb.err);
        let sorted = |r: &Run, root: &Path| {
            let text = norm(&r.err, &[root]);
            let mut lines: Vec<&str> = text.lines().collect();
            if args[0] == "repair" {
                lines.sort();
            }
            lines.join("\n")
        };
        assert_eq!(sorted(&ra, &a), sorted(&rb, &b), "{args:?}");
        assert_eq!(tree(&a), tree(&b), "{args:?}: files differ");
        assert_eq!(tree(&b) != was, changes, "{args:?}");
    }
    let after = tree(&b);
    assert_ne!(before, after);
    assert!(after.contains("let _unused = 3;") && after.contains("let never = 4;"), "{after}");
    assert!(after.contains("let _both = 5;") && after.contains("let y: i32 = 3;"), "{after}");
    // The file the program does not board is not repaired.
    assert!(after.contains("let mut z = 1;"), "{after}");
    let again = run_in(Which::Train, tool, &b, None, &["repair"]);
    assert_eq!(again.err.replace("\r\n", "\n"), "Nothing to repair.\n");

    // A program that does not compile is left alone, with the same message.
    for dir in [&a, &b] {
        write(
            &dir.join("src/util.carriage"),
            "carriage util;\npub fn three() -> i32 {\n    let mut y = true;\n    y\n}\n",
        );
    }
    let was = tree(&b);
    let ra = run_in(Which::Rust, tool, &a, None, &["repair"]);
    let rb = run_in(Which::Train, tool, &b, None, &["repair"]);
    assert_eq!((ra.code, rb.code), (1, 1), "{}{}", ra.err, rb.err);
    let last = |r: &Run| r.err.replace('\r', "").lines().last().unwrap_or_default().to_string();
    assert_eq!(last(&ra), "train repair: fix the compile errors above first; nothing was changed.");
    assert_eq!(last(&ra), last(&rb));
    assert!(rb.err.contains("T0021"), "{}", rb.err);
    assert_eq!(tree(&b), was);

    // A closure bound with `let` is lowered by both parsers, so both tools
    // repair such a file the same way.
    let other = "carriage other;\npub fn one() -> i64 {\n    let mut k = 1;\n    k\n}\n";
    let (ca, cb) = (base.join("closure-rust"), base.join("closure-train"));
    for dir in [&ca, &cb] {
        write(&dir.join("manifest.freight"), "freight { name: \"closure\", version: \"0.1.0\" }");
        write(
            &dir.join("src/main.train"),
            "board other;\ndepart {\n    let f = |x: i64| x + 1;\n    let mut unused = 2;\n    say(f(2) + other.one());\n}\n",
        );
        write(&dir.join("src/other.carriage"), other);
    }
    let was = tree(&cb);
    let ra = run_in(Which::Rust, tool, &ca, None, &["repair"]);
    let rb = run_in(Which::Train, tool, &cb, None, &["repair"]);
    assert_eq!((ra.code, rb.code), (0, 0), "{}{}", ra.err, rb.err);
    assert_eq!(tree(&ca), tree(&cb));
    assert_ne!(tree(&cb), was);

    // Tasks, `track` groups, `cancel` and signals are lowered by both parsers
    // and linted the same way, so both tools lint and repair such projects
    // identically. (The Train tool still refuses a project containing a file
    // its linter reports unsupported, but no known input reaches that path.)
    let projects = [
        (
            "tracked",
            "board other;\nasync fn sq(n: i64) -> i64 { n * n }\ndepart {\n    track {\n        let a = sq(2);\n        let spare = sq(3);\n    }\n    let mut unused = 2;\n    say(a + other.one());\n}\n",
        ),
        (
            "tasks",
            "board other;\nsignal ready: bool;\nsignal count: i64;\nasync fn put(n: i64) -> i64 {\n    let mut sent = n;\n    emit count(sent);\n    emit ready(true);\n    n\n}\nasync fn get(n: i64) -> i64 {\n    let ok = listen ready();\n    if ok == true {\n        return listen count() + n;\n    }\n    0\n}\nasync fn slow(n: i64) -> i64 {\n    if cancelled() == false {\n        return n;\n    }\n    0\n}\ndepart {\n    let p = spawn put(1);\n    let mut unused = 2;\n    let s = spawn slow(2);\n    cancel s;\n    let mut got = await get(1);\n    say(\"{await p} {(got == 2) == true}\");\n    say(other.one());\n}\n",
        ),
    ];
    for (name, main) in projects {
        let (ta, tb) = (base.join(format!("{name}-rust")), base.join(format!("{name}-train")));
        for dir in [&ta, &tb] {
            write(&dir.join("manifest.freight"), &format!("freight {{ name: \"{name}\", version: \"0.1.0\" }}"));
            write(&dir.join("src/main.train"), main);
            write(&dir.join("src/other.carriage"), other);
        }
        let before = tree(&tb);
        for (args, changes) in [(&["lint"][..], false), (&["repair"], true), (&["lint", "--strict", "-q"], false)] {
            let was = tree(&tb);
            let ra = run_in(Which::Rust, tool, &ta, None, args);
            let rb = run_in(Which::Train, tool, &tb, None, args);
            assert_eq!(ra.code, rb.code, "{name} {args:?}\nrust: {}\ntrain: {}", ra.err, rb.err);
            let sorted = |r: &Run, root: &Path| {
                let text = norm(&r.err, &[root]);
                let mut lines: Vec<&str> = text.lines().collect();
                if args[0] == "repair" {
                    lines.sort();
                }
                lines.join("\n")
            };
            assert_eq!(sorted(&ra, &ta), sorted(&rb, &tb), "{name} {args:?}");
            assert!(!rb.err.contains("cannot inspect"), "{name} {args:?}: {}", rb.err);
            assert_eq!(tree(&ta), tree(&tb), "{name} {args:?}: files differ");
            assert_eq!(tree(&tb) != was, changes, "{name} {args:?}");
        }
        let after = tree(&tb);
        assert_ne!(before, after, "{name}");
        assert!(after.contains("let _unused = 2;"), "{after}");
    }
    let _ = std::fs::remove_dir_all(base);
}

/// The JSON diagnostics on standard error, whole: the Train-written compiler
/// carries trainc's labels and notes.
fn json_diagnostics(r: &Run, _root: &Path) -> Vec<serde_json::Value> {
    // The lines are parsed as they are: files are relative to the project
    // (`./src/...`), so the two workspaces already agree.
    r.err
        .replace('\r', "")
        .lines()
        .map(|line| {
            let mut v: serde_json::Value = serde_json::from_str(line).unwrap_or_else(|e| panic!("{e}: {line:?}"));
            let o = v.as_object_mut().unwrap();
            let keys: Vec<&str> = o.keys().map(String::as_str).collect();
            assert_eq!(
                keys,
                [
                    "code",
                    "column",
                    "end_column",
                    "end_line",
                    "file",
                    "help",
                    "label",
                    "line",
                    "message",
                    "notes",
                    "severity",
                    "span"
                ],
                "{line}"
            );
            assert!(line.starts_with("{\"code\":") && line.ends_with("}}"), "{line}");
            v
        })
        .collect()
}

#[test]
fn json_messages_have_the_rust_tools_shape() {
    let Some(tool) = tool() else { return };
    let project = |dir: &Path| {
        write(&dir.join("manifest.freight"), "freight { name: \"jsonish\", version: \"0.1.0\" }");
        write(
            &dir.join("src/main.train"),
            "board util;\n\ndepart {\n    let x: i64 = \"a \\\"quoted\\\" caf\u{e9}\";\n    say(util.three() + nope);\n}\n",
        );
        write(
            &dir.join("src/util.carriage"),
            "carriage util;\npub fn three() -> i32 {\n    let y: bool = 3;\n    3\n}\n",
        );
        write(
            &dir.join("tests/good.ticket"),
            "fn test_one() { assert(1 == 1); }\nfn test_two() { assert(1 == 2); }\ndepart {}\n",
        );
        write(&dir.join("tests/bad.ticket"), "depart { let b: bool = 1; }\n");
    };
    let base = scratch("json");
    let (a, b) = (base.join("rust"), base.join("train"));
    project(&a);
    project(&b);
    // Type errors in two files: the same objects, in the same order, on
    // standard error and nothing else (no progress, no summary).
    for args in [
        &["inspect", "--message-format", "json"][..],
        &["assemble", "--message-format", "json"],
        &["depart", "--message-format", "json"],
        &["lint", "--message-format", "json"],
        &["inspect", "--message-format", "json", "--professional", "--verbose"],
    ] {
        let ra = run_in(Which::Rust, tool, &a, None, args);
        let rb = run_in(Which::Train, tool, &b, None, args);
        assert_eq!((ra.code, rb.code), (1, 1), "{args:?}: {}{}", ra.err, rb.err);
        assert_eq!(json_diagnostics(&ra, &a), json_diagnostics(&rb, &b), "{args:?}");
        assert_eq!(json_diagnostics(&rb, &b).len(), 3);
        assert_eq!((ra.out.as_str(), rb.out.as_str()), ("", ""));
    }
    let rb = run_in(Which::Train, tool, &b, None, &["inspect", "--message-format", "json"]);
    assert!(rb.err.contains("\"file\":\"./src/util.carriage\""), "{}", rb.err);
    assert!(rb.err.contains("\"severity\":\"error\"") && rb.err.contains("\"help\":null"), "{}", rb.err);
    // `repair` on a program with errors: the diagnostics, then its message.
    let ra = run_in(Which::Rust, tool, &a, None, &["repair", "--message-format", "json"]);
    let rb = run_in(Which::Train, tool, &b, None, &["repair", "--message-format", "json"]);
    assert_eq!((ra.code, rb.code), (1, 1));
    assert_eq!(ra.err.lines().last(), rb.err.lines().last());
    assert_eq!(ra.err.lines().count(), rb.err.lines().count());

    // Tickets: one object per case on standard output; the diagnostics of a
    // ticket that does not compile on standard error; no summary.
    for dir in [&a, &b] {
        write(&dir.join("src/main.train"), "depart { say(1); }\n");
        std::fs::remove_file(dir.join("src/util.carriage")).unwrap();
    }
    let ra = run_in(Which::Rust, tool, &a, None, &["test", "--message-format", "json"]);
    let rb = run_in(Which::Train, tool, &b, None, &["test", "--message-format", "json"]);
    assert_eq!((ra.code, rb.code), (1, 1), "{}{}", ra.err, rb.err);
    assert_eq!(json_diagnostics(&ra, &a), json_diagnostics(&rb, &b));
    assert_eq!(json_diagnostics(&rb, &b)[0]["file"], "./tests/bad.ticket");
    let cases = |r: &Run| -> Vec<String> {
        r.out
            .replace('\r', "")
            .lines()
            // The reason of a failed run quotes the panic message, which the
            // two compilers' programs word alike but locate differently.
            .map(|l| l.split(",\"reason\":\"exited").next().unwrap().to_string())
            .collect()
    };
    assert_eq!(cases(&ra), cases(&rb));
    assert_eq!(
        cases(&rb),
        [
            "{\"ticket\":\"tests/bad.ticket\",\"status\":\"failed\",\"reason\":\"did not compile\"}",
            "{\"ticket\":\"tests/good.ticket::test_one\",\"status\":\"passed\"}",
            "{\"ticket\":\"tests/good.ticket::test_two\",\"status\":\"failed\"",
        ]
    );
    // A clean program: no output at all.
    for which in [Which::Rust, Which::Train] {
        let dir = if which == Which::Rust { &a } else { &b };
        let r = run_in(which, tool, dir, None, &["inspect", "--message-format", "json"]);
        assert_eq!((r.code, r.err.as_str(), r.out.as_str()), (0, "", ""));
        std::fs::remove_dir_all(dir.join("tests")).unwrap();
        let r = run_in(which, tool, dir, None, &["test", "--message-format", "json"]);
        assert_eq!((r.code, r.err.as_str(), r.out.as_str()), (0, "", ""));
    }
    let _ = std::fs::remove_dir_all(base);
}

#[test]
fn libraries_are_found_and_checked_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    let base = scratch("libs");
    let core = repo().join("core");
    let project = |dir: &Path, railway: bool| {
        write(&dir.join("manifest.freight"), "freight { name: \"libs\", version: \"0.1.0\" }");
        let board = if railway { "board railway.math;\n" } else { "" };
        let call = if railway { "math.abs(0 - 2)" } else { "2" };
        write(
            &dir.join("src/main.train"),
            &format!("{board}fn half(x: i64) -> Result<i64, String> {{\n    if x % 2 == 0 {{ return Result.Ok(x / 2); }}\n    Result.Err(String.from(\"odd\"))\n}}\n\ndepart {{\n    match half({call}) {{\n        Result.Ok(v) => say(v),\n        Result.Err(e) => say(e),\n    }}\n}}\n"),
        );
        // Library directories that cannot be used.
        write(&dir.join("oldcore/core.toml"), "name = \"core\"\nversion = \"9.0.0\"\ncompiler = \"9\"\n");
        std::fs::copy(core.join("prelude.carriage"), dir.join("oldcore/prelude.carriage")).unwrap();
        write(&dir.join("named/core.toml"), "name = \"kernel\"\nversion = \"2.0.0\"\ncompiler = \"2\"\n");
        write(
            &dir.join("keyed/core.toml"),
            "name = \"core\"\nversion = \"2.0.0\"\ncompiler = \"2\"\ncolour = \"red\"\n",
        );
        write(&dir.join("unlisted/core.toml"), "name = \"core\"\nversion = \"1.0.0\"\ncompiler = \" , \"\n");
        std::fs::create_dir_all(dir.join("empty")).unwrap();
        write(&dir.join("oldrail/railway.toml"), "name = \"railway\"\nversion = \"0.1.0\"\ncompiler = \"0.9, 0.8\"\n");
    };
    let (a, b) = (base.join("rust"), base.join("train"));
    let run = |railway: bool, args: &[&str], env: &[(&str, &str)]| -> (Run, Run) {
        let mut out = Vec::new();
        for (which, dir) in [(Which::Rust, &a), (Which::Train, &b)] {
            let _ = std::fs::remove_dir_all(dir);
            project(dir, railway);
            let exe =
                if which == Which::Rust { PathBuf::from(env!("CARGO_BIN_EXE_train")) } else { tool.train.clone() };
            let mut command = Command::new(exe);
            command
                .current_dir(dir)
                .args(args)
                .env("TRAIN_RAILWAY", repo().join("railway"))
                .env_remove("TRAIN_CORE")
                .env("TRAIN_CLANG", &tool.clang)
                .env("NO_COLOR", "1");
            for (name, value) in env {
                command.env(name, value);
            }
            let o = command.output().unwrap();
            out.push(Run {
                code: o.status.code().unwrap_or(-1),
                out: String::from_utf8_lossy(&o.stdout).into_owned(),
                err: String::from_utf8_lossy(&o.stderr).into_owned(),
            });
        }
        let rb = out.pop().unwrap();
        (out.pop().unwrap(), rb)
    };
    let json = ["--message-format", "json"];
    let with = |args: &[&'static str]| -> Vec<&'static str> { args.iter().copied().chain(json).collect() };

    // The program runs with the libraries found without any flag, with a
    // core named by flag or variable, and with Railway disabled when it is
    // not boarded.
    let core_dir = core.to_string_lossy().into_owned();
    for (railway, args, env) in [
        (true, vec!["depart", "-q"], vec![]),
        (true, vec!["depart", "-q", "--core", core_dir.as_str()], vec![]),
        (true, vec!["depart", "-q"], vec![("TRAIN_CORE", core_dir.as_str())]),
        (false, vec!["depart", "-q", "--no-railway"], vec![]),
        // A bad Railway does not matter to a program that does not board it.
        (false, vec!["depart", "-q", "--railway", "nowhere"], vec![]),
        (false, vec!["depart", "-q"], vec![("TRAIN_RAILWAY", "nowhere")]),
        // An empty variable is no variable.
        (true, vec!["depart", "-q"], vec![("TRAIN_CORE", "")]),
    ] {
        let (ra, rb) = run(railway, &args, &env);
        assert_eq!((ra.code, rb.code), (0, 0), "{args:?} {env:?}\nrust: {}\ntrain: {}", ra.err, rb.err);
        assert_eq!(ra.out.replace("\r\n", "\n"), "1\n");
        assert_eq!(rb.out.replace("\r\n", "\n"), "1\n");
    }

    // Every way a library can be unusable is T0089 with the same message
    // and advice from both tools, and status 1.
    for (railway, args, env, needle) in [
        (true, with(&["inspect", "--no-railway"]), vec![], "cannot board `railway.math`: Railway is disabled"),
        (
            true,
            with(&["inspect", "--core", "nowhere"]),
            vec![],
            "the core library directory `nowhere` (from `--core`) does not exist",
        ),
        (false, with(&["inspect"]), vec![("TRAIN_CORE", "nowhere")], "(from `TRAIN_CORE`) does not exist"),
        (
            false,
            with(&["inspect", "--core", "oldcore"]),
            vec![],
            "core library 9.0.0 supports trainc 9, but this is trainc 2.5.12",
        ),
        (false, with(&["inspect", "--core", "named"]), vec![], "`name` is \"kernel\", expected \"core\""),
        (false, with(&["inspect", "--core", "keyed"]), vec![], "line 4: unknown key `colour`"),
        (false, with(&["inspect", "--core", "unlisted"]), vec![], "`compiler` lists no versions"),
        // The flag wins over the variable.
        (false, with(&["inspect", "--core", "oldcore"]), vec![("TRAIN_CORE", core_dir.as_str())], "supports trainc 9"),
        (
            true,
            with(&["inspect", "--railway", "nowhere"]),
            vec![],
            "the Railway directory `nowhere` (from `--railway`) does not exist",
        ),
        (true, with(&["inspect"]), vec![("TRAIN_RAILWAY", "nowhere")], "(from `TRAIN_RAILWAY`) does not exist"),
        (
            true,
            with(&["inspect", "--railway", "oldrail"]),
            vec![],
            "Railway 0.1.0 supports trainc 0.9 or 0.8, but this is trainc 2.5.12",
        ),
        (true, with(&["test", "--railway", "oldrail"]), vec![], "Railway 0.1.0 supports trainc 0.9 or 0.8"),
    ] {
        let (ra, rb) = run(railway, &args, &env);
        if args[0] == "test" {
            // No tickets: nothing is compiled, so nothing is wrong.
            assert_eq!((ra.code, rb.code), (0, 0), "{args:?}");
            continue;
        }
        assert_eq!((ra.code, rb.code), (1, 1), "{args:?} {env:?}\nrust: {}\ntrain: {}", ra.err, rb.err);
        let (ja, jb) = (json_diagnostics(&ra, &a), json_diagnostics(&rb, &b));
        assert_eq!(jb.len(), 1, "{args:?}: {}", rb.err);
        assert_eq!(ja.len(), 1, "{args:?}: {}", ra.err);
        for key in ["code", "message", "help", "file", "line", "column", "severity"] {
            assert_eq!(ja[0][key], jb[0][key], "{args:?} {env:?}: `{key}`");
        }
        assert_eq!(jb[0]["code"], "T0089");
        assert!(jb[0]["message"].as_str().unwrap().contains(needle), "{args:?}: {}", rb.err);
    }
    // A directory without a manifest: the same diagnostic, but the reason
    // the file cannot be read is worded by the operating system in the Rust
    // tool.
    let (ra, rb) = run(false, &with(&["inspect", "--core", "empty"]), &[]);
    assert_eq!((ra.code, rb.code), (1, 1));
    for r in [&ra, &rb] {
        assert!(r.err.contains("\"code\":\"T0089\""), "{}", r.err);
        // (`\` on Windows, escaped in JSON.)
        assert!(
            r.err.replace("\\\\", "/").contains("cannot read the core library manifest `empty/core.toml`: "),
            "{}",
            r.err
        );
        assert!(r.err.contains("A core library directory must contain `core.toml`."), "{}", r.err);
    }
    // In the human form both tools draw the same diagnostic, with the advice.
    let (ra, rb) = run(false, &["inspect", "--core", "nowhere"], &[]);
    assert_eq!(rb.code, 1);
    assert!(rb.err.contains("T0089") && rb.err.contains("(from `--core`) does not exist"), "{}", rb.err);
    assert!(rb.err.contains("    Point `--core` at a directory containing `core.toml`."), "{}", rb.err);
    assert_eq!(ra.err.replace('\r', ""), rb.err.replace('\r', ""));
    assert!(rb.err.contains("Departure cancelled.") && rb.err.contains("1 error, 0 warnings."), "{}", rb.err);
    let (ra, rb) = run(false, &["inspect", "--core", "nowhere", "--professional"], &[]);
    assert!(rb.err.contains("= help: Point `--core` at a directory containing `core.toml`."), "{}", rb.err);
    assert_eq!(ra.err.replace('\r', ""), rb.err.replace('\r', ""));
    // Option errors.
    for args in [&["inspect", "--core"][..], &["inspect", "--no-railway", "--railway"]] {
        let (ra, rb) = run(false, args, &[]);
        assert_eq!((ra.code, rb.code), (64, 64));
        assert_eq!(ra.err.replace('\r', ""), rb.err.replace('\r', ""));
    }
    let _ = std::fs::remove_dir_all(base);
}

/// `--unstable-raw` and `--no-core` reach the compiler in both tools: a
/// program that needs one is refused without it and runs with it.
#[test]
fn compiler_switches_work_in_projects() {
    let Some(tool) = tool() else { return };
    let base = scratch("switches");
    for (name, switch, code) in [
        ("unstable-raw/run-pass/raw_buffer", "--unstable-raw", "T0090"),
        // Its `Option` replaces the prelude's, so it runs either way.
        ("no-core/run-pass/nocore_own_types", "--no-core", ""),
        // Uses `Option`, which is gone with the switch.
        ("no-core/needs-core", "--no-core", "T0091"),
    ] {
        let case = repo().join("tests/modes").join(name);
        let (source, expected) = if name.ends_with("needs-core") {
            (String::from("depart { let a: Option<i64> = Option.Some(1); say(1); }\n"), String::from("1\n"))
        } else {
            let read = |e: &str| std::fs::read_to_string(case.with_extension(e)).unwrap().replace("\r\n", "\n");
            (read("train"), read("out"))
        };
        for which in [Which::Rust, Which::Train] {
            let dir = base.join(if which == Which::Rust { "rust" } else { "train" });
            let _ = std::fs::remove_dir_all(&dir);
            write(&dir.join("manifest.freight"), "freight { name: \"switches\", version: \"0.1.0\" }");
            write(&dir.join("src/main.train"), &source);
            // Which of the two runs must fail, if any.
            let (without, with) = match code {
                "T0090" => (false, true),
                "T0091" => (true, false),
                _ => (true, true),
            };
            for (args, fine) in [(vec!["depart", "-q"], without), (vec!["depart", "-q", switch], with)] {
                let r = run_in(which, tool, &dir, None, &args);
                if fine {
                    assert_eq!(
                        (r.code, r.out.replace("\r\n", "\n")),
                        (0, expected.clone()),
                        "{name} {args:?}: {}",
                        r.err
                    );
                } else {
                    assert!(r.code == 1 && r.err.contains(code), "{name} {args:?}: {} {}", r.code, r.err);
                }
            }
        }
    }
    let _ = std::fs::remove_dir_all(base);
}

/// Every file under `dir/build/<sub>`, as `tree` lists them.
fn built_tree(dir: &Path, sub: &str) -> String {
    tree(&dir.join("build").join(sub))
}

/// A project with doc comments in every position Manual reads them.
fn documented(dir: &Path) {
    write(&dir.join("manifest.freight"), "freight { name: \"depot-docs\", version: \"0.1.0\" }");
    write(
        &dir.join("src/main.train"),
        "board shapes;\nboard deep.inner;\nboard z.one;\n\n/// Entry helper.\n///no space\nfn helper() {}\n\n   ///   indented doc\nstruct Pt {\n    x: i64, // comment\n    // only comment\n\n    y: i64,\n}\n\nenum Color { Red, Green(i64) }\n\n/// A trait.\ntrait Show {\n    fn show(&self) -> String;\n    fn twice(&self) -> String { self.show() }\n}\n\nimpl Show for Pt { fn show(&self) -> String { String.from(\"p\") } }\n\nfn generic<T>(x: T,\n     y: i64)\n   -> T { x }\n\n/// not attached\nunsafe extern \"C\" fn abs(x: i32) -> i32;\nasync fn later() -> i64 { 2 }\nunsafe fn raw() -> i64 { 3 }\n/// Doc then blank\n\nfn after_blank() {}\ntrait Bare {}\n\ndepart { helper(); say(shapes.area(2)); say(inner.one()); }\n",
    );
    write(
        &dir.join("src/shapes.carriage"),
        "//! Geometry for <squares>.\n//! Second \"line\"\ncarriage shapes;\n\n/// Area of a square\n/// with side `s`.\npub fn area(s: i64) -> i64 {\n    s * s\n}\n\nfn secret() {}\n\npub struct Square {\n    side: i64, // in metres\n}\npub enum E<T> { A(T), B }\npub trait Empty {}\n/// caf\u{e9} \u{2713} & more\npub trait Tr { fn a(&self) -> i64; }\npub unsafe fn danger() -> i64 { 1 }\npub trait Tr2 {\n    fn u(&self);\n    fn d(&self) -> i64 { 1 }\n}\n",
    );
    write(
        &dir.join("src/deep/inner.carriage"),
        "carriage deep.inner;\r\n/// crlf doc\r\npub fn one() -> i64 { 1 }\r\n",
    );
    write(&dir.join("src/z/one.carriage"), "carriage z.one;\npub fn f() {}\n");
    // Not boarded: not documented.
    write(&dir.join("src/stray.carriage"), "carriage stray;\npub fn g() {}\n");
}

#[test]
fn doc_writes_the_same_pages_as_the_rust_tool() {
    let Some(tool) = tool() else { return };
    for args in [&["doc"][..], &["doc", "-q"]] {
        let base = scratch("doc");
        let (a, b) = (base.join("rust"), base.join("train"));
        documented(&a);
        documented(&b);
        let ra = run_in(Which::Rust, tool, &a, None, args);
        let rb = run_in(Which::Train, tool, &b, None, args);
        assert_eq!((ra.code, rb.code), (0, 0), "{args:?}\nrust: {}\ntrain: {}", ra.err, rb.err);
        assert_eq!(norm(&ra.err, &[&a]), norm(&rb.err, &[&b]), "{args:?}: messages differ");
        assert_eq!(ra.out, rb.out);
        let pages = built_tree(&a, "doc");
        assert!(pages.contains("deep-inner.html") && pages.contains("z-one.html"), "{pages}");
        assert!(!pages.contains("stray"), "{pages}");
        assert_eq!(pages, built_tree(&b, "doc"), "{args:?}: pages differ");
        assert_eq!(tree(&a), tree(&b));
        let _ = std::fs::remove_dir_all(base);
    }
    let runs = same_steps(tool, "doc-steps", &documented, &[&["doc"], &["doc"]]);
    assert!(
        runs[0].err.starts_with("Documented 4 module(s) in ") && runs[0].err.contains("index.html"),
        "{}",
        runs[0].err
    );

    // Errors: the output directory blocked by a file, a page blocked by a
    // directory, no project, a program that does not check.
    let blocked = |dir: &Path| {
        documented(dir);
        write(&dir.join("build"), "");
    };
    let runs = same_steps(tool, "doc-blocked", &blocked, &[&["doc"]]);
    assert_eq!(runs[0].code, 2);
    if cfg!(unix) {
        assert!(runs[0].err.contains("/build/doc`: Not a directory"), "{}", runs[0].err);
    }
    let page_dir = |dir: &Path| {
        documented(dir);
        std::fs::create_dir_all(dir.join("build/doc/main.html")).unwrap();
    };
    let base = scratch("doc-page-dir");
    let (a, b) = (base.join("rust"), base.join("train"));
    page_dir(&a);
    page_dir(&b);
    let (ra, rb) = (run_in(Which::Rust, tool, &a, None, &["doc"]), run_in(Which::Train, tool, &b, None, &["doc"]));
    assert_same_failure("doc into a directory", &ra, &rb, &a, &b);
    let _ = std::fs::remove_dir_all(base);
    let nothing = |dir: &Path| std::fs::create_dir_all(dir).unwrap();
    let runs = same_steps(tool, "doc-none", &nothing, &[&["doc"]]);
    assert_eq!(runs[0].code, 2);
    let broken = |dir: &Path| {
        documented(dir);
        write(&dir.join("src/main.train"), "depart { let x: i64 = \"s\"; }\n");
    };
    let base = scratch("doc-broken");
    let (a, b) = (base.join("rust"), base.join("train"));
    broken(&a);
    broken(&b);
    let (ra, rb) = (run_in(Which::Rust, tool, &a, None, &["doc"]), run_in(Which::Train, tool, &b, None, &["doc"]));
    assert_eq!((ra.code, rb.code), (1, 1));
    assert!(ra.err.contains("T0021") && rb.err.contains("T0021"), "{}\n{}", ra.err, rb.err);
    assert!(!b.join("build/doc").exists());
    let _ = std::fs::remove_dir_all(base);
}

/// Speedometer output with every time (`<digits>.<3 digits>`) replaced by `T`
/// and runs of spaces collapsed, so the two tools' reports compare by shape.
fn timings_shape(text: &str) -> String {
    let mut out = String::new();
    let b = text.as_bytes();
    let mut i = 0;
    while i < b.len() {
        if b[i].is_ascii_digit() {
            let mut j = i;
            while j < b.len() && b[j].is_ascii_digit() {
                j += 1;
            }
            if b.len() >= j + 4 && b[j] == b'.' && b[j + 1..j + 4].iter().all(u8::is_ascii_digit) {
                out.push('T');
                i = j + 4;
                continue;
            }
            out.push_str(&text[i..j]);
            i = j;
            continue;
        }
        if b[i] == b' ' && out.ends_with(' ') {
            i += 1;
            continue;
        }
        out.push(b[i] as char);
        i += 1;
    }
    out
}

#[test]
fn speedtest_reports_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    let project = |dir: &Path| {
        write(&dir.join("manifest.freight"), "freight { name: \"speedy\", version: \"0.1.0\" }");
        write(
            &dir.join("src/main.train"),
            "depart {\n    let mut t: i64 = 0;\n    for i in 0..1000 {\n        t += i;\n    }\n    say(t);\n}\n",
        );
    };
    let base = scratch("speedtest");
    let (a, b) = (base.join("rust"), base.join("train"));
    project(&a);
    project(&b);
    for args in [&["speedtest", "--runs", "3"][..], &["speedtest", "--runs", "4", "--message-format", "json"]] {
        let ra = run_in(Which::Rust, tool, &a, None, args);
        let rb = run_in(Which::Train, tool, &b, None, args);
        assert_eq!((ra.code, rb.code), (0, 0), "{args:?}\nrust: {}\ntrain: {}", ra.err, rb.err);
        assert_eq!(ra.err, rb.err, "{args:?}");
        assert_eq!(timings_shape(&ra.out), timings_shape(&rb.out), "{args:?}\nrust: {}\ntrain: {}", ra.out, rb.out);
        assert!(b.join("build/speedtest").join(locomotive::exe_name("speedy")).is_file());
    }
    let rb = run_in(Which::Train, tool, &b, None, &["speedtest", "--runs", "3"]);
    assert_eq!(timings_shape(&rb.out), "Speedometer: speedy [release]\n check (parse, types, ownership) T ms\n build (codegen, link) T ms\n run x3 min T ms, median T ms, mean T ms, max T ms\nWall-clock times on this machine, including process start-up.\n");
    let _ = std::fs::remove_dir_all(&base);

    // Option errors, a program that fails, one that does not check, no project.
    let failing = |dir: &Path| {
        project(dir);
        write(&dir.join("src/main.train"), "depart {\n    assert(false);\n}\n");
    };
    for args in [&["speedtest", "--runs", "0"][..], &["speedtest", "--runs"], &["speedtest", "--runs", "2"]] {
        let runs = same_steps(tool, "speedtest-fail", &failing, &[args]);
        assert_ne!(runs[0].code, 0);
    }
    let runs = same_steps(tool, "speedtest-fail", &failing, &[&["speedtest", "--runs", "2"]]);
    assert!(runs[0].err.contains("run 1 of the program exited with 101"), "{}", runs[0].err);
    let nothing = |dir: &Path| std::fs::create_dir_all(dir).unwrap();
    let runs = same_steps(tool, "speedtest-none", &nothing, &[&["speedtest"]]);
    assert_eq!(runs[0].code, 2);
    let base = scratch("speedtest-broken");
    let (a, b) = (base.join("rust"), base.join("train"));
    for dir in [&a, &b] {
        project(dir);
        write(&dir.join("src/main.train"), "depart { let x: i64 = \"s\"; }\n");
    }
    let (ra, rb) =
        (run_in(Which::Rust, tool, &a, None, &["speedtest"]), run_in(Which::Train, tool, &b, None, &["speedtest"]));
    assert_eq!((ra.code, rb.code), (1, 1));
    assert!(ra.err.contains("T0021") && rb.err.contains("T0021"), "{}\n{}", ra.err, rb.err);
    assert!(ra.out.is_empty() && rb.out.is_empty());
    let _ = std::fs::remove_dir_all(base);
}

/// `scripts/depot_server.py` on a random localhost port, stopped when dropped.
struct DepotServer {
    child: std::process::Child,
    url: String,
    data: PathBuf,
}

impl Drop for DepotServer {
    fn drop(&mut self) {
        let _ = self.child.kill();
        let _ = self.child.wait();
    }
}

fn depot_server(tag: &str) -> Option<DepotServer> {
    use std::io::BufRead;
    let python = ["python3", "python"].into_iter().find(|p| {
        Command::new(p).arg("--version").output().is_ok_and(|o| {
            o.status.success()
                && format!("{}{}", String::from_utf8_lossy(&o.stdout), String::from_utf8_lossy(&o.stderr))
                    .starts_with("Python 3")
        })
    })?;
    let data = scratch(&format!("{tag}-server")).join("data");
    let mut child = Command::new(python)
        .arg(repo().join("scripts/depot_server.py"))
        .args(["--host", "127.0.0.1", "--port", "0", "--data-dir"])
        .arg(&data)
        .env("DEPOT_RATE_TOKENS_PER_MINUTE", "1000")
        .env("DEPOT_RATE_PUBLISH_PER_MINUTE", "1000")
        .stdout(std::process::Stdio::piped())
        .stderr(std::process::Stdio::null())
        .spawn()
        .ok()?;
    let mut line = String::new();
    std::io::BufReader::new(child.stdout.take().unwrap()).read_line(&mut line).unwrap();
    let url = line.trim().strip_prefix("Depot listening on ")?.to_string();
    Some(DepotServer { child, url, data })
}

/// The account `label` and a token for it, from `POST /depot/api/v1/accounts`
/// and `POST /depot/api/v1/tokens`, through `curl`.
fn issue_token(base: &str, label: &str) -> String {
    let post = |path: &str, body: String| {
        Command::new("curl")
            .args(["-s", "-X", "POST", "-H", "Content-Type: application/json", "--data-binary"])
            .arg(body)
            .arg(format!("{base}/depot/api/v1/{path}"))
            .output()
            .unwrap()
            .stdout
    };
    post("accounts", format!("{{\"name\": \"{label}\", \"password\": \"a long test password\"}}"));
    let out = post(
        "tokens",
        format!("{{\"account\": \"{label}\", \"password\": \"a long test password\", \"name\": \"{label}\"}}"),
    );
    let value: serde_json::Value = serde_json::from_slice(&out).unwrap();
    value["token"].as_str().unwrap().to_string()
}

/// Runs a tool with its own Depot, credentials home and registry.
fn run_registry(which: Which, tool: &Tool, dir: &Path, home: &Path, registry: &str, args: &[&str]) -> Run {
    let exe = match which {
        Which::Rust => PathBuf::from(env!("CARGO_BIN_EXE_train")),
        Which::Train => tool.train.clone(),
    };
    let out = Command::new(exe)
        .current_dir(dir)
        .args(args)
        .env("TRAIN_RAILWAY", repo().join("railway"))
        .env("TRAIN_CLANG", &tool.clang)
        .env("TRAIN_REGISTRY", registry)
        .env("TRAIN_HOME", home)
        .env("TRAIN_DEPOT", home.join("depot"))
        .env_remove("TRAIN_CORE")
        .env("NO_COLOR", "1")
        .output()
        .unwrap();
    Run {
        code: out.status.code().unwrap_or(-1),
        out: String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"),
        err: String::from_utf8_lossy(&out.stderr).replace("\r\n", "\n"),
    }
}

fn curl_available() -> bool {
    Command::new("curl").arg("--version").output().is_ok_and(|o| o.status.success())
}

#[test]
fn registry_publish_login_and_install_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    if !curl_available() {
        println!("skipped: curl not found");
        return;
    }
    let base = scratch("registry");
    let mut transcripts = Vec::new();
    for which in [Which::Rust, Which::Train] {
        let Some(srv) = depot_server(if which == Which::Rust { "registry-rust" } else { "registry-train" }) else {
            println!("skipped: no Python 3");
            return;
        };
        let ws = base.join(if which == Which::Rust { "rust" } else { "train" });
        let (home_a, home_b, home_c) = (ws.join("home-a"), ws.join("home-b"), ws.join("home-c"));
        write(&ws.join("units/manifest.freight"), "freight { name: \"units\", version: \"0.3.1\" }");
        write(
            &ws.join("units/src/lib.carriage"),
            "carriage units;\n\npub fn scale(x: i64, k: i64) -> i64 {\n    x * k\n}\n",
        );
        write(&ws.join("units/src/deep/more.carriage"), "carriage units.more;\npub fn one() -> i64 { 1 }\n");
        write(
            &ws.join("app/manifest.freight"),
            "freight { name: \"app\", version: \"0.1.0\", dependencies { units: \"^0.3.0\" } }",
        );
        write(&ws.join("app/src/main.train"), "board units;\n\ndepart {\n    say(units.scale(5, 3));\n}\n");
        let log = std::cell::RefCell::new(String::new());
        let step = |dir: &str, home: &Path, registry: &str, args: &[&str]| {
            let r = run_registry(which, tool, &ws.join(dir), home, registry, args);
            let entry = format!("{dir} {args:?} [{}]\n{}{}", r.code, norm(&r.err, &[&ws]), r.out);
            log.borrow_mut().push_str(&entry.replace(&srv.url, "URL"));
            r
        };
        let url = srv.url.as_str();
        let r = step("units", &home_a, url, &["publish"]);
        assert!(r.err.contains("no token for"), "{}", r.err);
        step("units", &home_a, url, &["login", "trn_not-a-real-token-at-all-but-long-enough"]);
        let r = step("units", &home_a, url, &["login", "not a token"]);
        assert!(r.err.contains("starts with `trn_`"), "{}", r.err);
        step("units", &home_a, url, &["login"]);
        step("units", &home_a, url, &["login", "a", "b"]);
        step("units", &home_a, "http://example.com", &["login", "trn_not-a-real-token-at-all-but-long-enough"]);
        let token_a = issue_token(url, "publisher-a");
        // Logging in again replaces the token; another registry gets its own section.
        let r = run_registry(which, tool, &ws.join("units"), &home_a, url, &["login", &token_a]);
        assert_eq!(r.code, 0, "{}", r.err);
        step("units", &home_a, "https://depot.example.org/", &["login", "trn_another-registry-token-0123"]);
        let creds = std::fs::read_to_string(home_a.join("credentials")).unwrap();
        assert!(creds.contains(&token_a) && !creds.contains("trn_not-a-real"), "{creds}");
        log.borrow_mut().push_str(&creds.replace(&token_a, "TOKEN-A").replace(url, "URL"));
        #[cfg(unix)]
        {
            use std::os::unix::fs::PermissionsExt;
            let mode = std::fs::metadata(home_a.join("credentials")).unwrap().permissions().mode();
            assert_eq!(mode & 0o777, 0o600, "{which:?}: credentials must be private");
        }
        // Publish (the archive checksum is part of the message), duplicate (409).
        let r = step("units", &home_a, url, &["publish"]);
        assert!(r.err.contains(&format!("Published units 0.3.1 to {url} (sha256 ")), "{}", r.err);
        let r = step("units", &home_a, url, &["publish"]);
        assert!(r.err.contains("already published"), "{}", r.err);
        step("units", &home_a, url, &["publish", "--local", "--registry", url]);
        step("units", &home_a, url, &["publish", "--registry", "http://example.com"]);
        // Another publisher (403), then the owner.
        let token_b = issue_token(url, "publisher-b");
        assert_eq!(run_registry(which, tool, &ws.join("units"), &home_b, url, &["login", &token_b]).code, 0);
        write(&ws.join("units/manifest.freight"), "freight { name: \"units\", version: \"0.3.2\" }");
        let r = step("units", &home_b, url, &["publish"]);
        assert!(r.err.contains("belongs to another publisher"), "{}", r.err);
        step("units", &home_a, url, &["publish"]);
        // A forged token (401).
        write(&home_b.join("credentials"), &format!("[{url}]\ntoken = \"trn_forged-token-value-0123\"\n"));
        write(&ws.join("units/manifest.freight"), "freight { name: \"units\", version: \"0.3.3\" }");
        let r = step("units", &home_b, url, &["publish"]);
        assert!(r.err.contains("run `train login <token>`"), "{}", r.err);
        // Names and versions the registry would refuse.
        write(&ws.join("units/manifest.freight"), "freight { name: \"units\", version: \"1.02.0\" }");
        step("units", &home_a, url, &["publish"]);
        // Installing through a dependent project into an empty Depot.
        let r = step("app", &home_c, url, &["depart", "-q"]);
        assert_eq!(r.out, "15\n", "{}", r.err);
        log.borrow_mut().push_str(&std::fs::read_to_string(ws.join("app/freight.lock")).unwrap());
        assert!(home_c.join("depot/units/0.3.2/.checksum").is_file());
        assert!(home_c.join("depot/units/0.3.2/src/deep/more.carriage").is_file());
        step("app", &home_c, url, &["inspect", "--locked", "-q"]);
        // A pinned version is fetched exactly, into another empty Depot.
        write(
            &ws.join("app/freight.lock"),
            &std::fs::read_to_string(ws.join("app/freight.lock")).unwrap().replace("0.3.2", "0.3.1"),
        );
        let home_d = ws.join("home-d");
        step("app", &home_d, url, &["inspect", "-q"]);
        assert!(home_d.join("depot/units/0.3.1").is_dir() && !home_d.join("depot/units/0.3.2").exists());
        write(
            &ws.join("app/freight.lock"),
            &std::fs::read_to_string(ws.join("app/freight.lock")).unwrap().replace("0.3.1", "0.3.9"),
        );
        step("app", &ws.join("home-e"), url, &["inspect", "-q"]);
        std::fs::remove_file(ws.join("app/freight.lock")).unwrap();
        // Unknown packages and requirements nothing satisfies.
        write(
            &ws.join("app/manifest.freight"),
            "freight { name: \"app\", version: \"0.1.0\", dependencies { nothere: \"1.0.0\" } }",
        );
        step("app", &home_c, url, &["inspect"]);
        write(
            &ws.join("app/manifest.freight"),
            "freight { name: \"app\", version: \"0.1.0\", dependencies { units: \"^5.0\" } }",
        );
        step("app", &ws.join("home-f"), url, &["inspect"]);
        write(
            &ws.join("app/manifest.freight"),
            "freight { name: \"app\", version: \"0.1.0\", dependencies { units: \"^0.3.0\" } }",
        );
        // A corrupted archive: refused, nothing cached.
        let archive = srv.data.join("packages/units/0.3.2.tar");
        let mut bytes = std::fs::read(&archive).unwrap();
        let last = bytes.len() - 1;
        bytes[last] ^= 1;
        std::fs::write(&archive, bytes).unwrap();
        let home_g = ws.join("home-g");
        let r = step("app", &home_g, url, &["inspect"]);
        assert!(r.err.contains("checksum mismatch"), "{}", r.err);
        assert!(!home_g.join("depot/units").exists(), "nothing may be cached from a bad archive");
        // A registry URL that is not allowed.
        step("app", &home_g, "http://example.com", &["inspect"]);
        transcripts.push(log.into_inner());
    }
    // The sha256 of the archive is the same: both tools write the same bytes.
    assert_eq!(transcripts[0], transcripts[1]);
    let _ = std::fs::remove_dir_all(base);
}

/// `add`, `search`, `yank`, `owner` and `logout`, the README upload and the
/// registry keys of the manifest: the same messages, files and registry
/// state from both tools.
#[test]
fn depot_commands_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    if !curl_available() {
        println!("skipped: curl not found");
        return;
    }
    let base = scratch("depot-commands");
    let mut transcripts = Vec::new();
    for which in [Which::Rust, Which::Train] {
        let Some(srv) = depot_server(if which == Which::Rust { "commands-rust" } else { "commands-train" }) else {
            println!("skipped: no Python 3");
            return;
        };
        let ws = base.join(if which == Which::Rust { "rust" } else { "train" });
        let (home_a, home_b) = (ws.join("home-a"), ws.join("home-b"));
        let units = |version: &str| {
            format!(
                "freight {{\n    name: \"units\",\n    version: \"{version}\",\n    description: \"Unit conversions\",\n    \
                 license: \"MIT\",\n    repository: \"https://example.org/units\",\n    homepage: \"https://example.org\",\n    \
                 keywords: \"units, math\",\n}}\n"
            )
        };
        write(&ws.join("units/manifest.freight"), &units("0.3.1"));
        write(
            &ws.join("units/src/lib.carriage"),
            "carriage units;\n\npub fn scale(x: i64, k: i64) -> i64 {\n    x * k\n}\n",
        );
        write(&ws.join("units/README.md"), "# units\n\nScale things.\n");
        write(
            &ws.join("app/manifest.freight"),
            "freight {\n    name: \"app\",\n    version: \"0.1.0\",\n\n    dependencies {\n    }\n}\n",
        );
        write(&ws.join("app/src/main.train"), "board units;\n\ndepart {\n    say(units.scale(5, 3));\n}\n");
        write(&ws.join("bare/manifest.freight"), "freight { name: \"bare\", version: \"0.1.0\" } // the end\n");
        let log = std::cell::RefCell::new(String::new());
        let step = |dir: &str, home: &Path, args: &[&str]| {
            let r = run_registry(which, tool, &ws.join(dir), home, &srv.url, args);
            let entry = format!("{dir} {args:?} [{}]\n{}{}", r.code, norm(&r.err, &[&ws]), r.out);
            log.borrow_mut().push_str(&entry.replace(&srv.url, "URL"));
            r
        };
        let api = |path: &str| {
            let out = Command::new("curl").arg("-s").arg(format!("{}/depot/api/v1/{path}", srv.url)).output().unwrap();
            String::from_utf8_lossy(&out.stdout).to_string()
        };
        let url = srv.url.as_str();
        let token_a = issue_token(url, "publisher-a");
        let token_b = issue_token(url, "publisher-b");
        assert_eq!(run_registry(which, tool, &ws.join("units"), &home_a, url, &["login", &token_a]).code, 0);
        assert_eq!(run_registry(which, tool, &ws.join("units"), &home_b, url, &["login", &token_b]).code, 0);
        // Nothing is published yet.
        step("app", &home_a, &["search", "units"]);
        step("app", &home_a, &["add", "units"]);
        step("units", &home_a, &["owner"]);
        step("units", &home_a, &["yank", "0.3.1"]);
        // Publishing sends the README; the registry reads the manifest's keys.
        step("units", &home_a, &["publish"]);
        assert_eq!(api("units/0.3.1/readme"), "# units\n\nScale things.\n");
        let doc: serde_json::Value = serde_json::from_str(&api("units")).unwrap();
        let v = &doc["versions"][0];
        assert_eq!(v["description"], "Unit conversions");
        assert_eq!(v["keywords"], serde_json::json!(["units", "math"]));
        assert_eq!((v["license"].as_str(), v["readme"].as_bool()), (Some("MIT"), Some(true)));
        // A README that cannot be sent is reported; the version is published.
        write(&ws.join("units/manifest.freight"), &units("0.3.2"));
        std::fs::write(ws.join("units/README.md"), [0xff, 0xfe, b'\n']).unwrap();
        let r = step("units", &home_a, &["publish"]);
        assert!(r.code == 0 && r.err.contains("README.md was not uploaded: it is not UTF-8"), "{}", r.err);
        write(&ws.join("units/manifest.freight"), &units("0.4.0"));
        std::fs::remove_file(ws.join("units/README.md")).unwrap();
        step("units", &home_a, &["publish"]);
        // Search.
        let r = step("app", &home_a, &["search", "unit", "conversions"]);
        assert_eq!(r.out, "units 0.4.0 - Unit conversions\n", "{}", r.err);
        step("app", &home_a, &["search", "keyword:math"]);
        step("app", &home_a, &["search", "no such thing & more"]);
        step("app", &home_a, &["search"]);
        // Yanking: only an owner, only a published version; `add` and new builds skip it.
        step("units", &home_b, &["yank", "0.4.0"]);
        step("units", &home_a, &["yank", "0.9.0"]);
        step("units", &home_a, &["yank", "0.4"]);
        step("units", &home_a, &["yank"]);
        let r = step("units", &home_a, &["yank", "0.4.0"]);
        assert!(r.err.contains("Yanked units 0.4.0"), "{}", r.err);
        assert!(api("units/index").contains("\"yanked\": true"));
        step("app", &home_a, &["add", "units@0.4.0"]);
        step("app", &home_a, &["add", "units@^9.0.0"]);
        step("app", &home_a, &["add", "units@latest"]);
        step("app", &home_a, &["add", "-units"]);
        step("app", &home_a, &["add", "app"]);
        step("app", &home_a, &["add"]);
        let r = step("app", &home_a, &["add", "units"]);
        assert!(r.err.contains("Added units ^0.3.2 to manifest.freight"), "{}", r.err);
        let edited = std::fs::read_to_string(ws.join("app/manifest.freight")).unwrap();
        assert!(edited.contains("    dependencies {\n        units: \"^0.3.2\",\n    }\n"), "{edited}");
        log.borrow_mut().push_str(&edited);
        step("app", &home_a, &["add", "units"]);
        let r = step("app", &ws.join("home-c"), &["depart", "-q"]);
        assert_eq!(r.out, "15\n", "{}", r.err);
        assert!(std::fs::read_to_string(ws.join("app/freight.lock")).unwrap().contains("version = \"0.3.2\""));
        // A manifest without a dependencies table gets one.
        step("bare", &home_a, &["add", "units@^0.3.1"]);
        log.borrow_mut().push_str(&std::fs::read_to_string(ws.join("bare/manifest.freight")).unwrap());
        step("bare", &home_a, &["inspect", "-q"]);
        // A table written on one line stays on one line.
        write(&ws.join("line/manifest.freight"), "freight { name: \"line\", version: \"0.1.0\", dependencies {} }\n");
        step("line", &home_a, &["add", "units@^0.3.1"]);
        let line = std::fs::read_to_string(ws.join("line/manifest.freight")).unwrap();
        assert!(line.contains("dependencies { units: \"^0.3.1\",} }"), "{line}");
        // Undo the yank: the newest version is chosen again.
        step("units", &home_a, &["yank", "0.4.0", "--undo"]);
        assert!(!api("units/index").contains("\"yanked\": true"));
        // Owners.
        let r = step("units", &home_a, &["owner"]);
        assert_eq!(r.out, "Owners of units: publisher-a\n", "{}", r.err);
        step("units", &home_b, &["owner", "add", "publisher-b"]);
        step("units", &home_a, &["owner", "add", "nobody-here"]);
        step("units", &home_a, &["owner", "add", "Not An Account"]);
        step("units", &home_a, &["owner", "add"]);
        step("units", &home_a, &["owner", "remove", "publisher-a"]);
        let r = step("units", &home_a, &["owner", "add", "publisher-b"]);
        assert_eq!(r.out, "Owners of units: publisher-a, publisher-b\n", "{}", r.err);
        step("units", &home_b, &["yank", "0.3.1"]);
        step("units", &home_b, &["owner", "remove", "publisher-a"]);
        step("units", &home_a, &["owner", "list"]);
        step("units", &home_a, &["yank", "0.3.1", "--undo"]);
        // Logging out forgets only this registry's token.
        run_registry(
            which,
            tool,
            &ws.join("units"),
            &home_a,
            "https://depot.example.org",
            &["login", "trn_another-registry-token-0123"],
        );
        step("units", &home_a, &["logout"]);
        step("units", &home_a, &["logout"]);
        step("units", &home_a, &["logout", "extra"]);
        step("units", &home_a, &["yank", "0.3.2"]);
        let creds = std::fs::read_to_string(home_a.join("credentials")).unwrap();
        assert!(creds.contains("trn_another-registry-token-0123") && !creds.contains(&token_a), "{creds}");
        // Outside a project.
        step(".", &home_b, &["yank", "0.3.1"]);
        step(".", &home_b, &["add", "units"]);
        transcripts.push(log.into_inner());
    }
    assert_eq!(transcripts[0], transcripts[1]);
    let _ = std::fs::remove_dir_all(base);
}

/// A registry that answers every index and download request with `archive`
/// (and its true sha256), on a random localhost port.
fn hostile_registry(archive: Vec<u8>) -> String {
    use std::io::{Read, Write};
    let listener = std::net::TcpListener::bind("127.0.0.1:0").unwrap();
    let port = listener.local_addr().unwrap().port();
    let sha = {
        let out =
            Command::new("sha256sum").stdin(std::process::Stdio::piped()).stdout(std::process::Stdio::piped()).spawn();
        let mut child = out.unwrap();
        child.stdin.take().unwrap().write_all(&archive).unwrap();
        let out = child.wait_with_output().unwrap();
        String::from_utf8_lossy(&out.stdout)[..64].to_string()
    };
    std::thread::spawn(move || {
        for stream in listener.incoming() {
            let Ok(mut stream) = stream else { continue };
            let mut buf = [0u8; 4096];
            let n = stream.read(&mut buf).unwrap_or(0);
            let head = String::from_utf8_lossy(&buf[..n]).into_owned();
            let body: Vec<u8> = if head.contains("/index ") {
                format!("{{\"name\":\"units\",\"versions\":[{{\"version\":\"0.4.0\",\"sha256\":\"{sha}\"}}]}}")
                    .into_bytes()
            } else {
                archive.clone()
            };
            let _ = stream.write_all(
                format!("HTTP/1.1 200 OK\r\nContent-Length: {}\r\nConnection: close\r\n\r\n", body.len()).as_bytes(),
            );
            let _ = stream.write_all(&body);
        }
    });
    format!("http://127.0.0.1:{port}")
}

/// A ustar archive with arbitrary names and type flags.
fn raw_tar(entries: &[(&str, u8, &[u8])]) -> Vec<u8> {
    let mut out = Vec::new();
    for (name, kind, data) in entries {
        let mut h = [0u8; 512];
        h[..name.len()].copy_from_slice(name.as_bytes());
        h[100..108].copy_from_slice(b"0000644\0");
        h[124..136].copy_from_slice(format!("{:011o}\0", data.len()).as_bytes());
        h[148..156].copy_from_slice(b"        ");
        h[156] = *kind;
        h[257..263].copy_from_slice(b"ustar\0");
        let sum: u32 = h.iter().map(|&b| u32::from(b)).sum();
        h[148..156].copy_from_slice(format!("{sum:06o}\0 ").as_bytes());
        out.extend_from_slice(&h);
        out.extend_from_slice(data);
        out.resize(out.len() + (512 - data.len() % 512) % 512, 0);
    }
    out.extend_from_slice(&[0u8; 1024]);
    out
}

#[test]
fn hostile_registry_archives_are_refused_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    if !curl_available() || Command::new("sha256sum").arg("--version").output().is_err() {
        println!("skipped: curl or sha256sum not found");
        return;
    }
    let manifest: &[u8] = b"freight { name: \"units\", version: \"0.4.0\" }";
    let lib: &[u8] = b"carriage units;\npub fn scale(x: i64, k: i64) -> i64 { x * k }\n";
    let mut bad_sum = raw_tar(&[("manifest.freight", b'0', manifest)]);
    bad_sum[148] = b'7';
    let mut huge = raw_tar(&[("manifest.freight", b'0', manifest)]);
    huge[124..136].copy_from_slice(b"77777777777\0");
    let mut fixed = huge[..512].to_vec();
    fixed[148..156].copy_from_slice(b"        ");
    let sum: u32 = fixed.iter().map(|&b| u32::from(b)).sum();
    huge[148..156].copy_from_slice(format!("{sum:06o}\0 ").as_bytes());
    let cases: Vec<(&str, Vec<u8>)> = vec![
        ("parent traversal", raw_tar(&[("manifest.freight", b'0', manifest), ("../evil.train", b'0', b"x")])),
        ("absolute path", raw_tar(&[("manifest.freight", b'0', manifest), ("/tmp/evil.train", b'0', b"x")])),
        ("backslash", raw_tar(&[("manifest.freight", b'0', manifest), ("src\\evil.train", b'0', b"x")])),
        ("symlink", raw_tar(&[("manifest.freight", b'0', manifest), ("src/link.train", b'2', b"/etc/passwd")])),
        ("directory", raw_tar(&[("manifest.freight", b'0', manifest), ("src/", b'5', b"")])),
        ("outside src", raw_tar(&[("manifest.freight", b'0', manifest), ("README.md", b'0', b"x")])),
        ("twice", raw_tar(&[("manifest.freight", b'0', manifest), ("manifest.freight", b'0', manifest)])),
        (
            "letter case",
            raw_tar(&[("manifest.freight", b'0', manifest), ("src/A.train", b'0', b"x"), ("src/a.train", b'0', b"y")]),
        ),
        ("device name", raw_tar(&[("manifest.freight", b'0', manifest), ("src/Con.train", b'0', b"x")])),
        (
            "device name with extension",
            raw_tar(&[("manifest.freight", b'0', manifest), ("src/lpt1.x.train", b'0', b"x")]),
        ),
        ("other name", raw_tar(&[("manifest.freight", b'0', b"freight { name: \"other\", version: \"0.4.0\" }")])),
        ("no manifest", raw_tar(&[("src/lib.carriage", b'0', lib)])),
        (
            "path dependency",
            raw_tar(&[(
                "manifest.freight",
                b'0',
                b"freight { name: \"units\", version: \"0.4.0\", dependencies { x: { path: \"../x\" } } }",
            )]),
        ),
        ("not a tar", b"hello world".to_vec()),
        ("header checksum", bad_sum),
        ("too large", huge),
        (
            "truncated",
            raw_tar(&[("manifest.freight", b'0', manifest), ("src/lib.carriage", b'0', lib)])[..1100].to_vec(),
        ),
        ("good", raw_tar(&[("manifest.freight", b'0', manifest), ("src/lib.carriage", b'0', lib)])),
    ];
    let base = scratch("hostile");
    for (what, archive) in cases {
        let url = hostile_registry(archive);
        let mut results = Vec::new();
        for which in [Which::Rust, Which::Train] {
            let ws = base.join(format!("{what}-{}", if which == Which::Rust { "rust" } else { "train" }));
            write(
                &ws.join("app/manifest.freight"),
                "freight { name: \"app\", version: \"0.1.0\", dependencies { units: \"^0.4.0\" } }",
            );
            write(&ws.join("app/src/main.train"), "board units;\n\ndepart {\n    say(units.scale(5, 3));\n}\n");
            let home = ws.join("home");
            let r = run_registry(which, tool, &ws.join("app"), &home, &url, &["inspect", "-q"]);
            let cached = home.join("depot/units/0.4.0").exists();
            let leftovers: Vec<_> =
                std::fs::read_dir(home.join("depot/units")).map(|d| d.flatten().count()).into_iter().collect();
            results.push((r.code, norm(&r.err, &[&ws]).replace(&url, "URL"), cached, leftovers));
        }
        assert_eq!(results[0], results[1], "{what}");
        if what == "good" {
            assert_eq!(results[1].0, 0, "{}", results[1].1);
            assert!(results[1].2);
        } else {
            assert_eq!(results[1].0, 2, "{what}: {}", results[1].1);
            assert!(!results[1].2, "{what}: nothing may be cached");
        }
    }
    // Without curl the Train tool says so (the Rust tool has its own client).
    if cfg!(unix) {
        let ws = base.join("no-curl");
        write(
            &ws.join("manifest.freight"),
            "freight { name: \"app\", version: \"0.1.0\", dependencies { units: \"^0.4.0\" } }",
        );
        write(&ws.join("src/main.train"), "depart {}\n");
        let out = Command::new(&tool.train)
            .current_dir(&ws)
            .arg("inspect")
            .env_clear()
            .env("PATH", "/nonexistent")
            .env("TRAIN_DEPOT", ws.join("depot"))
            .env("TRAIN_REGISTRY", "http://127.0.0.1:1")
            .env("TRAIN_RAILWAY", repo().join("railway"))
            .output()
            .unwrap();
        let err = String::from_utf8_lossy(&out.stderr);
        assert_eq!(out.status.code(), Some(2), "{err}");
        assert!(err.contains("could not be used: the registry client runs `curl`, which was not found"), "{err}");
    }
    let _ = std::fs::remove_dir_all(base);
}

/// A registry on a random localhost port that answers every request with
/// `reply(request head)`, a complete raw HTTP response, and records the
/// request heads it saw.
fn scripted_registry(reply: fn(&str) -> Vec<u8>) -> (u16, std::sync::Arc<std::sync::Mutex<Vec<String>>>) {
    use std::io::{Read, Write};
    let listener = std::net::TcpListener::bind("127.0.0.1:0").unwrap();
    let port = listener.local_addr().unwrap().port();
    let seen = std::sync::Arc::new(std::sync::Mutex::new(Vec::new()));
    let log = seen.clone();
    std::thread::spawn(move || {
        for stream in listener.incoming() {
            let Ok(mut stream) = stream else { continue };
            let mut data = Vec::new();
            let mut buf = [0u8; 8192];
            let head = loop {
                let n = stream.read(&mut buf).unwrap_or(0);
                if n == 0 {
                    break String::from_utf8_lossy(&data).into_owned();
                }
                data.extend_from_slice(&buf[..n]);
                if let Some(end) = data.windows(4).position(|w| w == b"\r\n\r\n") {
                    let head = String::from_utf8_lossy(&data[..end]).into_owned();
                    let length: usize = head
                        .lines()
                        .find_map(|l| {
                            l.to_ascii_lowercase().strip_prefix("content-length:").map(|v| v.trim().to_string())
                        })
                        .and_then(|v| v.parse().ok())
                        .unwrap_or(0);
                    while data.len() < end + 4 + length {
                        let n = stream.read(&mut buf).unwrap_or(0);
                        if n == 0 {
                            break;
                        }
                        data.extend_from_slice(&buf[..n]);
                    }
                    break head;
                }
            };
            log.lock().unwrap().push(head.clone());
            let _ = stream.write_all(&reply(&head));
        }
    });
    (port, seen)
}

fn json_reply(status: &str, body: &str) -> Vec<u8> {
    format!(
        "HTTP/1.1 {status}\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
        body.len()
    )
    .into_bytes()
}

#[test]
fn registry_urls_and_hostile_replies_are_handled_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    if !curl_available() {
        println!("skipped: curl not found");
        return;
    }
    let base = scratch("registry-hardening");
    let token = "trn_secret-token-value-0123456";
    let project = |ws: &Path| {
        write(&ws.join("units/manifest.freight"), "freight { name: \"units\", version: \"0.3.1\" }");
        write(&ws.join("units/src/lib.carriage"), "carriage units;\npub fn one() -> i64 { 1 }\n");
        write(
            &ws.join("app/manifest.freight"),
            "freight { name: \"app\", version: \"0.1.0\", dependencies { units: \"^0.3.0\" } }",
        );
        write(&ws.join("app/src/main.train"), "depart {}\n");
    };
    let mut results: Vec<Vec<(String, i32, String)>> = Vec::new();
    let (quiet, seen) = scripted_registry(|_| json_reply("201 Created", "{}"));
    let (esc, _) = scripted_registry(|_| {
        json_reply("500 Internal Server Error", r#"{"error":"no\u001b]0;pwned\u0007 way \u00e9\u0085"}"#)
    });
    let (sha, _) = scripted_registry(|_| json_reply("201 Created", &format!(r#"{{"sha256":"{}"}}"#, "0".repeat(64))));
    let (big, _) = scripted_registry(|_| {
        let mut out = b"HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\nConnection: close\r\n\r\n".to_vec();
        let chunk = vec![b' '; 65536];
        for _ in 0..40 {
            out.extend_from_slice(format!("{:x}\r\n", chunk.len()).as_bytes());
            out.extend_from_slice(&chunk);
            out.extend_from_slice(b"\r\n");
        }
        out.extend_from_slice(b"0\r\n\r\n");
        out
    });
    for which in [Which::Rust, Which::Train] {
        let ws = base.join(if which == Which::Rust { "rust" } else { "train" });
        project(&ws);
        let mut log = Vec::new();
        let mut step = |label: &str, dir: &str, home: &str, registry: &str, args: &[&str]| {
            let r = run_registry(which, tool, &ws.join(dir), &ws.join(home), registry, args);
            log.push((label.to_string(), r.code, norm(&r.err, &[&ws])));
            r
        };
        for (i, url) in [
            "http://localhost:@evil.example/",
            "http://127.0.0.1:@evil.example",
            "http://localhost@evil.example",
            "https://user:pw@trainlang.xyz",
            "https://trainlang.xyz/?x=1",
            "https://trainlang.xyz/#top",
            "https://trainlang.xyz\\@x",
            "http://localhost.evil.example",
            "http://localhost:80x",
            "http://localhost:123456",
            "http://localhost:",
            "http://[::1]:8080",
            "HTTPS://trainlang.xyz",
            "https://:443",
            "https://trainlang.xyz:443/depot",
            "https://[::1]:443",
            "http://localhost:8080/x",
            "http://127.0.0.1/",
        ]
        .iter()
        .enumerate()
        {
            step(url, "units", &format!("home-url-{i}"), url, &["login", token]);
        }
        // A token stored by hand for a URL with user information is never sent.
        for prefix in ["http://localhost:@", "http://127.0.0.1:@"] {
            let url = format!("{prefix}127.0.0.1:{quiet}");
            write(&ws.join("home-tok/credentials"), &format!("[{url}]\ntoken = \"{token}\"\n"));
            let r = step("stored token", "units", "home-tok", &url, &["publish"]);
            assert!(r.err.contains("must not contain user information"), "{which:?}: {}", r.err);
        }
        let r = step("escapes", "app", "home-esc", &format!("http://127.0.0.1:{esc}"), &["inspect"]);
        assert!(r.err.contains("no?]0;pwned? way ??") && !r.err.contains('\u{1b}'), "{which:?}: {:?}", r.err);
        let url = format!("http://127.0.0.1:{sha}");
        assert_eq!(run_registry(which, tool, &ws.join("units"), &ws.join("home-sha"), &url, &["login", token]).code, 0);
        let r = step("sha", "units", "home-sha", &url, &["publish"]);
        assert!(r.err.contains("the registry reported sha256 `0000"), "{which:?}: {}", r.err);
        // An index larger than its 1 MiB limit, chunked (no Content-Length):
        // the clients' messages differ in the transport's own words.
        let r = run_registry(
            which,
            tool,
            &ws.join("app"),
            &ws.join("home-big"),
            &format!("http://127.0.0.1:{big}"),
            &["inspect"],
        );
        assert_eq!(r.code, 2, "{which:?}: {}", r.err);
        assert!(r.err.contains("reading the registry response from"), "{which:?}: {}", r.err);
        results.push(log);
    }
    assert!(seen.lock().unwrap().is_empty(), "no request may reach the server");
    let normalise = |log: &Vec<(String, i32, String)>| -> Vec<(String, i32, String)> {
        log.iter()
            .map(|(l, c, e)| {
                let mut e = e.clone();
                for port in [quiet, esc, sha, big] {
                    e = e.replace(&port.to_string(), "PORT");
                }
                (l.clone(), *c, e)
            })
            .collect()
    };
    let (a, b) = (normalise(&results[0]), normalise(&results[1]));
    for (x, y) in a.iter().zip(&b) {
        assert_eq!(x, y);
    }
    assert_eq!(a.len(), b.len());
    let _ = std::fs::remove_dir_all(base);
}

/// Runs `train repl` with `input` on standard input.
fn repl_session(which: Which, tool: &Tool, input: &[u8]) -> Run {
    use std::io::Write;
    let exe = match which {
        Which::Rust => PathBuf::from(env!("CARGO_BIN_EXE_train")),
        Which::Train => tool.train.clone(),
    };
    let mut child = Command::new(exe)
        .arg("repl")
        .env("TRAIN_RAILWAY", repo().join("railway"))
        .env("TRAIN_CLANG", &tool.clang)
        .env_remove("TRAIN_CORE")
        .env("NO_COLOR", "1")
        .stdin(std::process::Stdio::piped())
        .stdout(std::process::Stdio::piped())
        .stderr(std::process::Stdio::piped())
        .spawn()
        .unwrap();
    child.stdin.take().unwrap().write_all(input).unwrap();
    let out = child.wait_with_output().unwrap();
    Run {
        code: out.status.code().unwrap_or(-1),
        out: String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"),
        err: String::from_utf8_lossy(&out.stderr).replace("\r\n", "\n"),
    }
}

/// The diagnostic codes and failure lines of a session (the compilers word
/// and place some diagnostics differently, and the Rust tool draws labels;
/// the work directory's name differs).
fn repl_headings(err: &str) -> Vec<String> {
    err.lines()
        .filter_map(|l| {
            if l.starts_with("error [") || l.starts_with("warning [") {
                return Some(l[..l.find(']').unwrap() + 1].to_string());
            }
            let at = l.find("/platform.train").map_or(l.len(), |at| l[..at].rfind(' ').map_or(0, |s| s + 1));
            l.starts_with("train: ").then(|| l[..at].to_string())
        })
        .collect()
}

#[test]
fn repl_evaluates_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    let sessions: &[&[u8]] = &[
        b"let x = 20\nx + 22\nfn sq(n: i64) -> i64 {\n    n * n\n}\nsq(x)\nsay(\"hi {x}\")\n:show\n:help\n",
        b"let y: i32 = true\nlet y = 5\ny\n:reset\ny\n",
        b"\n   \nstruct P { x: i64 }\nimpl P {\n    fn twice(&self) -> i64 { self.x * 2 }\n}\nlet p = P { x: 4 }\np.twice()\nsay(\"caf\xc3\xa9 {p.x}\")\nlet mut n = 0\nn += 3\nn\nif n > 2 {\n    say(\"big\")\n}\n:show\n",
        b"say(\"before\")\nassert(false)\nsay(\"after\")\nlet s = \"{\"\ns\n:quit\nsay(\"never\")\n",
        // (Inputs that do not parse are left out: the Train-written parser
        // recovers from syntax errors differently from trainc's.)
        b"board nowhere;\nlet z: bool = 1\nfn twice(n: i64) -> i64 { n * 2 }\ntwice(true)\ntwice(4)\n",
        b"function twice(n: i64): i64 { n * 2 }\nfunc four(n i64) i64 { twice(twice(n)) }\ni64 add(i64 x) { x + 1 }\ndef ident(n: i64) -> i64 { n }\nvar v: i64 = 1\nv++\nv--\nfour(v)\nadd(ident(v))\nlet function = 4\nfunction + 1\n",
        b"sum :: proc(a, b: i64) -> i64 { a + b }\nx := sum(2, 3)\nx\nx++\nx\nlet proc = 7\nproc + 1\n",
        b"",
    ];
    for input in sessions {
        let ra = repl_session(Which::Rust, tool, input);
        let rb = repl_session(Which::Train, tool, input);
        let shown = String::from_utf8_lossy(input);
        assert_eq!((ra.code, rb.code), (0, 0), "{shown}\nrust: {}\ntrain: {}", ra.err, rb.err);
        assert_eq!(ra.out, rb.out, "{shown}: output differs\ntrain stderr: {}", rb.err);
        assert_eq!(repl_headings(&ra.err), repl_headings(&rb.err), "{shown}\nrust: {}\ntrain: {}", ra.err, rb.err);
    }
    let rb = repl_session(Which::Train, tool, sessions[0]);
    assert_eq!(rb.out.lines().take(3).collect::<Vec<_>>(), ["42", "400", "hi 20"]);
}

/// `run_in` with `PATH` replaced.
fn run_with_path(which: Which, tool: &Tool, dir: &Path, path: &std::ffi::OsStr, args: &[&str]) -> Run {
    let exe = match which {
        Which::Rust => PathBuf::from(env!("CARGO_BIN_EXE_train")),
        Which::Train => tool.train.clone(),
    };
    let out: Output = Command::new(exe)
        .current_dir(dir)
        .args(args)
        .env("PATH", path)
        .env("TRAIN_RAILWAY", repo().join("railway"))
        .env("TRAIN_CLANG", &tool.clang)
        .env_remove("TRAIN_CORE")
        .env("NO_COLOR", "1")
        .output()
        .unwrap();
    Run {
        code: out.status.code().unwrap_or(-1),
        out: String::from_utf8_lossy(&out.stdout).into_owned(),
        err: String::from_utf8_lossy(&out.stderr).into_owned(),
    }
}

/// The first directory on `PATH` holding `name`.
fn which_on_path(name: &str) -> Option<PathBuf> {
    let path = std::env::var_os("PATH")?;
    std::env::split_paths(&path).map(|d| d.join(name)).find(|f| f.is_file())
}

#[test]
fn debug_launches_the_debugger_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    // A stand-in debugger (as in conductor.rs): the launch line, the
    // arguments it receives and the exit status are compared.
    let echo = if cfg!(windows) { "cmd /c echo DBG" } else { "echo DBG" };
    let runs: &[&[&str]] = &[
        &["debug", "--debugger", echo, "arg1", "arg two"],
        &["debug", "-q", "--debugger", echo, "x"],
        &["debug", "--debugger", "train-no-such-debugger-xyz"],
        &["debug", "--debugger", "./missing/dbg"],
        &["debug", "--debugger", "   "],
        &["debug", "--debugger"],
        &["debug", "--debugger", echo, "--", "-x", "--", "y"],
        &["debug", "--debugger", echo, "say \"x\"", "a b\\", "50%"],
    ];
    for args in runs {
        let (ra, rb, a, b) = both(tool, "debug", &|_| {}, args);
        assert_same_failure(&format!("{args:?}"), &ra, &rb, &a, &b);
    }
    if cfg!(unix) {
        // The debugger's exit status is the tool's.
        let (ra, rb, a, b) = both(tool, "debug-status", &|_| {}, &["debug", "--debugger", "false"]);
        assert_eq!(ra.code, 1);
        assert_same_failure("false", &ra, &rb, &a, &b);
    }
    // A project that does not build: the compile error and status 1.
    let (ra, rb, a, b) = both(
        tool,
        "debug-bad",
        &|ws| write(&ws.join("app/src/main.train"), "depart { let x: i64 = \"a\"; }\n"),
        &["debug", "--debugger", echo],
    );
    assert_eq!((ra.code, rb.code), (1, 1), "rust: {}\ntrain: {}", ra.err, rb.err);
    assert!(rb.err.contains("T0021"), "{}", rb.err);
    let _ = (a, b);

    // The build carries debug information mapping to the sources.
    let base = scratch("debug-info");
    workspace(&base);
    let r = run_in(Which::Train, tool, &base.join("app"), None, &["debug", "--debugger", echo]);
    assert_eq!(r.code, 0, "{}", r.err);
    let exe = base.join("app/build/debug").join(locomotive::exe_name("app"));
    let bytes = std::fs::read(&exe).unwrap();
    if cfg!(target_os = "linux") {
        assert!(bytes.windows(11).any(|w| w == b".debug_line"), "no line tables");
        if Command::new("llvm-dwarfdump").arg("--version").output().is_ok_and(|o| o.status.success()) {
            let dump = Command::new("llvm-dwarfdump").arg("--debug-line").arg(&exe).output().unwrap();
            let text = String::from_utf8_lossy(&dump.stdout);
            for file in ["main.train", "lib.carriage", "shapes.carriage"] {
                assert!(text.contains(&format!("\"{file}\"")), "no {file} in the line table:\n{text}");
            }
        }
    }
    // A real debugger in batch mode, when gdb is installed: the program runs
    // under it with the arguments and stops at a source breakpoint.
    if cfg!(unix) && which_on_path("gdb").is_some() {
        let r = run_in(
            Which::Train,
            tool,
            &base.join("app"),
            None,
            &["debug", "-q", "--debugger", "gdb -batch -nx -ex run"],
        );
        assert_eq!(r.code, 0, "{}", r.err);
        assert!(r.out.contains("36"), "{}", r.out);
        let script = base.join("session.gdb");
        write(&script, "break shapes.carriage:4\nrun\nprint x\nkill\n");
        let command = format!("gdb -batch -nx -x {}", script.display());
        let r = run_in(Which::Train, tool, &base.join("app"), None, &["debug", "-q", "--debugger", &command]);
        assert_eq!(r.code, 0, "{}", r.err);
        assert!(r.out.contains("shapes.carriage:4"), "the breakpoint was not hit:\n{}\n{}", r.out, r.err);
        assert!(r.out.contains("$1 = 6"), "the parameter was not printed:\n{}\n{}", r.out, r.err);
    }
    let _ = std::fs::remove_dir_all(&base);

    // No debugger on PATH: the same advice from both tools. PATH keeps only
    // the compilers and linkers the builds need.
    if cfg!(unix) {
        let bin = scratch("debug-path-bin");
        std::fs::create_dir_all(&bin).unwrap();
        for name in ["cc", "gcc", "clang", "ld", "ld.lld", "as"] {
            if let Some(found) = which_on_path(name) {
                #[cfg(unix)]
                std::os::unix::fs::symlink(&found, bin.join(name)).unwrap();
                #[cfg(not(unix))]
                let _ = found;
            }
        }
        let base = scratch("debug-nodebugger");
        let (a, b) = (base.join("rust"), base.join("train"));
        let mut results = Vec::new();
        for (which, ws) in [(Which::Rust, &a), (Which::Train, &b)] {
            workspace(ws);
            results.push(run_with_path(which, tool, &ws.join("app"), bin.as_os_str(), &["debug"]));
        }
        assert_eq!(results[1].code, 2, "{}", results[1].err);
        assert!(results[1].err.contains("no debugger was found on PATH"), "{}", results[1].err);
        assert_same_failure("no debugger", &results[0], &results[1], &a, &b);
        let _ = std::fs::remove_dir_all(base);
        let _ = std::fs::remove_dir_all(bin);
    }

    // `help` lists the command and its option with the Rust tool's wording.
    let ra = run_in(Which::Rust, tool, &repo(), None, &["help"]);
    let rb = run_in(Which::Train, tool, &repo(), None, &["help"]);
    for line in [
        "    debug [ARGS...]      Conductor: build with debug info and start a debugger",
        "    --debugger <command>       Debugger for `debug` (default: first of cdb, lldb, gdb on PATH)",
    ] {
        assert!(ra.out.lines().any(|l| l == line), "rust help lacks {line:?}");
        assert!(rb.out.lines().any(|l| l == line), "train help lacks {line:?}");
    }
    assert!(!rb.out.contains("use the Rust `train`"), "{}", rb.out);
}

/// Like the Rust tool, `assemble` and `depart` in the debug profile build
/// with debug information (unoptimised, so stepping and locals work) and
/// `--release` builds without. The line table and a gdb breakpoint resolve to
/// the entry file and to dependency carriages.
#[test]
fn debug_profile_builds_carry_debug_information_like_the_rust_tool() {
    let Some(tool) = tool() else { return };
    // The Rust tool's C runtime may carry line tables of its own, so look
    // for the program's source file name in the debug sections.
    let has_line_table = |exe: &Path| {
        let bytes = std::fs::read(exe).unwrap();
        bytes.windows(11).any(|w| w == b".debug_line") && bytes.windows(10).any(|w| w == b"main.train")
    };
    for which in [Which::Rust, Which::Train] {
        let base = scratch(&format!("profiles-{which:?}"));
        workspace(&base);
        let app = base.join("app");
        let r = run_in(which, tool, &app, None, &["assemble"]);
        assert_eq!(r.code, 0, "{which:?} assemble: {}", r.err);
        let r = run_in(which, tool, &app, None, &["assemble", "--release"]);
        assert_eq!(r.code, 0, "{which:?} assemble --release: {}", r.err);
        let debug = app.join("build/debug").join(locomotive::exe_name("app"));
        let release = app.join("build/release").join(locomotive::exe_name("app"));
        if cfg!(target_os = "linux") {
            assert!(has_line_table(&debug), "{which:?}: no line table in the debug build");
            assert!(!has_line_table(&release), "{which:?}: a line table in the release build");
        }
        let r = run_in(which, tool, &app, None, &["depart"]);
        assert_eq!((r.code, r.out.as_str()), (0, "36\n"), "{which:?} depart: {}", r.err);
        if cfg!(target_os = "linux") {
            assert!(has_line_table(&debug), "{which:?}: `depart` built without a line table");
        }
        if which == Which::Train && cfg!(target_os = "linux") {
            if Command::new("llvm-dwarfdump").arg("--version").output().is_ok_and(|o| o.status.success()) {
                let dump = Command::new("llvm-dwarfdump").arg("--debug-line").arg(&debug).output().unwrap();
                let text = String::from_utf8_lossy(&dump.stdout);
                for file in ["main.train", "lib.carriage", "shapes.carriage"] {
                    assert!(text.contains(&format!("{file}\"")), "no {file} in the line table:\n{text}");
                }
                let dump = Command::new("llvm-dwarfdump").arg("--debug-info").arg(&debug).output().unwrap();
                let text = String::from_utf8_lossy(&dump.stdout);
                for name in ["\"geo.shapes.square\"", "\"units.scale\"", "\"geo.double\"", "\"depart\""] {
                    assert!(text.contains(name), "no subprogram {name}:\n{text}");
                }
            }
            if which_on_path("gdb").is_some() {
                let session = Command::new("gdb")
                    .args(["-batch", "-nx", "-ex", "set debuginfod enabled off"])
                    .args([
                        "-ex",
                        "break shapes.carriage:4",
                        "-ex",
                        "run",
                        "-ex",
                        "print x",
                        "-ex",
                        "bt",
                        "-ex",
                        "kill",
                    ])
                    .arg(&debug)
                    .current_dir(&app)
                    .output()
                    .unwrap();
                let text = String::from_utf8_lossy(&session.stdout);
                for want in ["shapes.carriage:4", "$1 = 6", "main.train:5"] {
                    assert!(text.contains(want), "gdb session lacks `{want}`:\n{text}");
                }
            }
        }
        let _ = std::fs::remove_dir_all(&base);
    }
}
