//! External library loading: Railway and the core prelude are directories
//! found at run time, never embedded in the compiler.
use std::path::{Path, PathBuf};
use std::process::{Command, Output};

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

fn trainc(dir: &Path, src: &str, args: &[&str], envs: &[(&str, &Path)], build: bool) -> (Output, PathBuf) {
    let entry = dir.join("main.train");
    std::fs::write(&entry, src).unwrap();
    let exe = dir.join(locomotive::exe_name("prog"));
    let mut cmd = Command::new(env!("CARGO_BIN_EXE_trainc"));
    cmd.arg(&entry).args(args).args(["--style", "professional", "--color", "never"]);
    if build {
        cmd.arg("-o").arg(&exe);
    } else {
        cmd.arg("--check");
    }
    cmd.env_remove("TRAIN_RAILWAY").env_remove("TRAIN_CORE");
    for (k, v) in envs {
        cmd.env(k, v);
    }
    (cmd.output().unwrap(), exe)
}

fn stderr(o: &Output) -> String {
    String::from_utf8_lossy(&o.stderr).to_string()
}

fn run(exe: &Path) -> String {
    let out = Command::new(exe).output().unwrap();
    assert!(out.status.success());
    String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n")
}

/// Copy `railway/` or `core/` to `dest`.
fn copy_dir(from: &Path, dest: &Path) {
    std::fs::create_dir_all(dest).unwrap();
    for e in std::fs::read_dir(from).unwrap().flatten() {
        std::fs::copy(e.path(), dest.join(e.file_name())).unwrap();
    }
}

const USE_TEXT: &str = "board railway.text; depart { say(text.is_empty(String.from(\"\"))); }";

#[test]
fn railway_from_flag() {
    let work = locomotive::private_temp_dir("train-libs-flag").unwrap();
    let rw = work.join("rw");
    copy_dir(&repo().join("railway"), &rw);
    let (out, exe) = trainc(&work, USE_TEXT, &["--railway", rw.to_str().unwrap()], &[], true);
    assert!(out.status.success(), "{}", stderr(&out));
    assert_eq!(run(&exe), "true\n");
    std::fs::remove_dir_all(work).unwrap();
}

#[test]
fn railway_from_environment() {
    let work = locomotive::private_temp_dir("train-libs-env").unwrap();
    let rw = work.join("rw");
    copy_dir(&repo().join("railway"), &rw);
    let (out, exe) = trainc(&work, USE_TEXT, &[], &[("TRAIN_RAILWAY", &rw)], true);
    assert!(out.status.success(), "{}", stderr(&out));
    assert_eq!(run(&exe), "true\n");
    // The flag wins over the environment: a bad flag path fails even with a good variable.
    let (out, _) = trainc(
        &work,
        USE_TEXT,
        &["--railway", work.join("missing").to_str().unwrap()],
        &[("TRAIN_RAILWAY", &rw)],
        false,
    );
    assert!(!out.status.success());
    assert!(stderr(&out).contains("T0089") && stderr(&out).contains("--railway"), "{}", stderr(&out));
    std::fs::remove_dir_all(work).unwrap();
}

/// Editing Railway changes what the already-built compiler produces.
#[test]
fn modified_railway_is_picked_up_without_rebuilding() {
    let work = locomotive::private_temp_dir("train-libs-mod").unwrap();
    let rw = work.join("rw");
    copy_dir(&repo().join("railway"), &rw);
    // A new function in an existing module...
    let text = rw.join("text.carriage");
    let mut src = std::fs::read_to_string(&text).unwrap();
    src.push_str("\npub fn excited(s: String) -> String {\n    \"{s}!!!\"\n}\n");
    std::fs::write(&text, src).unwrap();
    // ...and a brand-new module, including a nested one.
    std::fs::write(rw.join("extra.carriage"), "carriage railway.extra;\n\npub fn answer() -> i64 {\n    42\n}\n")
        .unwrap();
    std::fs::create_dir_all(rw.join("deep")).unwrap();
    std::fs::write(rw.join("deep/inner.carriage"), "carriage railway.deep.inner;\n\npub fn two() -> i64 {\n    2\n}\n")
        .unwrap();
    let src = "board railway.text;\nboard railway.extra;\nboard railway.deep.inner;\n\
               depart { say(text.excited(String.from(\"hi\"))); say(extra.answer()); say(inner.two()); }";
    let (out, exe) = trainc(&work, src, &["--railway", rw.to_str().unwrap()], &[], true);
    assert!(out.status.success(), "{}", stderr(&out));
    assert_eq!(run(&exe), "hi!!!\n42\n2\n");
    // The pristine Railway does not have them.
    let (out, _) = trainc(&work, src, &[], &[], false);
    assert!(!out.status.success());
    assert!(stderr(&out).contains("T0032"), "{}", stderr(&out));
    std::fs::remove_dir_all(work).unwrap();
}

#[test]
fn diagnostics_show_the_real_railway_path() {
    let work = locomotive::private_temp_dir("train-libs-path").unwrap();
    let rw = work.join("rw");
    copy_dir(&repo().join("railway"), &rw);
    std::fs::write(rw.join("broken.carriage"), "carriage railway.broken;\npub fn f() -> i64 { \"no\" }\n").unwrap();
    let (out, _) = trainc(&work, "board railway.broken; depart {}", &["--railway", rw.to_str().unwrap()], &[], false);
    assert!(!out.status.success());
    assert!(stderr(&out).contains("broken.carriage"), "{}", stderr(&out));
    assert!(!stderr(&out).contains("<railway>"), "{}", stderr(&out));
    std::fs::remove_dir_all(work).unwrap();
}

