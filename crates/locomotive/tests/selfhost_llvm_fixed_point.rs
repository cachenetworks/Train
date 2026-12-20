//! Self-compile fixed point of the LLVM backend (`selfhost/src/llvm.carriage`).
//!
//! 1. `trainc` builds `selfhost/src/compile_paths_llvm.train` (stage 0).
//! 2. Stage 0 compiles that source to LLVM IR (`stage0.ll`); clang builds it,
//!    with the C runtime exported by `runtime/rt_export.c`, into stage 1.
//! 3. Stage 1 compiles the source again (`stage1.ll`); clang builds stage 2.
//! 4. Stage 2 compiles it a third time (`stage2.ll`).
//!
//! The test passes when the three IR files are byte-identical. It is ignored by
//! default because stage 0 (built by `trainc`) needs several minutes. Run it
//! with `cargo test -p locomotive --test selfhost_llvm_fixed_point -- --ignored
//! --nocapture`. Without clang it prints `skipped: clang not found`.
use std::io::Write;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

fn find_clang() -> Option<PathBuf> {
    if let Ok(path) = std::env::var("TRAIN_CLANG") {
        if Path::new(&path).is_file() {
            return Some(PathBuf::from(path));
        }
    }
    let probe = |program: &Path| Command::new(program).arg("--version").output().is_ok_and(|o| o.status.success());
    if probe(Path::new("clang")) {
        return Some(PathBuf::from("clang"));
    }
    let fixed = PathBuf::from(r"C:\Program Files\LLVM\bin\clang.exe");
    (fixed.is_file() && probe(&fixed)).then_some(fixed)
}

/// Run a path driver with the entry path on stdin and return its IR.
fn compile(driver: &Path, entry: &Path) -> Vec<u8> {
    let mut child = Command::new(driver)
        .env("TRAIN_RAILWAY", repo().join("railway"))
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .spawn()
        .unwrap();
    child.stdin.take().unwrap().write_all(entry.to_str().unwrap().replace('\\', "/").as_bytes()).unwrap();
    let out = child.wait_with_output().unwrap();
    assert!(
        out.status.success(),
        "{} failed: {}",
        driver.display(),
        String::from_utf8_lossy(&out.stdout).lines().take(20).collect::<Vec<_>>().join("\n")
    );
    out.stdout
}

#[test]
#[ignore = "takes minutes; see module docs"]
fn llvm_backend_compiles_itself_to_a_fixed_point() {
    let Some(clang) = find_clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG or install LLVM)");
        return;
    };
    let root = repo().join("selfhost");
    let dir = locomotive::private_temp_dir("train-llvm-fixed").unwrap();
    let objects = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .static_crt(true)
        .cargo_metadata(false)
        .out_dir(&dir)
        .file(root.join("runtime/input.c"))
        .file(root.join("runtime/files.c"))
        .compile_intermediates();
    let entry = root.join("src/compile_paths_llvm.train");
    let stage0 = dir.join(locomotive::exe_name("stage0"));
    let status = Command::new(env!("CARGO_BIN_EXE_trainc"))
        .arg(&entry)
        .arg("--link")
        .arg(&objects[0])
        .arg("--link")
        .arg(&objects[1])
        .arg("-o")
        .arg(&stage0)
        .status()
        .unwrap();
    assert!(status.success(), "trainc could not build the LLVM driver");
    // The exported runtime and the input/file shims, built by clang so every
    // stage links the same C objects.
    let build_c = |source: &str, out: &str| {
        let obj = dir.join(out);
        let ok = Command::new(&clang)
            .args(["-c", "-O1", "-w"])
            .arg(root.join("runtime").join(source))
            .arg("-o")
            .arg(&obj)
            .status()
            .unwrap()
            .success();
        assert!(ok, "clang could not build {source}");
        obj
    };
    let rt = build_c("rt_export.c", "rt.o");
    let input = build_c("input.c", "input.o");
    let files = build_c("files.c", "files.o");
    let build_ir = |ir: &[u8], name: &str| {
        let ll = dir.join(format!("{name}.ll"));
        std::fs::write(&ll, ir).unwrap();
        let exe = dir.join(locomotive::exe_name(name));
        let out = Command::new(&clang)
            .args(["-O1", "-Wno-override-module"])
            .arg(&ll)
            .arg(&rt)
            .arg(&input)
            .arg(&files)
            .arg("-o")
            .arg(&exe)
            .output()
            .unwrap();
        assert!(out.status.success(), "clang rejected {name}.ll: {}", String::from_utf8_lossy(&out.stderr));
        exe
    };
    let ir0 = compile(&stage0, &entry);
    let stage1 = build_ir(&ir0, "stage1");
    let ir1 = compile(&stage1, &entry);
    let stage2 = build_ir(&ir1, "stage2");
    let ir2 = compile(&stage2, &entry);
    println!("IR sizes: {} {} {}", ir0.len(), ir1.len(), ir2.len());
    let same = ir0 == ir1 && ir1 == ir2;
    let _ = std::fs::remove_dir_all(&dir);
    assert!(same, "stage 0, 1 and 2 emitted different IR");
}
