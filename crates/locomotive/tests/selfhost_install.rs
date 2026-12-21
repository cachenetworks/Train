//! The Rust-free install (D-096): `scripts/install.sh` builds the
//! Train-written toolchain and a project is then created, built, run, tested,
//! formatted and linted with `cargo`, `rustc`, `trainc` (and, in the second
//! case, clang) absent from `PATH`.
//!
//! - `rust_free_install_builds_and_runs_a_project` (ignored, many minutes):
//!   the default install, from the LLVM IR seeds with clang. The project is
//!   then used twice: with clang on `PATH` (programs are linked by clang) and
//!   without (the installed `train` falls back to the native back end and
//!   says so).
//! - `clang_free_install_from_an_existing_trainself` (ignored, many minutes):
//!   `install.sh --from-trainself EXE` with no clang on `PATH`, EXE being a
//!   `trainself` linked from the seeds beforehand; the bootstrap must reach a
//!   fixed point natively and the project is used without clang.
//! - `installer_rejects_bad_options`: quick checks of the option parser.
//!
//! Each case works in a directory under Cargo's target directory that is
//! removed afterwards, also when the case fails. The slow cases run only on
//! Linux x86-64 (the native back end's one target) with clang and python3.
//! The file is Unix only (`install.sh`, symlinked commands); the Windows
//! installer is checked by `.github/workflows/platforms-windows.yml`.
#![cfg(unix)]
use std::path::{Path, PathBuf};
use std::process::{Command, Output};

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

/// A directory removed when dropped.
struct Scratch(PathBuf);

