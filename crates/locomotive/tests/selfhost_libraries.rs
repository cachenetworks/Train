//! External libraries and diagnostics for `trainself`, the Train-written
//! compiler (D-076): the core prelude and Railway are directories found at
//! run time, their manifests are checked, and every diagnostic names its file
//! with line:column. Mirrors `libraries.rs`, which tests `trainc`.
//!
//! `trainself` is built from the LLVM IR seeds with clang alone. Without
//! clang the test prints a notice and passes without checking.
use std::path::{Path, PathBuf};
use std::process::{Command, Output};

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

fn copy_dir(from: &Path, to: &Path) {
    std::fs::create_dir_all(to).unwrap();
    for entry in std::fs::read_dir(from).unwrap() {
        let path = entry.unwrap().path();
        let target = to.join(path.file_name().unwrap());
        if path.is_dir() {
            copy_dir(&path, &target);
        } else {
            std::fs::copy(&path, &target).unwrap();
        }
    }
}

/// An installation: `trainself` and `rt/` in `home`, plus whichever of
/// `railway/` and `core/` the scenario asks for.
struct Install {
    home: PathBuf,
    clang: PathBuf,
}

impl Install {
    fn exe(&self) -> PathBuf {
        self.home.join(locomotive::exe_name("trainself"))
    }

    /// Run `trainself` in `dir` with the library variables cleared, then
    /// `envs` set.
    fn run(&self, dir: &Path, args: &[&str], envs: &[(&str, &Path)]) -> Output {
        let mut command = if cfg!(unix) {
            let mut c = Command::new("sh");
            c.arg("-c").arg("ulimit -s unlimited 2>/dev/null; exec \"$0\" \"$@\"").arg(self.exe());
            c
        } else {
            Command::new(self.exe())
        };
        command
            .args(args)
            .current_dir(dir)
            .env_remove("TRAIN_RAILWAY")
            .env_remove("TRAIN_CORE")
            .env_remove("TRAIN_RT")
            .env("TRAIN_CLANG", &self.clang);
        for (k, v) in envs {
            command.env(k, v);
        }
        command.output().unwrap()
    }
}

fn text(o: &Output) -> String {
    format!("{}{}", String::from_utf8_lossy(&o.stdout), String::from_utf8_lossy(&o.stderr)).replace("\r\n", "\n")
}

fn run_exe(exe: &Path) -> String {
    let out = Command::new(exe).output().unwrap();
    assert!(out.status.success());
    String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n")
}

const USE_TEXT: &str = "board railway.text; depart { say(text.is_empty(String.from(\"\"))); }";
const PLAIN: &str =
    "depart { let v: Option<i64> = Option.Some(5); match v { Option.Some(x) => say(x), Option.None => say(0) } }";

