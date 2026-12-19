use std::{fs, path::Path, process::Command};

#[test]
fn manifest_native_libraries_are_used_for_projects_and_tickets() {
    let fixture = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/native");
    let project = std::env::temp_dir().join(format!("train native project {}", std::process::id()));
    let native = project.join("native code");
    fs::create_dir_all(&native).unwrap();
    fs::create_dir_all(project.join("src")).unwrap();
    fs::create_dir_all(project.join("tests")).unwrap();
    let rustc = Command::new("rustc").arg("-vV").output().unwrap();
    assert!(rustc.status.success());
    let version = String::from_utf8(rustc.stdout).unwrap();
    let host = version.lines().find_map(|s| s.strip_prefix("host: ")).unwrap();
    cc::Build::new()
        .host(host)
        .target(host)
        .opt_level(1)
        .debug(false)
        .static_crt(true)
        .cargo_metadata(false)
        .out_dir(&native)
        .file(fixture.join("scalar.c"))
        .compile("fixture");
    let library = if cfg!(windows) { "fixture.lib" } else { "libfixture.a" };
    // A system library by name: `-lm` or `kernel32.lib`.
    let system = if cfg!(windows) { "kernel32" } else { "m" };
    fs::write(
        project.join("manifest.freight"),
        format!(
        "freight {{ name: \"native-fixture\", version: \"0.1.0\", native {{ fixture: \"native code/{library}\", system: \"lib:{system}\" }} }}"
    ),
    )
    .unwrap();
    fs::copy(fixture.join("scalar.train"), project.join("src/main.train")).unwrap();
    fs::copy(fixture.join("scalar.train"), project.join("tests/scalar.ticket")).unwrap();
    for release in [false, true] {
        for action in ["depart", "test"] {
            let mut cmd = Command::new(env!("CARGO_BIN_EXE_train"));
            cmd.current_dir(project.join("src")).arg(action);
            if release {
                cmd.arg("--release");
            }
            let out = cmd.output().unwrap();
            assert!(out.status.success(), "{action}: {}", String::from_utf8_lossy(&out.stderr));
            if action == "depart" {
                assert_eq!(String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"), "42\n");
            }
        }
    }
    fs::remove_dir_all(project).unwrap();
}
