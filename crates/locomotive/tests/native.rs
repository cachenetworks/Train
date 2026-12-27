use std::{fs, path::Path, process::Command};

#[test]
fn native_object_and_archive_linking() {
    let fixture = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/native");
    let dir = std::env::temp_dir().join(format!("train native fixture {}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let mut cc = cc::Build::new();
    cc.host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .static_crt(true)
        .cargo_metadata(false)
        .out_dir(&dir)
        .file(fixture.join("scalar.c"));
    let objects = cc.compile_intermediates();
    cc.compile("fixture");
    let archive = dir.join(if cfg!(windows) { "fixture.lib" } else { "libfixture.a" });
    assert!(archive.is_file());
    let compiler = env!("CARGO_BIN_EXE_trainc");
    let source = fixture.join("scalar.train");
    let exe = dir.join(locomotive::exe_name("fixture-program"));
    for input in [&objects[0], &archive] {
        for release in [false, true] {
            let mut command = Command::new(compiler);
            command.arg(&source).arg("-o").arg(&exe).arg("--link").arg(input);
            if release {
                command.arg("--release");
            }
            let out = command.output().unwrap();
            assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stderr));
            let out = Command::new(&exe).output().unwrap();
            assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stderr));
            assert_eq!(String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"), "42\n");
        }
    }
    let missing = dir.join(if cfg!(windows) { "missing.lib" } else { "missing.a" });
    for (input, diagnostic) in [(&missing, "is not a file"), (&source, "unsupported native input")] {
        let out = Command::new(compiler).arg(&source).arg("-o").arg(&exe).arg("--link").arg(input).output().unwrap();
        assert!(!out.status.success());
        assert!(String::from_utf8_lossy(&out.stderr).contains(diagnostic));
    }
    let out = Command::new(compiler).arg(&source).arg("--check").arg("--link").arg(&archive).output().unwrap();
    assert_eq!(out.status.code(), Some(64));
    fs::remove_dir_all(dir).unwrap();
}

/// Structs by value, against the platform's C compiler (D-121).
#[test]
fn structs_cross_by_value() {
    let fixture = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/c-by-value");
    let dir = std::env::temp_dir().join(format!("train by value {}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let expected = fs::read_to_string(fixture.join("main.out")).unwrap().replace("\r\n", "\n");
    for level in [0, 2] {
        let mut cc = cc::Build::new();
        cc.host(env!("TRAIN_HOST")).target(env!("TRAIN_HOST")).opt_level(level).debug(false).static_crt(true);
        cc.cargo_metadata(false).out_dir(&dir).file(fixture.join("shapes.c"));
        let objects = cc.compile_intermediates();
        for release in [false, true] {
            let exe = dir.join(locomotive::exe_name("shapes"));
            let mut command = Command::new(env!("CARGO_BIN_EXE_trainc"));
            command.arg(fixture.join("main.train")).arg("-o").arg(&exe).arg("--link").arg(&objects[0]);
            if release {
                command.arg("--release");
            }
            let out = command.output().unwrap();
            assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stderr));
            let out = Command::new(&exe).output().unwrap();
            assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stderr));
            assert_eq!(String::from_utf8_lossy(&out.stdout), expected, "C at -O{level}, release: {release}");
        }
    }
    fs::remove_dir_all(dir).unwrap();
}