#[test]
fn trainself_finds_checks_and_names_libraries() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let root = repo();
    let seed = root.join("selfhost/seed");
    let work = locomotive::private_temp_dir("trainself-libs").unwrap();

    // The compiler and its runtime, with no library beside it.
    let bare = work.join("bare");
    let rt = bare.join("rt");
    std::fs::create_dir_all(&rt).unwrap();
    let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
    // trainself lists the Railway directory for an unknown `board railway.*`.
    let fs_platform = if cfg!(windows) { "fs_windows.ll" } else { "fs_unix.ll" };
    for name in ["arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", fs_platform, platform] {
        std::fs::copy(root.join("selfhost/rt").join(name), rt.join(name)).unwrap();
    }
    std::fs::copy(seed.join("rt.ll"), rt.join("rt.ll")).unwrap();
    let mut link = Command::new(&clang);
    link.args(["-O1", "-Wno-override-module"]).arg(seed.join("trainself.ll"));
    for name in ["rt.ll", "arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", fs_platform, platform] {
        link.arg(rt.join(name));
    }
    link.arg("-o").arg(bare.join(locomotive::exe_name("trainself")));
    if cfg!(windows) {
        link.arg("-Wl,/STACK:268435456");
    }
    let linked = link.output().unwrap();
    assert!(linked.status.success(), "clang rejected the seed: {}", String::from_utf8_lossy(&linked.stderr));
    let bare = Install { home: bare, clang: clang.clone() };
    // Everything beside the executable, as `scripts/trainself_bootstrap.py --install` lays it out.
    let full = work.join("full");
    copy_dir(&bare.home, &full);
    copy_dir(&root.join("railway"), &full.join("railway"));
    copy_dir(&root.join("core"), &full.join("core"));
    let full = Install { home: full, clang: clang.clone() };
    // The `../lib/train/<name>` layout: `<prefix>/bin/trainself`, `<prefix>/lib/train/{core,railway}`.
    let prefix = work.join("prefix");
    copy_dir(&bare.home, &prefix.join("bin"));
    copy_dir(&root.join("railway"), &prefix.join("lib/train/railway"));
    copy_dir(&root.join("core"), &prefix.join("lib/train/core"));
    let installed = Install { home: prefix.join("bin"), clang: clang.clone() };

    let proj = work.join("proj");
    std::fs::create_dir_all(&proj).unwrap();
    let write = |name: &str, src: &str| {
        std::fs::write(proj.join(name), src).unwrap();
    };
    let exe = proj.join(locomotive::exe_name("prog"));
    let rw = work.join("rw");
    copy_dir(&root.join("railway"), &rw);
    let core = work.join("core");
    copy_dir(&root.join("core"), &core);
    let s = |p: &Path| p.to_str().unwrap().to_string();

    // 1. Discovery beside the executable and in `../lib/train`.
    write("main.train", PLAIN);
    for install in [&full, &installed] {
        let out = install.run(&proj, &["main.train", "-o", &s(&exe)], &[]);
        assert!(out.status.success(), "{}", text(&out));
        assert_eq!(run_exe(&exe), "5\n");
    }
    write("main.train", USE_TEXT);
    let out = installed.run(&proj, &["main.train", "-o", &s(&exe)], &[]);
    assert!(out.status.success(), "{}", text(&out));
    assert_eq!(run_exe(&exe), "true\n");

    // 2. Nothing installed: both libraries are reported missing, the core first and always.
    write("main.train", PLAIN);
    let out = bare.run(&proj, &["--check", "main.train"], &[]);
    assert_eq!(out.status.code(), Some(1));
    let err = text(&out);
    assert!(err.contains("T0089") && err.contains("the core library was not found") && err.contains("--core"), "{err}");
    assert!(err.contains("--> main.train:1:1"), "{err}");
    // With a core, Railway is needed only by programs that board it.
    let out = bare.run(&proj, &["--check", "main.train", "--core", &s(&core)], &[]);
    assert!(out.status.success(), "{}", text(&out));
    write("main.train", USE_TEXT);
    let out = bare.run(&proj, &["--check", "main.train", "--core", &s(&core)], &[]);
    assert_eq!(out.status.code(), Some(1));
    let err = text(&out);
    assert!(
        err.contains("T0089") && err.contains("the Railway was not found") && err.contains("TRAIN_RAILWAY"),
        "{err}"
    );
    assert!(err.contains("--> main.train:1:1"), "{err}");

    // 3. Railway from the flag and from the environment; the flag wins.
    let out = bare.run(&proj, &["main.train", "--core", &s(&core), "--railway", &s(&rw), "-o", &s(&exe)], &[]);
    assert!(out.status.success(), "{}", text(&out));
    assert_eq!(run_exe(&exe), "true\n");
    let out = bare.run(&proj, &["main.train", "-o", &s(&exe)], &[("TRAIN_CORE", &core), ("TRAIN_RAILWAY", &rw)]);
    assert!(out.status.success(), "{}", text(&out));
    assert_eq!(run_exe(&exe), "true\n");
    let missing = work.join("missing");
    let out = bare.run(
        &proj,
        &["--check", "main.train", "--railway", &s(&missing)],
        &[("TRAIN_CORE", &core), ("TRAIN_RAILWAY", &rw)],
    );
    let err = text(&out);
    assert_eq!(out.status.code(), Some(1));
    assert!(err.contains("T0089") && err.contains("(from `--railway`)") && err.contains("does not exist"), "{err}");
    // A missing directory in the environment is an error too, but only for programs that board Railway.
    let out = bare.run(&proj, &["--check", "main.train"], &[("TRAIN_CORE", &core), ("TRAIN_RAILWAY", &missing)]);
    let err = text(&out);
    assert!(err.contains("T0089") && err.contains("TRAIN_RAILWAY") && err.contains("does not exist"), "{err}");
    write("main.train", "depart { say(1); }");
    let out = bare.run(&proj, &["--check", "main.train"], &[("TRAIN_CORE", &core), ("TRAIN_RAILWAY", &missing)]);
    assert!(out.status.success(), "{}", text(&out));

    // 4. Editing Railway changes what the already-built compiler produces.
    let extra = rw.join("text.carriage");
    let mut src = std::fs::read_to_string(&extra).unwrap();
    src.push_str("\npub fn excited(s: String) -> String {\n    \"{s}!!!\"\n}\n");
    std::fs::write(&extra, src).unwrap();
    std::fs::write(rw.join("extra.carriage"), "carriage railway.extra;\n\npub fn answer() -> i64 {\n    42\n}\n")
        .unwrap();
    std::fs::create_dir_all(rw.join("deep")).unwrap();
    std::fs::write(rw.join("deep/inner.carriage"), "carriage railway.deep.inner;\n\npub fn two() -> i64 {\n    2\n}\n")
        .unwrap();
    let modified = "board railway.text;\nboard railway.extra;\nboard railway.deep.inner;\n\
                    depart { say(text.excited(String.from(\"hi\"))); say(extra.answer()); say(inner.two()); }";
    write("main.train", modified);
    let out = bare.run(&proj, &["main.train", "--core", &s(&core), "--railway", &s(&rw), "-o", &s(&exe)], &[]);
    assert!(out.status.success(), "{}", text(&out));
    assert_eq!(run_exe(&exe), "hi!!!\n42\n2\n");
    let out = full.run(&proj, &["--check", "main.train"], &[]);
    assert_eq!(out.status.code(), Some(1));
    assert!(text(&out).contains("T0032"), "{}", text(&out));

    // 5. Diagnostics show the real path of a Railway file, with its line and column.
    std::fs::write(rw.join("broken.carriage"), "carriage railway.broken;\npub fn f() -> i64 { true }\n").unwrap();
    write("main.train", "board railway.broken; depart {}");
    let out = bare.run(&proj, &["--check", "main.train", "--core", &s(&core), "--railway", &s(&rw)], &[]);
    let err = text(&out);
    assert_eq!(out.status.code(), Some(1));
    assert!(err.contains("broken.carriage:2:") && err.contains("T0021"), "{err}");
    assert!(!err.contains("<railway>"), "{err}");

    // 6. --no-railway rejects boarding but still loads the core library.
    write("main.train", USE_TEXT);
    let out = full.run(&proj, &["--check", "main.train", "--no-railway"], &[]);
    let err = text(&out);
    assert_eq!(out.status.code(), Some(1));
    assert!(
        err.contains("T0089") && err.contains("Railway is disabled") && err.contains("--> main.train:1:1"),
        "{err}"
    );
    write("main.train", PLAIN);
    let out = bare.run(
        &proj,
        &["main.train", "--no-railway", "-o", &s(&exe)],
        &[("TRAIN_CORE", &core), ("TRAIN_RAILWAY", &missing)],
    );
    assert!(out.status.success(), "{}", text(&out));
    assert_eq!(run_exe(&exe), "5\n");

    // 7. A custom core library may add public types every module sees; the stock one does not.
    let mut prelude = std::fs::read_to_string(core.join("prelude.carriage")).unwrap();
    prelude.push_str("\npub struct Pair {\n    pub a: i64,\n    pub b: i64,\n}\n\nstruct Hidden {\n    x: i64,\n}\n");
    std::fs::write(core.join("prelude.carriage"), prelude).unwrap();
    write("main.train", "depart { let p = Pair { a: 1, b: 2 }; say(p.a + p.b); }");
    let out = bare.run(&proj, &["main.train", "--core", &s(&core), "-o", &s(&exe)], &[]);
    assert!(out.status.success(), "{}", text(&out));
    assert_eq!(run_exe(&exe), "3\n");
    let out = full.run(&proj, &["--check", "main.train"], &[]);
    assert_eq!(out.status.code(), Some(1));
    write("main.train", "depart { let p = Hidden { x: 1 }; say(p.x); }");
    let out = bare.run(&proj, &["--check", "main.train", "--core", &s(&core)], &[]);
    assert_eq!(out.status.code(), Some(1), "private prelude types are not visible: {}", text(&out));
    // A program's own declaration shadows the prelude's.
    write("main.train", "struct Pair { a: i64 }\ndepart { let p = Pair { a: 7 }; say(p.a); }");
    let out = bare.run(&proj, &["main.train", "--core", &s(&core), "-o", &s(&exe)], &[]);
    assert!(out.status.success(), "{}", text(&out));
    assert_eq!(run_exe(&exe), "7\n");
    // A missing core directory is fatal and explained, for the flag and the variable.
    write("main.train", PLAIN);
    let out = full.run(&proj, &["--check", "main.train"], &[("TRAIN_CORE", &missing)]);
    let err = text(&out);
    assert_eq!(out.status.code(), Some(1));
    assert!(err.contains("T0089") && err.contains("TRAIN_CORE") && err.contains("does not exist"), "{err}");
    let out = full.run(&proj, &["--check", "main.train", "--core", &s(&missing)], &[("TRAIN_CORE", &core)]);
    assert!(text(&out).contains("(from `--core`)"), "{}", text(&out));
    // A prelude that does not parse is reported at its own path.
    std::fs::write(core.join("prelude.carriage"), "carriage core.prelude;\npub enum {\n").unwrap();
    let out = full.run(&proj, &["--check", "main.train", "--core", &s(&core)], &[]);
    let err = text(&out);
    assert_eq!(out.status.code(), Some(1));
    assert!(err.contains("prelude.carriage:2:"), "{err}");
    std::fs::remove_file(core.join("prelude.carriage")).unwrap();
    let out = full.run(&proj, &["--check", "main.train", "--core", &s(&core)], &[]);
    assert!(text(&out).contains("cannot read the core prelude"), "{}", text(&out));

    // 8. Manifests: an incompatible version names both versions; a malformed one is rejected.
    let version = locomotive::VERSION;
    std::fs::write(core.join("core.toml"), "name = \"core\"\nversion = \"9.0.0\"\ncompiler = \"9\"\n").unwrap();
    let out = full.run(&proj, &["--check", "main.train", "--core", &s(&core)], &[]);
    let err = text(&out);
    assert_eq!(out.status.code(), Some(1));
    assert!(err.contains("T0089") && err.contains("9.0.0") && err.contains(version), "{err}");
    std::fs::write(rw.join("railway.toml"), "name = \"railway\"\nversion = \"7.1.0\"\ncompiler = \"6, 7\"\n").unwrap();
    write("main.train", USE_TEXT);
    let out = bare.run(&proj, &["--check", "main.train", "--core", &s(&root.join("core")), "--railway", &s(&rw)], &[]);
    let err = text(&out);
    assert!(err.contains("T0089") && err.contains("7.1.0") && err.contains(version) && err.contains("6 or 7"), "{err}");
    std::fs::write(rw.join("railway.toml"), "name = railway\n").unwrap();
    let out = bare.run(&proj, &["--check", "main.train", "--core", &s(&root.join("core")), "--railway", &s(&rw)], &[]);
    assert!(text(&out).contains("invalid Railway manifest"), "{}", text(&out));
    // Every accepted prefix form matches this compiler's version.
    for ok in ["2", version, "0, 2", version.rsplit_once('.').unwrap().0] {
        std::fs::write(
            rw.join("railway.toml"),
            format!("# c\nname = \"railway\"\nversion = \"2.0.1\"\ncompiler = \"{ok}\"\n"),
        )
        .unwrap();
        let out =
            bare.run(&proj, &["--check", "main.train", "--core", &s(&root.join("core")), "--railway", &s(&rw)], &[]);
        assert!(out.status.success(), "{ok}: {}", text(&out));
    }
    for bad in ["20", "2.99", "1", ""] {
        std::fs::write(
            rw.join("railway.toml"),
            format!("name = \"railway\"\nversion = \"2.0.1\"\ncompiler = \"{bad}\"\n"),
        )
        .unwrap();
        let out =
            bare.run(&proj, &["--check", "main.train", "--core", &s(&root.join("core")), "--railway", &s(&rw)], &[]);
        assert_eq!(out.status.code(), Some(1), "{bad:?}: {}", text(&out));
    }
    std::fs::remove_file(rw.join("railway.toml")).unwrap();
    let out = bare.run(&proj, &["--check", "main.train", "--core", &s(&root.join("core")), "--railway", &s(&rw)], &[]);
    assert!(text(&out).contains("cannot read the Railway manifest"), "{}", text(&out));

    // 9. Project files cannot shadow Railway.
    std::fs::create_dir_all(proj.join("railway")).unwrap();
    std::fs::write(
        proj.join("railway/text.carriage"),
        "carriage railway.text;\npub fn is_empty(s: String) -> bool { false }\n",
    )
    .unwrap();
    let out = full.run(&proj, &["main.train", "-o", &s(&exe)], &[]);
    assert!(out.status.success(), "{}", text(&out));
    assert_eq!(run_exe(&exe), "true\n");

    // 10. The compiler's version constant is trainc's.
    let libs = std::fs::read_to_string(root.join("selfhost/src/libs.carriage")).unwrap();
    assert!(
        libs.contains(&format!("pub fn version() -> String {{ String.from(\"{version}\") }}")),
        "selfhost/src/libs.carriage `version` must be {version}"
    );
    // The tools take theirs from there.
    for tool in ["train", "trainlsp"] {
        let source = std::fs::read_to_string(root.join(format!("selfhost/src/{tool}.train"))).unwrap();
        assert!(source.contains("fn version() -> String { libs.version() }"), "{tool}.train has its own version");
    }
    let manifest = std::fs::read_to_string(root.join("core/core.toml")).unwrap();
    assert!(manifest.contains(&format!("compiler = \"{}\"", version.split('.').next().unwrap())));

    // 11. Diagnostics in a boarded carriage name that carriage, with line:column, like trainc.
    std::fs::remove_dir_all(proj.join("railway")).unwrap();
    write(
        "helper.carriage",
        "carriage helper;\npub fn f() -> i64 {\n    1\n}\n\npub fn g() -> i64 {\n    let x: i64 = true;\n    x\n}\n",
    );
    write("main.train", "board helper;\ndepart {\n    say(helper.f());\n    let y: bool = 3;\n}\n");
    let ours = full.run(&proj, &["--check", "main.train"], &[]);
    let ours = text(&ours);
    let theirs = Command::new(env!("CARGO_BIN_EXE_trainc"))
        .args(["main.train", "--check", "--style", "professional", "--color", "never"])
        .current_dir(&proj)
        .output()
        .unwrap();
    let theirs = text(&theirs);
    let locations = |t: &str| -> Vec<String> {
        t.lines().filter_map(|l| l.trim().strip_prefix("--> ").map(str::to_string)).collect()
    };
    assert_eq!(locations(&ours), locations(&theirs), "ours:\n{ours}\ntheirs:\n{theirs}");
    assert_eq!(locations(&ours), ["main.train:4:19", "helper.carriage:7:18"], "{ours}");
    let codes = |t: &str| -> Vec<String> {
        t.lines().filter_map(|l| l.strip_prefix("error [")?.split(']').next().map(str::to_string)).collect()
    };
    assert_eq!(codes(&ours), codes(&theirs));
    // The output shows source lines as trainc's does, so a diagnostic code quoted in
    // a comment can appear in it; the codes reported are those of the header lines.
    write("quoted.train", "// error: T0001 T0002\ndepart {\n    let x: i64 = true;\n}\n");
    let quoted = text(&full.run(&proj, &["--check", "quoted.train"], &[]));
    assert!(codes(&quoted) == ["T0021"] && quoted.contains("--> quoted.train:3:18"), "{quoted}");

    // Resolver diagnostics (visibility) name their file as well.
    write("helper.carriage", "carriage helper;\nfn hidden() -> i64 {\n    1\n}\npub fn f() -> i64 {\n    2\n}\n");
    write("main.train", "board helper;\ndepart {\n    say(helper.hidden());\n}\n");
    let ours = full.run(&proj, &["--check", "main.train"], &[]);
    let ours = text(&ours);
    assert_eq!(ours.matches("T0033").count(), 1, "{ours}");
    assert!(ours.contains("--> main.train:3:"), "{ours}");
    // An error inside a boarded carriage is attributed to that carriage even
    // when the entry file is clean, and to the right one of several.
    write("a.carriage", "carriage a;\npub fn one() -> i64 {\n    1\n}\n");
    write("b.carriage", "carriage b;\nboard a;\npub fn two() -> i64 {\n    let s: String = 2;\n    4\n}\n");
    write("main.train", "board a;\nboard b;\ndepart {\n    say(a.one() + b.two());\n}\n");
    let ours = text(&full.run(&proj, &["--check", "main.train"], &[]));
    assert_eq!(locations(&ours), ["b.carriage:4:21"], "{ours}");
    // The same position in a different file is not confused with it.
    write("a.carriage", "carriage a;\npub fn one() -> i64 {\n    let s: String = 1;\n    1\n}\n");
    let ours = text(&full.run(&proj, &["--check", "main.train"], &[]));
    assert_eq!(locations(&ours), ["b.carriage:4:21", "a.carriage:3:21"], "{ours}");
    let theirs = text(
        &Command::new(env!("CARGO_BIN_EXE_trainc"))
            .args(["main.train", "--check", "--style", "professional", "--color", "never"])
            .current_dir(&proj)
            .output()
            .unwrap(),
    );
    assert_eq!(locations(&ours), locations(&theirs), "ours:\n{ours}\ntheirs:\n{theirs}");

    c_library(&full, &work.join("c library"));
    let _ = std::fs::remove_dir_all(&work);
}

