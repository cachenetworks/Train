//! `trainself`, the Train compiler's command line written in Train
//! (`selfhost/src/trainself.train`), bootstrapped with clang alone.
//!
//! The LLVM IR seeds in `selfhost/seed` (`trainself.ll`, the compiler, and
//! `rt.ll`, its Train-written runtime) are linked with the IR files of
//! `selfhost/rt`. No Rust-built compiler and no C compiler takes part in
//! producing `trainself` or the programs it compiles; `trainc` is used only
//! as the reference the programs' output is compared with.
//!
//! Checked here: the seeded compiler reproduces both seeds exactly (so they
//! match the sources, and the compiler is at a fixed point), it compiles
//! programs to native executables that behave like `trainc`'s, it finds its
//! runtime and Railway beside its own executable, and it fails cleanly.
//! Without clang the test prints a notice and passes without checking.
use std::path::{Path, PathBuf};
use std::process::Command;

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

fn lf(path: &Path) -> String {
    std::fs::read_to_string(path).unwrap().replace("\r\n", "\n")
}

#[test]
fn trainself_bootstraps_from_ir_seeds_and_compiles_programs() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let root = repo();
    let rt = root.join("selfhost/rt");
    let seed = root.join("selfhost/seed");
    // Install layout: trainself, rt/, railway/ and core/ side by side.
    let home = std::env::temp_dir().join(format!("trainself-{}", std::process::id()));
    std::fs::create_dir_all(home.join("rt")).unwrap();
    std::fs::create_dir_all(home.join("railway")).unwrap();
    std::fs::create_dir_all(home.join("core")).unwrap();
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
    for entry in std::fs::read_dir(root.join("core")).unwrap() {
        let path = entry.unwrap().path();
        std::fs::copy(&path, home.join("core").join(path.file_name().unwrap())).unwrap();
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
    // TRAIN_* variables must not leak in: the layout beside the executable is under test.
    let run = |args: &[&std::ffi::OsStr]| {
        let mut command = if cfg!(unix) {
            let mut c = Command::new("sh");
            c.arg("-c").arg("ulimit -s unlimited 2>/dev/null; exec \"$0\" \"$@\"").arg(&trainself);
            c
        } else {
            Command::new(&trainself)
        };
        command
            .args(args)
            .env_remove("TRAIN_RAILWAY")
            .env_remove("TRAIN_CORE")
            .env_remove("TRAIN_RT")
            .env("TRAIN_CLANG", &clang)
            .current_dir(&home);
        command.output().unwrap()
    };
    let os = |s: &str| std::ffi::OsString::from(s);

    // The seeded compiler reproduces its own seed and the runtime's.
    let source = root.join("selfhost/src/trainself.train");
    let emitted = home.join("self.ll");
    let out = run(&[source.as_os_str(), &os("--emit-ir"), &os("-o"), emitted.as_os_str()]);
    assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stdout));
    assert!(
        lf(&emitted) == lf(&seed.join("trainself.ll")),
        "selfhost/seed/trainself.ll is stale; run scripts/trainself_bootstrap.py --update"
    );
    let runtime = home.join("runtime.ll");
    let out = run(&[&os("--lib"), rt.join("rt.carriage").as_os_str(), &os("-o"), runtime.as_os_str()]);
    assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stdout));
    assert!(
        lf(&runtime) == lf(&seed.join("rt.ll")),
        "selfhost/seed/rt.ll is stale; run scripts/trainself_bootstrap.py --update"
    );

    // Programs compiled to native executables behave like trainc's.
    let programs: &[(&str, &str)] = &[
        (
            "hello",
            "struct P { name: String, n: i64 }\ndepart {\n    let p = P { name: String.from(\"Train\"), n: 2 };\n    say(\"hello from {p.name} v{p.n}\");\n    let v = Vec.from([3, 4, 5]);\n    let mut t = 0;\n    for x in v { t += x; }\n    say(t);\n}\n",
        ),
        (
            "library",
            "board railway.vec;\ndepart {\n    say(vec.sum(Vec.from([1, 2, 39])));\n}\n",
        ),
        (
            "generic",
            "enum Opt<T> { Nothing, Just(T) }\nfn pick<T>(o: Opt<T>, d: T) -> T { match o { Opt.Just(v) => v, Opt.Nothing => d } }\ntrait Area { fn area(&self) -> i64; }\nstruct Sq { s: i64 }\nimpl Area for Sq { fn area(&self) -> i64 { self.s * self.s } }\nfn total<T: Area>(a: T, b: T) -> i64 { a.area() + b.area() }\ndepart {\n    say(pick(Opt.Just(7), 1));\n    let none: Opt<String> = Opt.Nothing;\n    say(pick(none, String.from(\"none\")));\n    say(total(Sq { s: 3 }, Sq { s: 4 }));\n    let f: fn(i64) -> i64 = |x| x + 100;\n    say(f(1));\n}\n",
        ),
        ("overflow", "fn grow(n: u8) -> u8 { n + 1 }\ndepart {\n    say(grow(254));\n    say(grow(255));\n}\n"),
    ];
    for (name, text) in programs {
        let file = home.join(format!("{name}.train"));
        std::fs::write(&file, text).unwrap();
        let exe = home.join(locomotive::exe_name(name));
        let out = run(&[file.as_os_str(), &os("-o"), exe.as_os_str()]);
        assert!(
            out.status.success(),
            "{name}: {}{}",
            String::from_utf8_lossy(&out.stdout),
            String::from_utf8_lossy(&out.stderr)
        );
        assert!(!home.join(format!("{}.ll", exe.display())).exists(), "{name}: the temporary IR file was left behind");
        let reference = home.join(locomotive::exe_name(&format!("{name}_ref")));
        let built = Command::new(env!("CARGO_BIN_EXE_trainc")).arg(&file).arg("-o").arg(&reference).output().unwrap();
        assert!(built.status.success(), "{name}: trainc: {}", String::from_utf8_lossy(&built.stderr));
        let want = Command::new(&reference).output().unwrap();
        let got = Command::new(&exe).output().unwrap();
        assert_eq!(got.status.code(), want.status.code(), "{name}");
        assert_eq!(String::from_utf8_lossy(&got.stdout), String::from_utf8_lossy(&want.stdout), "{name}");
    }

    // The program and its runtime IR (plus `--link` IR files) are merged into
    // one module (selfhost/src/irlink.carriage). This extra module has a
    // private `@m.add`, as arith.ll does: the two must stay apart, so the
    // overflow message is still arith.ll's. `rt_wadd` is declared by the
    // program, this module and defined by arith.ll.
    let extra = home.join("shim_extra.ll");
    std::fs::write(
        &extra,
        "@m.add = private unnamed_addr constant [3 x i8] c\"ok\\00\"\r\n\
         declare i64 @rt_wadd(i64, i64, i64)\r\n\
         define i64 @loco_extra(i64 %x) {\r\n\
         \x20 %b = load i8, ptr @m.add\r\n\
         \x20 %w = zext i8 %b to i64\r\n\
         \x20 %r = call i64 @rt_wadd(i64 %x, i64 %w, i64 7)\r\n\
         \x20 ret i64 %r\r\n\
         }\r\n",
    )
    .unwrap();
    let file = home.join("extra.train");
    std::fs::write(
        &file,
        "unsafe extern \"C\" fn loco_extra(x: i64) -> i64;\ndepart {\n    say(unsafe(\"test shim\") { loco_extra(1) });\n    say(unsafe(\"test shim\") { loco_extra(9223372036854775800) });\n}\n",
    )
    .unwrap();
    let exe = home.join(locomotive::exe_name("extra"));
    let out = run(&[file.as_os_str(), &os("-o"), exe.as_os_str(), &os("--link"), extra.as_os_str(), &os("--keep-ir")]);
    assert!(
        out.status.success(),
        "extra: {}{}",
        String::from_utf8_lossy(&out.stdout),
        String::from_utf8_lossy(&out.stderr)
    );
    // One module: the runtime is defined in it, each `declare` survives at
    // most once and not for what is defined, the clashing local is renamed,
    // and large runtime functions are kept out of line.
    let merged = lf(&home.join(format!("{}.ll", exe.display())));
    assert!(merged.contains("define i64 @rt_wadd("), "the runtime was not merged");
    assert!(!merged.contains("declare i64 @rt_wadd("), "a declaration of a defined function was kept");
    assert_eq!(merged.matches("declare i64 @rt_panic_train(").count(), 0);
    assert!(merged.contains("@m.add.m"), "the clashing private constant was not renamed");
    assert!(merged.contains(") noinline {"), "no large runtime function was marked noinline");
    assert!(!merged.contains('\r'), "carriage returns were kept");
    let got = Command::new(&exe).output().unwrap();
    assert_eq!(got.status.code(), Some(101));
    assert_eq!(String::from_utf8_lossy(&got.stdout).replace("\r\n", "\n"), "112\n");
    assert!(
        String::from_utf8_lossy(&got.stderr).starts_with("train: panic: attempt to add with overflow"),
        "{}",
        String::from_utf8_lossy(&got.stderr)
    );

    // Dependency packages: `--package NAME=DIR` makes `DIR/src` boardable, as
    // Freight does for trainc (`board geo.shapes;`, `board units;`); a dash in
    // the package name is an underscore in the module name.
    let geo = home.join("deps/geo");
    let units = home.join("deps/unit-kit");
    std::fs::create_dir_all(geo.join("src")).unwrap();
    std::fs::create_dir_all(units.join("src/more")).unwrap();
    std::fs::write(
        geo.join("src/shapes.carriage"),
        "carriage geo.shapes;\n\npub fn square(x: i64) -> i64 {\n    x * x\n}\n",
    )
    .unwrap();
    std::fs::write(
        units.join("src/lib.carriage"),
        "carriage unit_kit;\nboard unit_kit.more.twice;\n\npub fn scale(x: i64, k: i64) -> i64 {\n    twice.of(x) * k\n}\n",
    )
    .unwrap();
    std::fs::write(
        units.join("src/more/twice.carriage"),
        "carriage unit_kit.more.twice;\n\npub fn of(x: i64) -> i64 {\n    x + x\n}\n",
    )
    .unwrap();
    let app = home.join("app.train");
    std::fs::write(
        &app,
        "board geo.shapes;\nboard unit_kit;\n\ndepart {\n    say(unit_kit.scale(shapes.square(3), 2));\n}\n",
    )
    .unwrap();
    let mut geo_arg = os("geo=");
    geo_arg.push(&geo);
    let mut units_arg = os("unit-kit=");
    units_arg.push(&units);
    let exe = home.join(locomotive::exe_name("app"));
    let out =
        run(&[app.as_os_str(), &os("--package"), &geo_arg, &os("--package"), &units_arg, &os("-o"), exe.as_os_str()]);
    assert!(out.status.success(), "packages: {}", String::from_utf8_lossy(&out.stdout));
    let got = Command::new(&exe).output().unwrap();
    assert_eq!(String::from_utf8_lossy(&got.stdout).replace("\r\n", "\n"), "36\n");
    // A carriage the package does not have, with trainc's message.
    std::fs::write(&app, "board geo.nothing;\n\ndepart {}\n").unwrap();
    let out = run(&[&os("--check"), app.as_os_str(), &os("--package"), &geo_arg]);
    assert_eq!(out.status.code(), Some(1));
    let text = String::from_utf8_lossy(&out.stderr);
    assert!(text.contains("T0032") && text.contains("package `geo` has no carriage `geo.nothing`"), "{text}");
    // Without the flag the name is an ordinary carriage, which is not there.
    std::fs::write(&app, "board geo.shapes;\n\ndepart {}\n").unwrap();
    let out = run(&[&os("--check"), app.as_os_str()]);
    let text = String::from_utf8_lossy(&out.stderr);
    assert!(text.contains("T0032") && text.contains("cannot find carriage `geo.shapes`"), "{text}");
    let out = run(&[&os("--check"), app.as_os_str(), &os("--package"), &os("geo")]);
    assert_eq!(out.status.code(), Some(1));
    assert!(String::from_utf8_lossy(&out.stdout).contains("`--package` takes NAME=DIR"));

    // Failures: a missing file, a type error and a bad option all exit with 1
    // and write no executable.
    let out = run(&[&os("missing.train")]);
    assert_eq!(out.status.code(), Some(1));
    assert!(String::from_utf8_lossy(&out.stderr).contains("T0032"));
    let wrong = home.join("wrong.train");
    std::fs::write(&wrong, "depart { let x: i64 = true; }\n").unwrap();
    let out = run(&[wrong.as_os_str()]);
    assert_eq!(out.status.code(), Some(1));
    assert!(String::from_utf8_lossy(&out.stderr).contains("T0021"), "{}", String::from_utf8_lossy(&out.stderr));
    assert!(!home.join(locomotive::exe_name("wrong")).exists());
    let out = run(&[&os("--frobnicate")]);
    assert_eq!(out.status.code(), Some(1));
    assert!(String::from_utf8_lossy(&out.stdout).contains("usage: trainself"));
    let _ = std::fs::remove_dir_all(&home);
}