impl Scratch {
    fn new(tag: &str) -> Scratch {
        let base = Path::new(env!("CARGO_TARGET_TMPDIR"));
        let nanos = std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_nanos();
        let dir = base.join(format!("install-{tag}-{}-{nanos}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        Scratch(dir)
    }
}

impl Drop for Scratch {
    fn drop(&mut self) {
        let _ = std::fs::remove_dir_all(&self.0);
    }
}

fn which(name: &str) -> Option<PathBuf> {
    let path = std::env::var_os("PATH")?;
    std::env::split_paths(&path).map(|dir| dir.join(name)).find(|p| p.is_file())
}

/// A directory of links to the commands the installer and the tools use, so
/// that it can stand for all of `PATH`: no cargo, rustc or trainc, and clang
/// only when `clang` is true.
fn shim_path(dir: &Path, clang: bool) -> PathBuf {
    let bin = dir.join("shims");
    std::fs::create_dir_all(&bin).unwrap();
    let mut names =
        vec!["sh", "python3", "dirname", "uname", "rm", "mkdir", "mv", "chmod", "cat", "sed", "head", "timeout", "env"];
    if clang {
        names.push("clang");
    }
    for name in names {
        let found = which(name).unwrap_or_else(|| panic!("`{name}` is not on PATH"));
        std::os::unix::fs::symlink(&found, bin.join(name)).unwrap();
    }
    for absent in ["cargo", "rustc", "trainc", "junction"] {
        assert!(!bin.join(absent).exists());
    }
    bin
}

fn text(bytes: &[u8]) -> String {
    String::from_utf8_lossy(bytes).into_owned()
}

/// Run `program` with `PATH` set to `path` only and the Train variables cleared.
fn run(program: &Path, args: &[&str], cwd: &Path, home: &Path, path: &Path) -> Output {
    let mut command = Command::new(program);
    command.args(args).current_dir(cwd).env("PATH", path).env("TRAIN_HOME", home);
    for name in ["TRAIN_CLANG", "TRAIN_RT", "TRAIN_CORE", "TRAIN_RAILWAY", "TRAIN_BACKEND", "TRAIN_BOOTSTRAP_TMP"] {
        command.env_remove(name);
    }
    command.output().unwrap()
}

fn ok(label: &str, out: &Output) {
    assert!(
        out.status.success(),
        "{label} failed ({:?})\n{}{}",
        out.status.code(),
        text(&out.stdout),
        text(&out.stderr)
    );
}

fn usable() -> bool {
    if !cfg!(all(target_os = "linux", target_arch = "x86_64")) {
        println!("skipped: the Rust-free install is tested on Linux x86-64 only");
        return false;
    }
    if which("clang").is_none() || which("python3").is_none() {
        println!("skipped: clang and python3 are needed");
        return false;
    }
    true
}

const NOTICE: &str = "note: clang not found; building with the native back end";

/// `train new`, `depart`, `test`, `fmt --check` and `lint` on a fresh project
/// with the installed launchers and nothing else of Rust's on `PATH`.
fn use_project(home: &Path, work: &Path, path: &Path, clang: bool) {
    let train = home.join("bin/train");
    let name = if clang { "with-clang" } else { "without-clang" };
    let made = run(&train, &["new", name], work, home, path);
    ok("train new", &made);
    assert!(text(&made.stdout).contains(&format!("Laid new track: `{name}`")), "{}", text(&made.stdout));
    let project = work.join(name);
    let depart = run(&train, &["depart"], &project, home, path);
    ok("train depart", &depart);
    assert_eq!(text(&depart.stdout), "Hello from Train!\nThe answer is 42\n");
    assert_eq!(text(&depart.stderr).contains(NOTICE), !clang, "{}", text(&depart.stderr));
    let test = run(&train, &["test"], &project, home, path);
    ok("train test", &test);
    let report = text(&test.stderr);
    assert!(report.contains("ticket tests/basics.ticket ... punched"), "{report}");
    assert!(report.contains("result: 1 passed, 0 failed"), "{report}");
    assert_eq!(report.matches(NOTICE).count(), usize::from(!clang), "{report}");
    let fmt = run(&train, &["fmt", "--check"], &project, home, path);
    ok("train fmt --check", &fmt);
    assert!(text(&fmt.stderr).contains("2 file(s) checked, 0 need formatting."), "{}", text(&fmt.stderr));
    let lint = run(&train, &["lint"], &project, home, path);
    ok("train lint", &lint);
    assert!(text(&lint.stderr).contains("Inspector found nothing to report."), "{}", text(&lint.stderr));
    // The executable `depart` built is native code either way.
    let exe = std::fs::read(project.join("build/debug").join(name)).unwrap();
    assert!(exe.starts_with(b"\x7fELF"));
}

/// The toolchain the installer lays out (D-096).
fn check_layout(home: &Path) {
    let toolchain = home.join("toolchains/selfhost");
    for tool in ["train", "trainself", "trainfmt", "trainlint", "trainlsp", "rt/rt.ll"] {
        assert!(toolchain.join("bin").join(tool).is_file(), "missing bin/{tool}");
    }
    for lib in ["railway/railway.toml", "core/core.toml"] {
        assert!(toolchain.join("lib/train").join(lib).is_file(), "missing lib/train/{lib}");
    }
    for launcher in ["train", "trainself", "trainfmt", "trainlint", "trainlsp", "signal"] {
        assert!(home.join("bin").join(launcher).is_file(), "missing launcher {launcher}");
    }
    assert!(!home.join("bin/trainc").exists());
    assert!(!home.join("toolchains/.selfhost.partial").exists());
}

#[test]
#[ignore = "builds the whole toolchain from the seeds: many minutes"]
fn rust_free_install_builds_and_runs_a_project() {
    if !usable() {
        return;
    }
    let scratch = Scratch::new("seeds");
    let home = scratch.0.join("home");
    let with = shim_path(&scratch.0.join("with"), true);
    let mut install = Command::new(which("sh").unwrap());
    install
        .arg(repo().join("scripts/install.sh"))
        .env("PATH", &with)
        .env("TRAIN_HOME", &home)
        .env("TRAIN_BOOTSTRAP_TMP", &scratch.0)
        .env("HOME", &scratch.0);
    for name in ["TRAIN_CLANG", "TRAIN_RT", "TRAIN_CORE", "TRAIN_RAILWAY"] {
        install.env_remove(name);
    }
    let installed = install.output().unwrap();
    ok("install.sh", &installed);
    let said = text(&installed.stdout);
    assert!(said.contains("fixed point:") && said.contains("seeds are current"), "{said}");
    check_layout(&home);
    use_project(&home, &scratch.0, &with, true);
    let without = shim_path(&scratch.0.join("without"), false);
    use_project(&home, &scratch.0, &without, false);
}

#[test]
#[ignore = "rebuilds the compiler natively until it reaches a fixed point: many minutes"]
fn clang_free_install_from_an_existing_trainself() {
    if !usable() {
        return;
    }
    let scratch = Scratch::new("native");
    // Stage 0: a trainself linked from the seeds (clang is used for this
    // only, standing for a previous release).
    let seed = repo().join("selfhost/seed");
    let rt = repo().join("selfhost/rt");
    let stage0 = scratch.0.join("trainself-stage0");
    let mut link = Command::new("clang");
    link.args(["-O1", "-Wno-override-module"]).arg(seed.join("trainself.ll")).arg(seed.join("rt.ll"));
    for name in ["arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", "fs_unix.ll", "platform_unix.ll"] {
        link.arg(rt.join(name));
    }
    ok("linking stage 0", &link.arg("-o").arg(&stage0).output().unwrap());

    let home = scratch.0.join("home");
    let without = shim_path(&scratch.0.join("without"), false);
    let mut install = Command::new(which("sh").unwrap());
    install
        .arg(repo().join("scripts/install.sh"))
        .arg("--from-trainself")
        .arg(&stage0)
        .env("PATH", &without)
        .env("TRAIN_HOME", &home)
        .env("TRAIN_BOOTSTRAP_TMP", &scratch.0)
        .env("HOME", &scratch.0);
    for name in ["TRAIN_CLANG", "TRAIN_RT", "TRAIN_CORE", "TRAIN_RAILWAY"] {
        install.env_remove(name);
    }
    let installed = install.output().unwrap();
    ok("install.sh --from-trainself", &installed);
    let said = text(&installed.stdout);
    assert!(said.contains("fixed point: the rebuilt compiler rebuilds itself to identical bytes"), "{said}");
    assert!(said.contains("seeds are current"), "{said}");
    check_layout(&home);
    use_project(&home, &scratch.0, &without, false);
}

#[test]
fn installer_rejects_bad_options() {
    let Some(sh) = which("sh") else { return };
    let scratch = Scratch::new("options");
    let script = repo().join("scripts/install.sh");
    let bad = Command::new(&sh).arg(&script).arg("--frobnicate").env("TRAIN_HOME", &scratch.0).output().unwrap();
    assert_eq!(bad.status.code(), Some(2));
    assert!(text(&bad.stderr).contains("unknown option `--frobnicate`"), "{}", text(&bad.stderr));
    let missing =
        Command::new(&sh).arg(&script).arg("--from-trainself").env("TRAIN_HOME", &scratch.0).output().unwrap();
    assert_eq!(missing.status.code(), Some(2));
    assert!(text(&missing.stderr).contains("--from-trainself needs a trainself executable"));
}