#[test]
fn no_railway_rejects_boarding_but_compiles_other_programs() {
    let work = locomotive::private_temp_dir("train-libs-none").unwrap();
    let (out, _) = trainc(&work, USE_TEXT, &["--no-railway"], &[], false);
    assert!(!out.status.success());
    assert!(stderr(&out).contains("T0089") && stderr(&out).contains("Railway is disabled"), "{}", stderr(&out));
    // `Option` comes from the core prelude, which is still loaded.
    let plain =
        "depart { let v: Option<i64> = Option.Some(2); match v { Option.Some(x) => say(x), Option.None => say(0) } }";
    let (out, exe) = trainc(&work, plain, &["--no-railway"], &[], true);
    assert!(out.status.success(), "{}", stderr(&out));
    assert_eq!(run(&exe), "2\n");
    // Railway is not even looked for: a bad directory is irrelevant.
    let (out, _) = trainc(&work, plain, &["--no-railway"], &[("TRAIN_RAILWAY", &work.join("missing"))], false);
    assert!(out.status.success(), "{}", stderr(&out));
    std::fs::remove_dir_all(work).unwrap();
}

#[test]
fn missing_railway_directory_is_diagnosed() {
    let work = locomotive::private_temp_dir("train-libs-missing").unwrap();
    let (out, _) = trainc(&work, USE_TEXT, &[], &[("TRAIN_RAILWAY", &work.join("nowhere"))], false);
    assert!(!out.status.success());
    let err = stderr(&out);
    assert!(err.contains("T0089") && err.contains("TRAIN_RAILWAY") && err.contains("does not exist"), "{err}");
    // Programs that do not board Railway do not need it.
    let (out, _) = trainc(&work, "depart { say(1); }", &[], &[("TRAIN_RAILWAY", &work.join("nowhere"))], false);
    assert!(out.status.success(), "{}", stderr(&out));
    std::fs::remove_dir_all(work).unwrap();
}

#[test]
fn incompatible_versions_are_diagnosed() {
    let work = locomotive::private_temp_dir("train-libs-version").unwrap();
    let rw = work.join("rw");
    copy_dir(&repo().join("railway"), &rw);
    std::fs::write(rw.join("railway.toml"), "name = \"railway\"\nversion = \"7.1.0\"\ncompiler = \"6, 7\"\n").unwrap();
    let (out, _) = trainc(&work, USE_TEXT, &["--railway", rw.to_str().unwrap()], &[], false);
    assert!(!out.status.success());
    let err = stderr(&out);
    assert!(err.contains("T0089") && err.contains("7.1.0") && err.contains(locomotive::VERSION), "{err}");
    // A manifest that is not valid is rejected too.
    std::fs::write(rw.join("railway.toml"), "name = railway\n").unwrap();
    let (out, _) = trainc(&work, USE_TEXT, &["--railway", rw.to_str().unwrap()], &[], false);
    assert!(stderr(&out).contains("invalid Railway manifest"), "{}", stderr(&out));
    std::fs::remove_dir_all(work).unwrap();
}

#[test]
fn custom_core_prelude_directory_works() {
    let work = locomotive::private_temp_dir("train-libs-core").unwrap();
    let core = work.join("core");
    copy_dir(&repo().join("core"), &core);
    let plain =
        "depart { let v: Option<i64> = Option.Some(5); match v { Option.Some(x) => say(x), Option.None => say(0) } }";
    let (out, exe) = trainc(&work, plain, &["--core", core.to_str().unwrap()], &[], true);
    assert!(out.status.success(), "{}", stderr(&out));
    assert_eq!(run(&exe), "5\n");
    // A core library may add public types that every module sees.
    let mut prelude = std::fs::read_to_string(core.join("prelude.carriage")).unwrap();
    prelude.push_str("\npub struct Pair {\n    pub a: i64,\n    pub b: i64,\n}\n");
    std::fs::write(core.join("prelude.carriage"), prelude).unwrap();
    let uses = "depart { let p = Pair { a: 1, b: 2 }; say(p.a + p.b); }";
    let (out, exe) = trainc(&work, uses, &["--core", core.to_str().unwrap()], &[], true);
    assert!(out.status.success(), "{}", stderr(&out));
    assert_eq!(run(&exe), "3\n");
    // The stock core does not define it.
    let (out, _) = trainc(&work, uses, &[], &[], false);
    assert!(!out.status.success());
    // A missing core directory is fatal and explained.
    let (out, _) = trainc(&work, plain, &[], &[("TRAIN_CORE", &work.join("nope"))], false);
    assert!(!out.status.success());
    assert!(stderr(&out).contains("T0089") && stderr(&out).contains("TRAIN_CORE"), "{}", stderr(&out));
    // An incompatible core is rejected naming both versions.
    std::fs::write(core.join("core.toml"), "name = \"core\"\nversion = \"9.0.0\"\ncompiler = \"9\"\n").unwrap();
    let (out, _) = trainc(&work, plain, &["--core", core.to_str().unwrap()], &[], false);
    let err = stderr(&out);
    assert!(err.contains("9.0.0") && err.contains(locomotive::VERSION), "{err}");
    std::fs::remove_dir_all(work).unwrap();
}

#[test]
fn project_files_cannot_shadow_railway() {
    let work = locomotive::private_temp_dir("train-libs-shadow").unwrap();
    std::fs::create_dir_all(work.join("railway")).unwrap();
    std::fs::write(
        work.join("railway/text.carriage"),
        "carriage railway.text;\npub fn is_empty(s: String) -> bool { false }\n",
    )
    .unwrap();
    let (out, exe) = trainc(&work, USE_TEXT, &[], &[], true);
    assert!(out.status.success(), "{}", stderr(&out));
    assert_eq!(run(&exe), "true\n");
    std::fs::remove_dir_all(work).unwrap();
}
