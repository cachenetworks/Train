use std::path::{Path, PathBuf};
use std::process::Command;

struct Env {
    home: PathBuf,
    work: PathBuf,
}

impl Env {
    fn new(name: &str) -> Env {
        let base = std::env::temp_dir().join(format!("junction_{name}_{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&base);
        let env = Env { home: base.join("home"), work: base.join("work") };
        std::fs::create_dir_all(&env.work).unwrap();
        env
    }

    fn run(&self, dir: &Path, args: &[&str]) -> (bool, String, String) {
        let out = Command::new(env!("CARGO_BIN_EXE_junction"))
            .current_dir(dir)
            .env("TRAIN_HOME", &self.home)
            .env_remove("TRAIN_TOOLCHAIN")
            .args(args)
            .output()
            .unwrap();
        let text = |b: &[u8]| String::from_utf8_lossy(b).replace("\r\n", "\n");
        (out.status.success(), text(&out.stdout), text(&out.stderr))
    }
}

impl Drop for Env {
    /// Each run copies the tools (hundreds of megabytes): never leave them behind.
    fn drop(&mut self) {
        if let Some(base) = self.home.parent() {
            let _ = std::fs::remove_dir_all(base);
        }
    }
}

/// A build directory holding a copy of the workspace's `train` binary.
fn fake_tools(dir: &Path) {
    std::fs::create_dir_all(dir).unwrap();
    let exe = format!("train{}", std::env::consts::EXE_SUFFIX);
    let real = Path::new(env!("CARGO_BIN_EXE_junction")).with_file_name(&exe);
    assert!(real.is_file(), "run `cargo build -p train-cli` first: {}", real.display());
    std::fs::copy(real, dir.join(&exe)).unwrap();
}

#[test]
fn install_switch_pin_and_run() {
    let env = Env::new("flow");
    let a = env.work.join("build-a");
    let b = env.work.join("build-b");
    fake_tools(&a);
    fake_tools(&b);

    // The name defaults to `train version`.
    let (ok, out, err) = env.run(&env.work, &["install", a.to_str().unwrap()]);
    assert!(ok, "{err}");
    let version = out.trim().strip_prefix("installed `").unwrap().split('`').next().unwrap().to_string();
    assert!(version.chars().next().unwrap().is_ascii_digit(), "{out}");
    let (ok, _, err) = env.run(&env.work, &["install", b.to_str().unwrap(), "--name", "dev"]);
    assert!(ok, "{err}");

    // The first install became the default.
    let (_, list, _) = env.run(&env.work, &["list"]);
    assert_eq!(list, format!(">* {version}\n   dev\n"));
    let (ok, which, _) = env.run(&env.work, &["which"]);
    assert!(ok && which.contains(&version), "{which}");

    // A pin overrides the default for its directory and below.
    let project = env.work.join("project/src");
    std::fs::create_dir_all(&project).unwrap();
    let (ok, _, err) = env.run(&env.work.join("project"), &["pin", "dev"]);
    assert!(ok, "{err}");
    let (_, which, _) = env.run(&project, &["which", "train"]);
    assert!(which.contains("dev"), "{which}");
    let (ok, out, err) = env.run(&project, &["run", "train", "version"]);
    assert!(ok && out.starts_with("train "), "{err}");

    let (ok, _, err) = env.run(&env.work, &["default", "missing"]);
    assert!(!ok && err.contains("not installed"), "{err}");
    let (ok, _, err) = env.run(&env.work, &["which", "cargo"]);
    assert!(!ok && err.contains("unknown tool"), "{err}");
    let (ok, _, err) = env.run(&env.work, &["install", a.to_str().unwrap(), "--name", "../x"]);
    assert!(!ok && err.contains("invalid toolchain name"), "{err}");

    let (ok, _, _) = env.run(&env.work, &["remove", &version]);
    assert!(ok);
    let (ok, _, err) = env.run(&env.work, &["which"]);
    assert!(!ok && err.contains("no toolchain is active"), "{err}");
}

/// Railway and the core library are installed beside `bin/`, where trainc finds them.
#[test]
fn install_copies_libraries_next_to_bin() {
    let env = Env::new("libs");
    let pkg = env.work.join("pkg");
    fake_tools(&pkg.join("bin"));
    for lib in ["railway", "core"] {
        let dir = pkg.join("lib/train").join(lib);
        std::fs::create_dir_all(dir.join("sub")).unwrap();
        std::fs::write(dir.join(format!("{lib}.toml")), "x").unwrap();
        std::fs::write(dir.join("sub/m.carriage"), "y").unwrap();
    }
    let (ok, out, err) = env.run(&env.work, &["install", pkg.join("bin").to_str().unwrap(), "--name", "t"]);
    assert!(ok, "{err}");
    assert!(out.contains("railway") && out.contains("core"), "{out}");
    let installed = env.home.join("toolchains/t/lib/train");
    assert!(installed.join("railway/railway.toml").is_file());
    assert!(installed.join("railway/sub/m.carriage").is_file());
    assert!(installed.join("core/core.toml").is_file());
}
