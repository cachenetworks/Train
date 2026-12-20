//! Shared harness for tests that compile programs with the self-hosted LLVM
//! backend (`selfhost/src/llvm.carriage`). `trainc` builds the stdin drivers
//! `compile_llvm.train` (source on stdin) and `compile_paths_llvm.train` (entry
//! path on stdin), linked with the IR input shims `io.ll` and the platform
//! file; the runtime (`rt.carriage` in library mode plus the IR files of
//! `selfhost/rt`) is built once per harness. No C is compiled.
//!
//! clang is found through `TRAIN_CLANG`, then `clang` on `PATH`, then
//! `C:\Program Files\LLVM\bin\clang.exe`. Without it `Backend::new` prints
//! `skipped: clang not found` and returns `None`.
#![allow(dead_code)]

use std::io::Write;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

pub fn find_clang() -> Option<PathBuf> {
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
    if fixed.is_file() && probe(&fixed) {
        return Some(fixed);
    }
    None
}

pub struct Backend {
    /// Scratch directory of this harness.
    pub dir: PathBuf,
    /// `selfhost/`.
    pub root: PathBuf,
    clang: PathBuf,
    compile: PathBuf,
    compile_paths: PathBuf,
    runtime: Vec<PathBuf>,
}

/// Run `exe` with `input` on stdin; return its exit status and stdout.
pub fn drive(exe: &Path, input: &[u8], railway: Option<&Path>) -> (Option<i32>, String) {
    let mut command = Command::new(exe);
    command.env_remove("TRAIN_RAILWAY").stdin(Stdio::piped()).stdout(Stdio::piped()).stderr(Stdio::piped());
    if let Some(dir) = railway {
        command.env("TRAIN_RAILWAY", dir);
    }
    let mut child = command.spawn().unwrap();
    child.stdin.take().unwrap().write_all(input).unwrap();
    let out = child.wait_with_output().unwrap();
    (out.status.code(), String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"))
}

impl Backend {
    /// Build the drivers and the runtime in a fresh directory named by `tag`.
    pub fn new(tag: &str) -> Option<Backend> {
        let Some(clang) = find_clang() else {
            eprintln!("skipped: clang not found");
            return None;
        };
        let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../selfhost");
        let dir = std::env::temp_dir().join(format!("train-llvm-{tag}-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
        let ir_object = |path: &Path, name: &str| {
            let object = dir.join(format!("{name}.o"));
            let built = Command::new(&clang)
                .args(["-c", "-O1", "-Wno-override-module"])
                .arg(path)
                .arg("-o")
                .arg(&object)
                .output()
                .unwrap();
            assert!(
                built.status.success(),
                "clang rejected {}: {}",
                path.display(),
                String::from_utf8_lossy(&built.stderr)
            );
            object
        };
        let shims = [ir_object(&root.join("rt/io.ll"), "io"), ir_object(&root.join("rt").join(platform), "platform")];
        let build = |driver: &str| {
            let exe = dir.join(locomotive::exe_name(driver.trim_end_matches(".train")));
            let mut command = Command::new(env!("CARGO_BIN_EXE_trainc"));
            command.arg(root.join("src").join(driver));
            for object in &shims {
                command.arg("--link").arg(object);
            }
            assert!(command.arg("-o").arg(&exe).status().unwrap().success(), "trainc could not build {driver}");
            exe
        };
        let compile = build("compile_llvm.train");
        let compile_paths = build("compile_paths_llvm.train");
        let library = build("compile_lib_llvm.train");
        let source = std::fs::read(root.join("rt/rt.carriage")).unwrap();
        let (status, ir) = drive(&library, &source, Some(&root));
        assert_eq!(status, Some(0), "the runtime does not compile: {ir}");
        std::fs::write(dir.join("rt.ll"), &ir).unwrap();
        let runtime = vec![
            ir_object(&dir.join("rt.ll"), "runtime_rt"),
            ir_object(&root.join("rt/arith.ll"), "runtime_arith"),
            ir_object(&root.join("rt/mem.ll"), "runtime_mem"),
            ir_object(&root.join("rt/exit.ll"), "runtime_exit"),
            shims[1].clone(),
        ];
        Some(Backend { dir, root, clang, compile, compile_paths, runtime })
    }

    /// Compile a program read from stdin: (status, IR or diagnostics).
    pub fn compile(&self, source: &[u8]) -> (Option<i32>, String) {
        drive(&self.compile, source, Some(&self.root))
    }

    /// Compile through the path driver; `request` is the entry path,
    /// optionally followed by a newline and a Railway directory.
    pub fn compile_path(&self, request: &str, railway: Option<&Path>) -> (Option<i32>, String) {
        drive(&self.compile_paths, request.as_bytes(), railway)
    }

    /// Build `ir` with clang and the runtime into `exe`.
    pub fn build(&self, ir: &str, exe: &Path) -> Result<(), String> {
        let stem = exe.file_stem().unwrap().to_string_lossy().to_string();
        let ll = self.dir.join(format!("{stem}.ll"));
        std::fs::write(&ll, ir).unwrap();
        let built = Command::new(&self.clang)
            .args(["-O1", "-Wno-override-module"])
            .arg(&ll)
            .args(&self.runtime)
            .arg("-o")
            .arg(exe)
            .output()
            .unwrap();
        if built.status.success() {
            Ok(())
        } else {
            Err(format!("clang rejected the IR: {}", String::from_utf8_lossy(&built.stderr)))
        }
    }
}