/// `trainself --shared` (D-113): the C program and the answers of
/// `c_library.rs`, which tests `trainc`.
fn c_library(install: &Install, dir: &Path) {
    std::fs::create_dir_all(dir).unwrap();
    let fixture = repo().join("tests/c-library");
    let host = dir.join(locomotive::exe_name("host"));
    let mut cc = Command::new(&install.clang);
    cc.arg("-O1").arg(fixture.join("host.c")).arg("-o").arg(&host);
    if !cfg!(windows) {
        cc.args(["-lpthread", "-ldl"]);
    }
    let built = cc.output().unwrap();
    assert!(built.status.success(), "{}", text(&built));

    std::fs::copy(fixture.join("mathy.train"), dir.join("mathy.train")).unwrap();
    let built = install.run(dir, &["mathy.train", "--shared", "--header", "made.h"], &[]);
    assert!(built.status.success(), "{}", text(&built));
    let header = |path: &Path| std::fs::read_to_string(path).unwrap().replace("\r\n", "\n");
    assert_eq!(header(&dir.join("made.h")), header(&fixture.join("mathy.h")));
    let library = dir.join(locomotive::library_name("mathy", None));
    let mut left: Vec<String> = std::fs::read_dir(dir)
        .unwrap()
        .map(|e| e.unwrap().file_name().to_string_lossy().into_owned())
        .filter(|n| n.contains(".ll") || n.contains(".exports"))
        .collect();
    left.sort();
    assert!(left.is_empty(), "left behind: {left:?}");

    // With statistics on, a call that leaked or freed twice would report it.
    let ran = Command::new(&host).arg(&library).env("TRAIN_STATS", "1").output().unwrap();
    assert!(ran.status.success(), "{}", text(&ran));
    assert_eq!(text(&ran), "hello 0\nhello 1\ndone\n");
    let failed = Command::new(&host).arg(&library).arg("panic").output().unwrap();
    assert_eq!(failed.status.code(), Some(101), "{}", text(&failed));
    assert!(text(&failed).contains("index out of bounds"), "{}", text(&failed));

    std::fs::write(dir.join("empty.train"), "pub fn f() {}\n").unwrap();
    for (args, needle) in [
        (&["empty.train", "--shared"][..], "the library exports nothing"),
        (&["mathy.train"], "T0012"),
        (&["mathy.train", "--header", "x.h"], "`--header` goes with `--shared`"),
        (&["mathy.train", "--shared", "--lib"], "a library for other languages is `--shared`"),
        (&["mathy.train", "--shared", "--backend", "native"], "--backend"),
    ] {
        let refused = install.run(dir, args, &[]);
        assert_eq!(refused.status.code(), Some(1), "{args:?}: {}", text(&refused));
        assert!(text(&refused).contains(needle), "{args:?}: {}", text(&refused));
    }
}
