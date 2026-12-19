use std::{fs, process::Command};

#[test]
fn debug_builds_with_debug_info_and_launches_the_debugger() {
    let root = std::env::temp_dir().join(format!("train_conductor_{}", std::process::id()));
    let _ = fs::remove_dir_all(&root);
    fs::create_dir_all(root.join("src")).unwrap();
    fs::write(root.join("manifest.freight"), "freight { name: \"dbg\", version: \"0.1.0\" }").unwrap();
    fs::write(root.join("src/main.train"), "depart {\n    let x: i64 = 41;\n    say(x + 1);\n}\n").unwrap();
    let train = env!("CARGO_BIN_EXE_train");
    assert!(!train.contains(' '), "test needs a space-free binary path");
    // `train version` stands in for a debugger: it ignores the program path.
    let out = Command::new(train)
        .current_dir(&root)
        .args(["debug", "--debugger", &format!("{train} version"), "arg1"])
        .output()
        .unwrap();
    let err = String::from_utf8_lossy(&out.stderr);
    assert!(out.status.success(), "{err}");
    let exe = root.join("build").join("debug").join(if cfg!(windows) { "dbg.exe" } else { "dbg" });
    assert!(err.contains(&format!("{}", exe.display())) && err.trim_end().ends_with(" arg1"), "{err}");
    assert!(String::from_utf8_lossy(&out.stdout).starts_with("train "));
    if cfg!(windows) {
        assert!(exe.with_extension("pdb").is_file(), "no PDB next to {}", exe.display());
    } else {
        let bytes = fs::read(&exe).unwrap();
        assert!(bytes.windows(11).any(|w| w == b".debug_line" || w == b"__debug_lin"), "no line tables");
    }
    fs::remove_dir_all(root).unwrap();
}
