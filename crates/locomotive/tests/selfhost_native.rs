//! The native back end of `trainself` (`selfhost/src/native.carriage`, D-091):
//! `trainself --backend native` writes a Linux x86-64 executable itself, with
//! no clang, no assembler and no linker.
//!
//! The reference is the same compiler's clang path. `trainself` is built
//! once from the LLVM IR seeds with clang (as `selfhost_trainself` does);
//! clang is used for that and for the reference executables only. Every
//! native build runs with `TRAIN_CLANG` naming a program that does not exist
//! and an empty `PATH`, so it cannot have run clang, an assembler or a linker.
//!
//! - `native_backend_matches_clang_on_every_run_case`: every `tests/run-pass`
//!   and `tests/run-fail` case is built both ways and run; standard output,
//!   standard error and the exit status must be identical. No case is
//!   skipped. `RACY` lists the cases whose standard error is decided by a
//!   race between tasks in either build; for those the exit status, standard
//!   output and the panic prefix of the case's `// panic:` header are checked.
//! - `native_backend_refuses_what_it_cannot_do`: `-g`, a `--link` argument
//!   that needs a linker and an unknown back end are refused with a message
//!   and nothing is written.
//! - `native_backend_reaches_a_fixed_point`: `trainself` built by its own native back
//!   end builds itself again, natively, to the same bytes.
//!
//! The back end has one target. On any other platform, and without clang or
//! the seeds, the tests print a notice and pass without checking anything.
use std::path::{Path, PathBuf};
use std::process::{Command, Output};
use std::sync::Mutex;

/// Cases whose standard error depends on which of two tasks panics first.
const RACY: &[&str] = &["run-fail/concurrent_panic"];

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

fn clang() -> Option<PathBuf> {
    if let Some(named) = std::env::var_os("TRAIN_CLANG") {
        return Some(PathBuf::from(named));
    }
    Command::new("clang").arg("--version").output().is_ok_and(|o| o.status.success()).then(|| PathBuf::from("clang"))
}

struct Tools {
    home: PathBuf,
    trainself: PathBuf,
    clang: PathBuf,
}

fn copy_tree(from: &Path, to: &Path) {
    std::fs::create_dir_all(to).unwrap();
    for entry in std::fs::read_dir(from).unwrap() {
        let path = entry.unwrap().path();
        let target = to.join(path.file_name().unwrap());
        if path.is_dir() {
            copy_tree(&path, &target);
        } else {
            std::fs::copy(&path, &target).unwrap();
        }
    }
}

const RUNTIME: [&str; 8] =
    ["arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", "fs_unix.ll", "platform_unix.ll"];

/// `trainself` linked from the seeds with clang, installed with its runtime,
/// Railway and core library beside it. `None` (with a notice) where the
/// native back end has no target or the tools are missing.
fn tools(tag: &str) -> Option<Tools> {
    if !cfg!(all(target_os = "linux", target_arch = "x86_64")) {
        println!("skipped: the native back end targets Linux x86-64 only");
        return None;
    }
    let Some(clang) = clang() else {
        println!("skipped: clang not found (it builds trainself from the seeds and the reference executables)");
        return None;
    };
    let rt = repo().join("selfhost/rt");
    let seed = repo().join("selfhost/seed");
    if !seed.join("trainself.ll").is_file() {
        println!("skipped: no seeds in selfhost/seed");
        return None;
    }
    let home = locomotive::private_temp_dir(&format!("train-native-{tag}")).unwrap();
    std::fs::create_dir_all(home.join("rt")).unwrap();
    for name in RUNTIME {
        std::fs::copy(rt.join(name), home.join("rt").join(name)).unwrap();
    }
    std::fs::copy(seed.join("rt.ll"), home.join("rt/rt.ll")).unwrap();
    copy_tree(&repo().join("railway"), &home.join("railway"));
    copy_tree(&repo().join("core"), &home.join("core"));
    let trainself = home.join("trainself");
    let mut link = Command::new(&clang);
    link.args(["-O1", "-Wno-override-module"]).arg(seed.join("trainself.ll")).arg(home.join("rt/rt.ll"));
    for name in RUNTIME {
        link.arg(home.join("rt").join(name));
    }
    let linked = link.arg("-o").arg(&trainself).output().unwrap();
    assert!(linked.status.success(), "clang rejected the seed: {}", String::from_utf8_lossy(&linked.stderr));
    Some(Tools { home, trainself, clang })
}

