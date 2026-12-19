use std::io::Write;
use std::path::Path;
use std::process::{Command, Stdio};

#[test]
fn parse_piped_source() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../selfhost");
    let dir = std::env::temp_dir().join(format!("train-parser-{}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    let objects = cc::Build::new()
        .host(env!("TRAIN_HOST"))
        .target(env!("TRAIN_HOST"))
        .opt_level(1)
        .debug(false)
        .static_crt(true)
        .cargo_metadata(false)
        .out_dir(&dir)
        .file(root.join("runtime/input.c"))
        .compile_intermediates();
    let exe = dir.join(locomotive::exe_name("parser"));
    assert!(Command::new(env!("CARGO_BIN_EXE_trainc"))
        .arg(root.join("src/main.train"))
        .arg("--link")
        .arg(&objects[0])
        .arg("-o")
        .arg(&exe)
        .status()
        .unwrap()
        .success());
    let run = |bytes: &[u8]| {
        let mut child = Command::new(&exe).stdin(Stdio::piped()).stdout(Stdio::piped()).spawn().unwrap();
        child.stdin.take().unwrap().write_all(bytes).unwrap();
        let result = child.wait_with_output().unwrap();
        (result.status.code(), String::from_utf8(result.stdout).unwrap())
    };
    let (status, tree) = run("depart { let a = &x; let b = &mut y; let c = move z; say(\"é\"); }".as_bytes());
    assert_eq!(status, Some(0), "{tree}");
    for part in ["= &x", "= &mut y", "= move z", "é"] {
        assert!(tree.contains(part), "{tree}");
    }
    let (status, error) = run(b"\r\n\xff");
    assert_eq!(status, Some(1));
    assert!(error.contains("T0001 at 2..3"), "{error}");
    assert_eq!(run(b"depart { let a = &mut ; }").0, Some(1));
    std::fs::remove_dir_all(dir).unwrap();
}
