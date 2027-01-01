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
    for source in ["mem.ll", platform, "check_panic.ll"] {
        let object = work.join(source).with_extension("o");
        let input = if source == "mem.ll" {
            // rt_* is reserved for the self-host runtime ABI, not Train C
            // exports. Retarget only the fallback symbol for the reference
            // compiler; the optimized helper's instructions are unchanged.
            let input = work.join(source);
            let mem = std::fs::read_to_string(rt.join(source)).unwrap();
            assert_eq!(mem.matches("@rt_str_push_bytes").count(), 2);
            std::fs::write(&input, mem.replace("@rt_str_push_bytes", "@reference_str_push_bytes")).unwrap();
            input
        } else {
            rt.join(source)
        };
        let built = Command::new(&clang)
            .arg("-c")
            .arg("-O1")
            .arg("-Wno-override-module")
            .arg(input)
            .arg("-o")
            .arg(&object)
            .output()
            .unwrap();
        assert!(built.status.success(), "clang rejected {source}: {}", String::from_utf8_lossy(&built.stderr));
        objects.push(object);
    }
    // trainself gives the runtime a flat C ABI (rt_str_push_bytes). The
    // Rust reference instead compiles normal carriage functions as local
    // module-qualified symbols. Export a bridge from the same Train source
    // for the hand-written LLVM fast path; do not stub its checked fallback.
    std::fs::copy(rt.join("rt.carriage"), work.join("rt.carriage")).unwrap();
    let reference_source = |name: &str, source: &str| {
        let path = work.join(name);
        let bridge = r#"
pub extern "C" fn reference_str_push_bytes(h: i64, from: i64, n: i64) -> i64 {
    rt.str_push_bytes(h, from, n)
}
"#;
        std::fs::write(&path, format!("{source}\n{bridge}")).unwrap();
        path
    };
    let exe = work.join(locomotive::exe_name("rt_check"));
    let mut build = Command::new(env!("CARGO_BIN_EXE_trainc"));
    build.arg(reference_source("check.train", &std::fs::read_to_string(rt.join("check.train")).unwrap()));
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

    // The scalar vector and string fast paths must link and behave identically
    // when rt.carriage is compiled by the Rust reference rather than trainself.
    for (source, message) in [
        ("check_vec_range.train", "vec handle out of range"),
        ("check_vec_freed.train", "use of a freed Vec"),
        ("check_vec_push_range.train", "vec handle out of range"),
        ("check_vec_push_freed.train", "use of a freed Vec"),
        ("check_str_range.train", "string handle out of range"),
        ("check_str_freed.train", "use of a freed String"),
    ] {
        let mut build = Command::new(env!("CARGO_BIN_EXE_trainc"));
        build.arg(reference_source(source, &std::fs::read_to_string(rt.join(source)).unwrap()));
        for object in &objects {
            build.arg("--link").arg(object);
        }
        let built = build.arg("-o").arg(&exe).output().unwrap();
        assert!(built.status.success(), "trainc rejected {source}: {}", String::from_utf8_lossy(&built.stderr));
        let ran = Command::new(&exe).output().unwrap();
        assert!(ran.stdout.is_empty());
        assert_eq!(text(&ran.stderr), format!("train: panic: {message}\n"));
        assert_eq!(ran.status.code(), Some(101));
    }
    // Exercise the real LLVM helper from a Rust-compiled reference runtime:
    // a small immutable byte run, the capacity-growth path, and the >256 byte
    // fallback. A successful link alone would not validate the forwarding ABI.
    let probe = r#"