/// Run `compiler` (a `trainself`) with a large stack, as the bootstrap does:
/// the compiler recurses deeply on large programs.
fn compiler(compiler: &Path) -> Command {
    let mut command = Command::new("sh");
    command.arg("-c").arg("ulimit -s unlimited 2>/dev/null; exec \"$0\" \"$@\"").arg(compiler);
    command.env_remove("TRAIN_RAILWAY").env_remove("TRAIN_CORE").env_remove("TRAIN_RT");
    command
}

/// The clang path.
fn with_clang(tools: &Tools, args: &[&std::ffi::OsStr]) -> Output {
    compiler(&tools.trainself).args(args).env("TRAIN_CLANG", &tools.clang).output().unwrap()
}

/// The native path of `compiler`: no clang to find, and nothing on `PATH`
/// (`sh` is started by its full path).
fn natively(tools: &Tools, compiler: &Path, args: &[&std::ffi::OsStr]) -> Output {
    Command::new("/bin/sh")
        .arg("-c")
        .arg("ulimit -s unlimited 2>/dev/null; exec \"$0\" \"$@\"")
        .arg(compiler)
        .args(["--backend", "native"])
        .args(args)
        .env_remove("TRAIN_RAILWAY")
        .env_remove("TRAIN_CORE")
        .env_remove("TRAIN_RT")
        .env("TRAIN_CLANG", tools.home.join("no-such-clang"))
        .env("PATH", "")
        .output()
        .unwrap()
}

fn os(text: &str) -> &std::ffi::OsStr {
    std::ffi::OsStr::new(text)
}

fn text(bytes: &[u8]) -> String {
    String::from_utf8_lossy(bytes).into_owned()
}

/// Case ids like `run-pass/hello` with their entry files.
fn cases() -> Vec<(String, PathBuf)> {
    let mut found = Vec::new();
    for kind in ["run-pass", "run-fail"] {
        let mut entries: Vec<_> = std::fs::read_dir(repo().join("tests").join(kind)).unwrap().flatten().collect();
        entries.sort_by_key(|e| e.path());
        for entry in entries {
            let path = entry.path();
            let (name, file) = if path.is_dir() {
                (path.file_name().unwrap().to_string_lossy().to_string(), path.join("main.train"))
            } else if path.extension().is_some_and(|x| x == "train") {
                (path.file_stem().unwrap().to_string_lossy().to_string(), path.clone())
            } else {
                continue;
            };
            if file.is_file() {
                found.push((format!("{kind}/{name}"), file));
            }
        }
    }
    found
}

/// Build one case both ways, run both and compare. `Err` says what differs.
fn compare(tools: &Tools, id: &str, file: &Path) -> Result<(), String> {
    let stem = id.replace('/', "_");
    let reference = tools.home.join(format!("{stem}.clang"));
    let native = tools.home.join(format!("{stem}.native"));
    let built = with_clang(tools, &[file.as_os_str(), os("-o"), reference.as_os_str()]);
    if !built.status.success() {
        return Err(format!("the clang path could not build it: {}{}", text(&built.stdout), text(&built.stderr)));
    }
    let built = natively(tools, &tools.trainself, &[file.as_os_str(), os("-o"), native.as_os_str()]);
    if !built.status.success() {
        return Err(format!("the native back end could not build it: {}{}", text(&built.stdout), text(&built.stderr)));
    }
    let want = Command::new(&reference).output().unwrap();
    let got = Command::new(&native).output().unwrap();
    let _ = std::fs::remove_file(&reference);
    let _ = std::fs::remove_file(&native);
    if want.status.code() != got.status.code() {
        return Err(format!("exit status: clang {:?}, native {:?}", want.status.code(), got.status.code()));
    }
    if want.stdout != got.stdout {
        return Err(format!("standard output: clang {:?}, native {:?}", text(&want.stdout), text(&got.stdout)));
    }
    if RACY.contains(&id) {
        let header = std::fs::read_to_string(file).unwrap();
        let panic = header.lines().next().and_then(|l| l.strip_prefix("// panic:")).unwrap_or_default().trim();
        let expected = format!("train: panic: {panic}");
        for (which, run) in [("clang", &want), ("native", &got)] {
            if !text(&run.stderr).starts_with(&expected) {
                return Err(format!(
                    "standard error ({which}): {:?} does not start with {expected:?}",
                    text(&run.stderr)
                ));
            }
        }
    } else if want.stderr != got.stderr {
        return Err(format!("standard error: clang {:?}, native {:?}", text(&want.stderr), text(&got.stderr)));
    }
    Ok(())
}

