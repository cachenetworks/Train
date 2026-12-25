//! Shared libraries for other languages (D-113): `trainc --emit lib`. A C
//! program loads the library and calls it (tests/c-library). The same checks
//! of the Train-written compiler are in `selfhost_libraries.rs`.
use std::path::{Path, PathBuf};
use std::process::{Command, Output};

fn fixture() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/c-library")
}

fn trainc(args: &[&str], dir: &Path) -> Output {
    Command::new(env!("CARGO_BIN_EXE_trainc")).args(args).current_dir(dir).output().unwrap()
}

fn stderr(o: &Output) -> String {
    String::from_utf8_lossy(&o.stderr).replace("\r\n", "\n")
}

/// The C program that loads a library, built with the platform's C compiler.
fn host(dir: &Path) -> PathBuf {
    let mut cc = cc::Build::new();
    cc.host(env!("TRAIN_HOST")).target(env!("TRAIN_HOST")).opt_level(1).debug(false).cargo_metadata(false);
    let tool = cc.get_compiler();
    let exe = dir.join(locomotive::exe_name("host"));
    let mut command = tool.to_command();
    command.current_dir(dir).arg(fixture().join("host.c"));
    if tool.is_like_msvc() {
        command.arg(format!("/Fe:{}", exe.display()));
    } else {
        command.arg("-o").arg(&exe);
        if !cfg!(windows) {
            command.args(["-lpthread", "-ldl"]);
        }
    }
    let built = command.output().unwrap();
    assert!(built.status.success(), "{}{}", String::from_utf8_lossy(&built.stdout), stderr(&built));
    exe
}

#[test]
fn a_c_program_loads_and_calls_a_library() {
    let dir = locomotive::private_temp_dir("c library").unwrap();
    let host = host(&dir);
    let source = fixture().join("mathy.train");
    let library = dir.join(locomotive::library_name("mathy", None));
    for options in [&["--backend", "tir"][..], &["--backend", "ast"], &["--release"]] {
        let mut args = vec![source.to_str().unwrap(), "--emit", "lib", "--header", "mathy.h"];
        args.extend(options);
        let built = trainc(&args, &dir);
        assert!(built.status.success(), "{options:?}: {}", stderr(&built));
        assert_eq!(
            std::fs::read_to_string(dir.join("mathy.h")).unwrap(),
            std::fs::read_to_string(fixture().join("mathy.h")).unwrap().replace("\r\n", "\n"),
        );
        let ran = Command::new(&host).arg(&library).output().unwrap();
        assert!(ran.status.success(), "{options:?}: {}", stderr(&ran));
        assert_eq!(String::from_utf8_lossy(&ran.stdout).replace("\r\n", "\n"), "hello 0\nhello 1\n");
        assert_eq!(stderr(&ran), "done\n");
        // A panic ends the process as in a Train program.
        let failed = Command::new(&host).arg(&library).arg("panic").output().unwrap();
        assert_eq!(failed.status.code(), Some(101), "{}", stderr(&failed));
        assert!(stderr(&failed).contains("index out of bounds"), "{}", stderr(&failed));
    }
    let _ = std::fs::remove_dir_all(dir);
}

#[test]
fn library_options_are_checked() {
    let dir = locomotive::private_temp_dir("c-library-options").unwrap();
    std::fs::write(dir.join("empty.train"), "pub fn f() {}\n").unwrap();
    std::fs::write(dir.join("some.train"), "pub extern \"C\" fn some() {}\n").unwrap();
    let none = trainc(&["empty.train", "--emit", "lib"], &dir);
    assert_eq!(none.status.code(), Some(2));
    assert!(stderr(&none).contains("the library exports nothing"), "{}", stderr(&none));
    // Without `--emit lib` a program still needs its `depart`.
    let program = trainc(&["some.train", "--check"], &dir);
    assert!(stderr(&program).contains("T0012"), "{}", stderr(&program));
    for args in [
        &["some.train", "--header", "some.h"][..],
        &["some.train", "--emit", "lib", "--emit", "obj"],
        &["some.train", "--emit", "lib", "--check", "--header", "some.h"],
    ] {
        assert_eq!(trainc(args, &dir).status.code(), Some(64), "{args:?}");
    }
    assert!(!dir.join("some.h").exists());
    let _ = std::fs::remove_dir_all(dir);
}

/// No export may take the place of a C function that the Train-written runtime
/// calls, or of a name that breaks the header, and both compilers must hold
/// the same lists of such names.
#[test]
fn names_the_runtime_or_a_header_needs_are_reserved() {
    let repo = Path::new(env!("CARGO_MANIFEST_DIR")).join("../..");
    let read = |path: &str| std::fs::read_to_string(repo.join(path)).unwrap();
    let mut names: Vec<String> =
        ["linux", "unix", "int8_t", "size_t", "INT8_MAX", "UINT64_MAX", "INTPTR_MIN"].map(String::from).to_vec();
    let mut add = |line: &str, start: &str| {
        let Some((_, rest)) = line.split_once(start) else { return };
        names.push(rest.split('(').next().unwrap().to_string());
    };
    read("selfhost/rt/rt.carriage").lines().for_each(|l| add(l, "extern \"C\" fn "));
    for entry in std::fs::read_dir(repo.join("selfhost/rt")).unwrap() {
        let path = entry.unwrap().path();
        if path.extension().is_some_and(|e| e == "ll") {
            let text = std::fs::read_to_string(path).unwrap();
            text.lines().filter(|l| l.starts_with("declare ") && !l.contains("@llvm.")).for_each(|l| add(l, "@"));
        }
    }
    assert!(names.iter().any(|n| n == "putchar") && names.iter().any(|n| n == "CloseHandle"));
    names.sort();
    names.dedup();
    let dir = locomotive::private_temp_dir("c-library-names").unwrap();
    let source: String = names.iter().map(|n| format!("pub extern \"C\" fn {n}() {{}}\n")).collect();
    std::fs::write(dir.join("names.train"), source).unwrap();
    let checked = trainc(&["names.train", "--emit", "lib", "--check"], &dir);
    let text = stderr(&checked);
    for (i, name) in names.iter().enumerate() {
        assert!(text.contains(&format!("names.train:{}:1\n", i + 1)), "`{name}` can be exported");
    }
    assert_eq!(text.matches("[T0085]").count(), names.len(), "{text}");

    let (rust, train) = (read("crates/train-types/src/lib.rs"), read("selfhost/src/check.carriage"));
    for list in ["RUNTIME_SYMBOLS: &str = \"", "C_WORDS: &str = \""] {
        let words = rust.split_once(list).unwrap().1.split('"').next().unwrap();
        assert!(train.contains(&format!("\"{words}\"")), "check.carriage has another list than {list}");
    }
    let _ = std::fs::remove_dir_all(dir);
}
