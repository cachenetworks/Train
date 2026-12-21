//! Cross-target runs of the Train-written compiler (`trainself`) from an
//! x86-64 Linux host: Linux arm64 under qemu-user, Windows (x86_64-w64-mingw32)
//! under Wine, and macOS object files only. Each test runs
//! `scripts/trainself_cross_check.sh`, which prints `skipped:` and succeeds
//! when the emulator or cross toolchain is missing. With
//! `TRAIN_WINDOWS_CLANG_DIR` set to the `bin` directory of an unpacked
//! llvm-mingw, the Windows run uses that clang under Wine and also runs the
//! end-to-end tool checks (`scripts/trainself_tool_check.py --wine`). They
//! take minutes each, so they are ignored by default:
//!
//! `cargo test -p locomotive --test selfhost_cross -- --ignored --nocapture`

use std::path::PathBuf;
use std::process::Command;

fn run(target: &str) {
    if cfg!(not(all(target_os = "linux", target_arch = "x86_64"))) {
        println!("skipped: the cross check runs on x86-64 Linux hosts");
        return;
    }
    let root = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../..");
    let work = root.join("target").join(format!("selfhost-cross-{target}"));
    let _ = std::fs::create_dir_all(&work);
    let out = Command::new("bash")
        .arg(root.join("scripts/trainself_cross_check.sh"))
        .arg(target)
        .arg(&work)
        .output()
        .expect("bash runs");
    let text = String::from_utf8_lossy(&out.stdout);
    print!("{text}{}", String::from_utf8_lossy(&out.stderr));
    assert!(out.status.success(), "{target} cross check failed:\n{text}");
}

#[test]
#[ignore = "slow; needs qemu-aarch64 and an aarch64 sysroot"]
fn cross_aarch64_linux() {
    run("aarch64-linux");
}

#[test]
#[ignore = "slow; needs wine and mingw-w64"]
fn cross_windows_gnu_wine() {
    run("windows-gnu");
}

#[test]
#[ignore = "slow; compiles Mach-O objects only"]
fn cross_macos_objects() {
    run("macos");
}