board rt;
unsafe extern "C" fn rt_str_push_const_run(h: i64, source: i64, n: i64) -> i64;
fn check_run(n: i64) {
    let src = rt.str_new();
    let dst = rt.str_new();
    let mut i = 0;
    while i < n {
        rt.str_push_byte(src, i % 127);
        i += 1;
    }
    assert(unsafe("src is a distinct live byte buffer") {
        rt_str_push_const_run(dst, rt.raw_string_addr(src), n)
    } == 0);
    assert(rt.str_equal(src, dst) == 1);
    assert(unsafe("src is a distinct live byte buffer") {
        rt_str_push_const_run(dst, rt.raw_string_addr(src), n)
    } == 0);
    let doubled = rt.str_copy(src);
    rt.str_push_handle(doubled, src);
    assert(rt.str_equal(doubled, dst) == 1);
    rt.str_free(src);
    rt.str_free(dst);
    rt.str_free(doubled);
}
depart {
    rt.set_hooks(0, 0);
    rt.runtime_init();
    check_run(1);
    check_run(31);
    check_run(257);
}
"#;
    let source = reference_source("check_const_run.train", probe);
    let mut build = Command::new(env!("CARGO_BIN_EXE_trainc"));
    build.arg(source);
    for object in &objects {
        build.arg("--link").arg(object);
    }
    let built = build.arg("-o").arg(&exe).output().unwrap();
    assert!(built.status.success(), "trainc rejected const-run probe: {}", String::from_utf8_lossy(&built.stderr));
    let ran = Command::new(&exe).output().unwrap();
    assert_eq!(ran.status.code(), Some(0), "{}", String::from_utf8_lossy(&ran.stderr));
    let _ = std::fs::remove_dir_all(&work);
}