#[test]
fn native_backend_matches_clang_on_every_run_case() {
    let Some(tools) = tools("cases") else { return };
    let all = cases();
    for racy in RACY {
        assert!(all.iter().any(|(id, _)| id == racy), "RACY names unknown case `{racy}`");
    }
    let next = Mutex::new(0usize);
    let failures = Mutex::new(Vec::new());
    let workers = std::thread::available_parallelism().map_or(2, |n| n.get()).min(8);
    std::thread::scope(|scope| {
        for _ in 0..workers {
            scope.spawn(|| loop {
                let index = {
                    let mut at = next.lock().unwrap();
                    *at += 1;
                    *at - 1
                };
                let Some((id, file)) = all.get(index) else { break };
                if let Err(why) = compare(&tools, id, file) {
                    failures.lock().unwrap().push(format!("{id}: {why}"));
                }
            });
        }
    });
    let mut failures = failures.into_inner().unwrap();
    failures.sort();
    println!("native back end: {} of {} cases behave as with clang", all.len() - failures.len(), all.len());
    let _ = std::fs::remove_dir_all(&tools.home);
    assert!(failures.is_empty(), "{} case(s) differ:\n{}", failures.len(), failures.join("\n"));
}

/// The first `realpath` of glibc refuses a null buffer, and its first condition
/// variables are a compatibility layer. A program that names no symbol version
/// gets those, so the back end must name the current ones (D-111).
#[test]
fn native_programs_use_the_current_c_library_functions() {
    let Some(tools) = tools("versions") else { return };
    let source = tools.home.join("versions.train");
    std::fs::write(
        &source,
        "unsafe extern \"C\" fn realpath(path: str, out: i64) -> i64;
unsafe extern \"C\" fn free(p: i64);
depart {
    let p = unsafe(\"a null buffer asks for a new one\") { realpath(\"/usr/..\", 0) };
    say(p != 0);
    unsafe(\"from realpath\") { free(p); };
}
",
    )
    .unwrap();
    compare(&tools, "versions", &source).unwrap();
    let tasks = repo().join("tests/run-pass/tasks.train");
    let exe = tools.home.join("tasks.native");
    let built = natively(&tools, &tools.trainself, &[tasks.as_os_str(), os("-o"), exe.as_os_str()]);
    assert!(built.status.success(), "{}{}", text(&built.stdout), text(&built.stderr));
    let run = Command::new(&exe).env("LD_DEBUG", "bindings").output().unwrap();
    let log = text(&run.stderr);
    let ours = format!("binding file {} ", exe.display());
    // musl has no such log and no old versions.
    for line in log.lines().filter(|l| l.contains(&ours) && l.contains("`pthread_cond_")) {
        assert!(line.ends_with("[GLIBC_2.3.2]"), "{line}");
    }
    let _ = std::fs::remove_dir_all(&tools.home);
}

#[test]
fn native_backend_refuses_what_it_cannot_do() {
    let Some(tools) = tools("refuse") else { return };
    let source = tools.home.join("hello.train");
    std::fs::write(&source, "depart {\n    say(\"hello\");\n}\n").unwrap();
    let exe = tools.home.join("hello");

    // A plain build works, and leaves nothing but the executable.
    let built = natively(&tools, &tools.trainself, &[source.as_os_str(), os("-o"), exe.as_os_str()]);
    assert!(built.status.success(), "{}{}", text(&built.stdout), text(&built.stderr));
    let run = Command::new(&exe).output().unwrap();
    assert_eq!((run.status.code(), text(&run.stdout).as_str()), (Some(0), "hello\n"));
    assert!(!tools.home.join("hello.ll").exists(), "the temporary IR file was left behind");
    let head = std::fs::read(&exe).unwrap();
    assert_eq!(&head[..4], b"\x7fELF");
    std::fs::remove_file(&exe).unwrap();

    // `--keep-ir` keeps the merged module.
    let built = natively(&tools, &tools.trainself, &[source.as_os_str(), os("--keep-ir"), os("-o"), exe.as_os_str()]);
    assert!(built.status.success(), "{}{}", text(&built.stdout), text(&built.stderr));
    let kept = std::fs::read_to_string(tools.home.join("hello.ll")).unwrap();
    assert!(kept.contains("define i32 @main()") && kept.contains("@rt_wadd"), "the kept IR is not the merged module");
    std::fs::remove_file(&exe).unwrap();
    std::fs::remove_file(tools.home.join("hello.ll")).unwrap();

    let refused = |args: &[&std::ffi::OsStr], expected: &str| {
        let out = natively(&tools, &tools.trainself, args);
        let said = format!("{}{}", text(&out.stdout), text(&out.stderr));
        assert_eq!(out.status.code(), Some(1), "{args:?}: {said}");
        assert!(said.contains(expected), "{args:?} said {said:?}, expected {expected:?}");
        assert!(!exe.exists(), "{args:?} wrote an executable");
        assert!(!tools.home.join("hello.ll").exists(), "{args:?} left an IR file");
    };
    refused(
        &[source.as_os_str(), os("-g"), os("-o"), exe.as_os_str()],
        "`-g` is not supported with `--backend native`",
    );
    let object = tools.home.join("extra.o");
    std::fs::write(&object, b"").unwrap();
    refused(
        &[source.as_os_str(), os("--link"), object.as_os_str(), os("-o"), exe.as_os_str()],
        "needs a linker; `--backend native` links only `.ll` files",
    );
    refused(
        &[source.as_os_str(), os("--backend"), os("cranelift"), os("-o"), exe.as_os_str()],
        "`--backend` takes `clang` or `native`",
    );
    // A module the back end does not translate is refused, not miscompiled:
    // here an IR file linked in that uses an instruction it does not know.
    let odd = tools.home.join("odd.ll");
    std::fs::write(&odd, "define i64 @odd() {\n  %x = freeze i64 1\n  ret i64 %x\n}\n").unwrap();
    refused(
        &[source.as_os_str(), os("--link"), odd.as_os_str(), os("-o"), exe.as_os_str()],
        "the native back end cannot translate this program",
    );
    let _ = std::fs::remove_dir_all(&tools.home);
}

#[test]
fn native_backend_reaches_a_fixed_point() {
    let Some(tools) = tools("fixed") else { return };
    let entry = repo().join("selfhost/src/trainself.train");
    let shims: Vec<PathBuf> =
        ["fs.ll", "fs_unix.ll", "io.ll", "cli.ll"].iter().map(|n| tools.home.join("rt").join(n)).collect();
    // Each generation is installed where the previous one is, so that it
    // finds the same runtime, Railway and core library beside itself.
    let build = |compiler: &Path, name: &str| -> PathBuf {
        let out = tools.home.join(name);
        let mut args: Vec<&std::ffi::OsStr> = vec![entry.as_os_str(), os("-o"), out.as_os_str()];
        for shim in &shims {
            args.push(os("--link"));
            args.push(shim.as_os_str());
        }
        let started = std::time::Instant::now();
        let built = natively(&tools, compiler, &args);
        assert!(built.status.success(), "{name}: {}{}", text(&built.stdout), text(&built.stderr));
        println!("{name}: built by {} in {:.1} s", compiler.display(), started.elapsed().as_secs_f64());
        out
    };
    // The clang-built compiler and the natively built one are the same
    // Train program, so the executables they write must be the same bytes.
    // A third generation would be written by a compiler that is, byte for
    // byte, the one that wrote the second, so it is not built.
    let first = build(&tools.trainself, "trainself-native-1");
    let second = build(&first, "trainself-native-2");
    let bytes = |path: &Path| std::fs::read(path).unwrap();
    assert!(bytes(&first) == bytes(&second), "no fixed point: the natively built compiler builds itself differently");
    println!("fixed point: {} bytes", bytes(&second).len());
    let _ = std::fs::remove_dir_all(&tools.home);
}
