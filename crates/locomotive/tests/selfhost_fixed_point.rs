//! Self-compile fixed point for the self-hosted compiler in `selfhost/`.
//!
//! 1. `trainc` builds `selfhost/src/compile_paths.train` (stage 1).
//! 2. Stage 1 compiles the same source to C (`stage1.c`).
//! 3. The host C compiler builds `stage1.c` into stage 2, the compiler
//!    compiled by itself.
//! 4. Stage 2 compiles the same source again (`stage2.c`).
//!
//! The test passes when `stage1.c` and `stage2.c` are byte-identical.
//!
//! It is ignored by default because it takes minutes and several gigabytes of
//! memory. Run it with
//! `cargo test -p locomotive --test selfhost_fixed_point -- --ignored`.
use std::io::Write;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

/// Run a path driver with the entry path on stdin and return its stdout.
fn compile(driver: &Path, entry: &Path) -> Vec<u8> {
    let mut command = if cfg!(unix) {
        // The self-compiled compiler recurses deeply on its own source.
        let mut c = Command::new("sh");
        c.arg("-c").arg("ulimit -s unlimited 2>/dev/null; exec \"$0\"").arg(driver);
        c
    } else {
        Command::new(driver)
    };
    let mut child = command.stdin(Stdio::piped()).stdout(Stdio::piped()).spawn().unwrap();
    child.stdin.take().unwrap().write_all(entry.to_str().unwrap().replace('\\', "/").as_bytes()).unwrap();
    let out = child.wait_with_output().unwrap();
    assert!(
        out.status.success(),
        "{} failed on {}: {}",
        driver.display(),
        entry.display(),
        String::from_utf8_lossy(&out.stdout).lines().take(20).collect::<Vec<_>>().join("\n")
    );
    out.stdout
}

#[test]
#[ignore = "self-compiles the whole compiler twice; see module docs"]
fn self_hosted_compiler_reaches_a_fixed_point() {
    let src = repo().join("selfhost/src");
    let runtime = repo().join("selfhost/runtime");
    let entry = src.join("compile_paths.train");
    let work = std::env::temp_dir().join(format!("train-fixed-point-{}", std::process::id()));
    std::fs::create_dir_all(&work).unwrap();
    let objects = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .static_crt(true)
        .cargo_metadata(false)
        .out_dir(&work)
        .file(runtime.join("input.c"))
        .file(runtime.join("files.c"))
        .compile_intermediates();

    let stage1 = work.join(locomotive::exe_name("stage1"));
    let mut build = Command::new(env!("CARGO_BIN_EXE_trainc"));
    build.arg(&entry).arg("--release");
    for object in &objects {
        build.arg("--link").arg(object);
    }
    assert!(
        build.arg("-o").arg(&stage1).status().unwrap().success(),
        "trainc could not build the self-hosted compiler"
    );

    let stage1_c = compile(&stage1, &entry);
    std::fs::write(work.join("stage1.c"), &stage1_c).unwrap();

    let tool = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .cargo_metadata(false)
        .out_dir(&work)
        .get_compiler();
    let stage2 = work.join(locomotive::exe_name("stage2"));
    let mut cc = tool.to_command();
    cc.current_dir(&work).arg("stage1.c").arg(runtime.join("input.c")).arg(runtime.join("files.c"));
    if tool.is_like_msvc() {
        cc.arg("/I").arg(&runtime).arg(format!("/Fe{}", stage2.display())).arg("/link").arg("/STACK:268435456");
    } else {
        cc.arg("-I").arg(&runtime).arg("-o").arg(&stage2);
    }
    assert!(cc.status().unwrap().success(), "the host C compiler rejected the self-compiled compiler");

    let stage2_c = compile(&stage2, &entry);
    std::fs::write(work.join("stage2.c"), &stage2_c).unwrap();
    assert!(stage1_c.len() > 100_000, "stage 1 produced an implausibly small program");
    assert!(stage1_c == stage2_c, "stage 1 and stage 2 disagree; compare stage1.c and stage2.c in {}", work.display());
    // The checked-in seed is the same program, so the Rust-built and the
    // seed-built compilers agree.
    let seed = std::fs::read(repo().join("selfhost/seed/compile_paths.c")).unwrap();
    assert!(
        lf(&stage1_c) == lf(&seed),
        "selfhost/seed/compile_paths.c is stale; run scripts/selfhost_bootstrap.py --update"
    );
    let _ = std::fs::remove_dir_all(&work);
}

fn lf(bytes: &[u8]) -> Vec<u8> {
    String::from_utf8_lossy(bytes).replace("\r\n", "\n").into_bytes()
}

/// The Rust-free bootstrap: the checked-in C seed, built with only the host C
/// compiler, compiles the compiler's Train source back to the seed itself.
/// `scripts/selfhost_bootstrap.py` does the same outside cargo.
#[test]
fn seed_rebuilds_the_compiler_without_trainc() {
    let runtime = repo().join("selfhost/runtime");
    let entry = repo().join("selfhost/src/compile_paths.train");
    let seed_path = repo().join("selfhost/seed/compile_paths.c");
    let seed = std::fs::read(&seed_path).unwrap();
    let work = std::env::temp_dir().join(format!("train-seed-{}", std::process::id()));
    std::fs::create_dir_all(&work).unwrap();
    let tool = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .cargo_metadata(false)
        .out_dir(&work)
        .get_compiler();
    let exe = work.join(locomotive::exe_name("seeded"));
    let mut cc = tool.to_command();
    cc.current_dir(&work).arg(&seed_path).arg(runtime.join("input.c")).arg(runtime.join("files.c"));
    if tool.is_like_msvc() {
        cc.arg("/I").arg(&runtime).arg(format!("/Fe{}", exe.display())).arg("/link").arg("/STACK:268435456");
    } else {
        cc.arg("-w").arg("-I").arg(&runtime).arg("-o").arg(&exe);
    }
    assert!(cc.status().unwrap().success(), "the host C compiler rejected the seed");
    let emitted = compile(&exe, &entry);
    assert!(
        lf(&emitted) == lf(&seed),
        "selfhost/seed/compile_paths.c is stale; run scripts/selfhost_bootstrap.py --update"
    );
    let _ = std::fs::remove_dir_all(&work);
}