/// Compile each IR file in `selfhost/rt` named in `sources` to an object.
fn objects(clang: &Path, work: &Path, sources: &[&str]) -> Vec<PathBuf> {
    let rt = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../selfhost/rt");
    let mut objects = Vec::new();
    for source in sources {
        let object = work.join(source).with_extension("o");
        let built = Command::new(clang)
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
    objects
}

/// `arith.ll` (checked arithmetic as LLVM overflow intrinsics) agrees with
/// Train's own operators where the result fits, and panics with trainc's
/// messages where it does not.
#[test]
fn llvm_checked_arithmetic_matches_train() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let rt = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../selfhost/rt");
    let work = std::env::temp_dir().join(format!("train-arith-{}", std::process::id()));
    std::fs::create_dir_all(&work).unwrap();
    let objects = objects(&clang, &work, &["arith.ll", "check_panic.ll"]);
    let build = |source: &Path, exe: &Path| {
        let mut command = Command::new(env!("CARGO_BIN_EXE_trainc"));
        command.arg(source);
        for object in &objects {
            command.arg("--link").arg(object);
        }
        let built = command.arg("-o").arg(exe).output().unwrap();
        assert!(built.status.success(), "{}: {}", source.display(), String::from_utf8_lossy(&built.stderr));
    };
    let exe = work.join(locomotive::exe_name("arith_check"));
    build(&rt.join("arith_check.train"), &exe);
    let ran = Command::new(&exe).output().unwrap();
    let text = String::from_utf8_lossy(&ran.stdout).replace("\r\n", "\n");
    assert_eq!(ran.status.code(), Some(0), "{text}");
    assert_eq!(text.lines().count(), 36);
    assert!(text.lines().all(|line| line == "true"), "{text}");

    // (function, a, b, third argument, message)
    let min = "-9223372036854775807 - 1";
    let cases: &[(&str, &str, &str, &str, &str)] = &[
        ("rt_wadd", "9223372036854775807", "1", "7", "attempt to add with overflow"),
        ("rt_wadd", "127", "1", "4", "attempt to add with overflow"),
        ("rt_wadd", "255", "1", "8", "attempt to add with overflow"),
        ("rt_wadd", "-1", "1", "11", "attempt to add with overflow"),
        ("rt_wsub", min, "1", "7", "attempt to subtract with overflow"),
        ("rt_wsub", "0", "1", "8", "attempt to subtract with overflow"),
        ("rt_wsub", "0", "1", "11", "attempt to subtract with overflow"),
        ("rt_wsub", "-32768", "1", "5", "attempt to subtract with overflow"),
        ("rt_wmul", "3037000500", "3037000500", "7", "attempt to multiply with overflow"),
        ("rt_wmul", "65536", "65536", "10", "attempt to multiply with overflow"),
        ("rt_wmul", "-1", "2", "11", "attempt to multiply with overflow"),
        ("rt_wmul", "-65536", "32769", "6", "attempt to multiply with overflow"),
        ("rt_wquotient", "1", "0", "7", "attempt to divide by zero"),
        ("rt_wquotient", "1", "0", "11", "attempt to divide by zero"),
        ("rt_wquotient", min, "-1", "7", "attempt to divide with overflow"),
        ("rt_wquotient", "-128", "-1", "4", "attempt to divide with overflow"),
        ("rt_wremainder", "1", "0", "9", "attempt to calculate the remainder with a divisor of zero"),
        ("rt_wremainder", "-2147483648", "-1", "6", "attempt to calculate the remainder with overflow"),
        ("rt_wconvert", "256", "7", "8", "value out of range for `u8` in `as` conversion"),
        ("rt_wconvert", "128", "7", "4", "value out of range for `i8` in `as` conversion"),
        ("rt_wconvert", "-32769", "7", "5", "value out of range for `i16` in `as` conversion"),
        ("rt_wconvert", "2147483648", "7", "6", "value out of range for `i32` in `as` conversion"),
        ("rt_wconvert", "-1", "7", "9", "value out of range for `u16` in `as` conversion"),
        ("rt_wconvert", min, "11", "7", "value out of range for `i64` in `as` conversion"),
        ("rt_wconvert", "-1", "7", "11", "value out of range for `u64` in `as` conversion"),
        ("rt_wconvert", "-1", "11", "10", "value out of range for `u32` in `as` conversion"),
        // Float to integer (bits, 12 f32 or 13 f64, target width): NaN, a bound
        // that is just outside the range, and -1.0 into an unsigned type.
        ("rt_ftoi", "9221120237041090560", "13", "6", "value out of range for `i32` in `as` conversion"),
        ("rt_ftoi", "4746794007248502784", "13", "6", "value out of range for `i32` in `as` conversion"),
        ("rt_ftoi", "-4616189618054758400", "13", "8", "value out of range for `u8` in `as` conversion"),
        ("rt_ftoi", "4890909195324358656", "13", "7", "value out of range for `i64` in `as` conversion"),
        ("rt_ftoi", "4895412794951729152", "13", "11", "value out of range for `u64` in `as` conversion"),
        ("rt_ftoi", "2143289344", "12", "9", "value out of range for `u16` in `as` conversion"),
        ("rt_wconvert", "55296", "10", "2", "invalid Unicode scalar in `as` conversion"),
        ("rt_wconvert", "1114112", "10", "2", "invalid Unicode scalar in `as` conversion"),
    ];
    let source = work.join("case.train");
    let exe = work.join(locomotive::exe_name("arith_case"));
    for (function, a, b, c, message) in cases {
        let program = format!(
            "unsafe extern \"C\" fn {function}(a: i64, b: i64, c: i64) -> i64;\ndepart {{\n    say(unsafe(\"checked operation\") {{ {function}({a}, {b}, {c}) }});\n}}\n"
        );
        std::fs::write(&source, program).unwrap();
        build(&source, &exe);
        let ran = Command::new(&exe).output().unwrap();
        let text = String::from_utf8_lossy(&ran.stdout).replace("\r\n", "\n");
        assert_eq!(ran.status.code(), Some(101), "{function}({a}, {b}, {c}): {text}");
        assert_eq!(text.trim_end(), *message, "{function}({a}, {b}, {c})");
    }
    // Negation takes two arguments: the narrowest value of a signed width has
    // no positive counterpart.
    for (a, w) in [("-128", "4"), ("-32768", "5"), ("-2147483648", "6"), (min, "7")] {
        let program = format!(
            "unsafe extern \"C\" fn rt_wneg(a: i64, w: i64) -> i64;\ndepart {{\n    say(unsafe(\"checked operation\") {{ rt_wneg({a}, {w}) }});\n}}\n"
        );
        std::fs::write(&source, program).unwrap();
        build(&source, &exe);
        let ran = Command::new(&exe).output().unwrap();
        let text = String::from_utf8_lossy(&ran.stdout).replace("\r\n", "\n");
        assert_eq!(ran.status.code(), Some(101), "rt_wneg({a}, {w}): {text}");
        assert_eq!(text.trim_end(), "attempt to negate with overflow", "rt_wneg({a}, {w})");
    }
    let _ = std::fs::remove_dir_all(&work);
}
