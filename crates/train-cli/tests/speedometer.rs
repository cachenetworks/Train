use std::{fs, process::Command};

#[test]
fn speedtest_times_stages_and_runs() {
    let root = std::env::temp_dir().join(format!("train speedometer {}", std::process::id()));
    let _ = fs::remove_dir_all(&root);
    fs::create_dir_all(root.join("src")).unwrap();
    fs::write(root.join("manifest.freight"), "freight { name: \"speedy\", version: \"0.1.0\" }").unwrap();
    fs::write(
        root.join("src/main.train"),
        "depart {\n    let mut t: i64 = 0;\n    for i in 0..1000 {\n        t += i;\n    }\n    say(t);\n}\n",
    )
    .unwrap();
    let run = |args: &[&str]| Command::new(env!("CARGO_BIN_EXE_train")).current_dir(&root).args(args).output().unwrap();

    let out = run(&["speedtest", "--runs", "3", "--message-format", "json"]);
    assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stderr));
    let json = String::from_utf8_lossy(&out.stdout);
    for key in ["\"frontend_ms\":", "\"build_ms\":", "\"runs\":3,", "\"median_ms\":", "\"max_ms\":"] {
        assert!(json.contains(key), "{json}");
    }
    let out = run(&["speedtest", "--runs", "0"]);
    assert!(!out.status.success());

    fs::write(root.join("src/main.train"), "depart {\n    assert(false);\n}\n").unwrap();
    let out = run(&["speedtest", "--runs", "2"]);
    assert!(!out.status.success());
    assert!(String::from_utf8_lossy(&out.stderr).contains("run 1 of the program exited with"));
    fs::remove_dir_all(root).unwrap();
}
