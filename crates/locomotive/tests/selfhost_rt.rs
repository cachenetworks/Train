//! The Train-written runtime in `selfhost/rt/` (strings, vectors and boxes
//! over the raw-memory primitives in `mem.ll`). `check.train` drives every
//! runtime function; its output must match `check.out` and `check.err`.
//!
//! The primitives are LLVM IR, so the test needs clang: `TRAIN_CLANG`, then
//! `clang` on PATH, then the default Windows install. Without clang the test
//! prints a notice and passes without checking anything.
use std::path::{Path, PathBuf};
use std::process::Command;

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

#[test]
fn train_runtime_matches_expected_output() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let rt = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../selfhost/rt");
    let work = std::env::temp_dir().join(format!("train-rt-{}", std::process::id()));
    std::fs::create_dir_all(&work).unwrap();
    let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
    let mut objects = Vec::new();
    for source in ["mem.ll", platform] {
        let object = work.join(source).with_extension("o");
        let built = Command::new(&clang)
            .arg("-c")
            .arg("-O1")
            .arg("-Wno-override-module")
            .arg(rt.join(source))
            .arg("-o")
            .arg(&object)
            .output()
            .unwrap();
        assert!(built.status.success(), "clang rejected {source}: {}", String::from_utf8_lossy(&built.stderr));
        objects.push(object);
    }
    let exe = work.join(locomotive::exe_name("rt_check"));
    let mut build = Command::new(env!("CARGO_BIN_EXE_trainc"));
    build.arg(rt.join("check.train"));
    for object in &objects {
        build.arg("--link").arg(object);
    }
    let built = build.arg("-o").arg(&exe).output().unwrap();
    assert!(built.status.success(), "trainc rejected the runtime: {}", String::from_utf8_lossy(&built.stderr));
    let ran = Command::new(&exe).output().unwrap();
    let text = |bytes: &[u8]| String::from_utf8_lossy(bytes).replace("\r\n", "\n");
    let want = |name: &str| std::fs::read_to_string(rt.join(name)).unwrap().replace("\r\n", "\n");
    assert_eq!(text(&ran.stdout), want("check.out"));
    assert_eq!(text(&ran.stderr), want("check.err"));
    assert_eq!(ran.status.code(), Some(101));
    let _ = std::fs::remove_dir_all(&work);
}
