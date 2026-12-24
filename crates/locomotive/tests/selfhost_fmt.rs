//! `trainfmt`, the Train formatter written in Train (`selfhost/src/fmt.carriage`
//! and `selfhost/src/trainfmt.train`), built by a `trainself` that is itself
//! linked from the IR seeds with clang alone.
//!
//! Checked here: on every `.train`, `.carriage` and `.ticket` file of the
//! repository, on the Rust formatter's own unit-test inputs and on a set of
//! awkward inputs, `trainfmt` produces exactly the bytes `train_fmt::format`
//! produces, or refuses the file with the same message; formatting twice
//! changes nothing; `--check` agrees with the Rust tool on what needs
//! formatting. Without clang the test prints a notice and passes unchecked.
use std::path::{Path, PathBuf};
use std::process::{Command, Output};

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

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

/// Every Train source file of the repository, in sorted order.
fn corpus(dir: &Path, out: &mut Vec<PathBuf>) {
    let mut entries: Vec<_> = std::fs::read_dir(dir).unwrap().flatten().map(|e| e.path()).collect();
    entries.sort();
    for path in entries {
        let name = path.file_name().unwrap().to_string_lossy().to_string();
        if path.is_dir() {
            if name != ".git" && name != ".claude" && !name.starts_with("target") {
                corpus(&path, out);
            }
        } else if path.extension().is_some_and(|e| e == "train" || e == "carriage" || e == "ticket") {
            out.push(path);
        }
    }
}

/// The Rust formatter's unit-test inputs, and inputs aimed at its corners.
fn cases() -> Vec<(String, Vec<u8>)> {
    let texts: &[&str] = &[
        "fn main_loop(n:i32)->i32{\nlet x=n*2; let y=x+1;\nif y>3{return y;}\ny}\n",
        "depart { say(\"hi {1+2}\"); }",
        "let p = Point{x:1,y:-2};",
        "fn e() {}",
        "let a = b-1; let c = -d; let e = f(-1, x- -2);",
        "// header\n\n\n\nfn a() {   // trailing\n\n    /* block */ let x = 1;\n  // last\n}\n\n\n",
        "let v: Vec<i64> = Vec.new(); let b = a < c;",
        "depart {\nif a {\nb();\n}\nelse {\nc();\n}\nmatch x {\nSome(v) => v,\nNone => 0,\n}\n}",
        "/* open",
        "#!/usr/bin/env train  \n\n\n// hi\ndepart {   say(1); }",
        "#!x\ndepart { say(1); }",
        "#!",
        "\n#!x\n",
        "",
        "\n\n\n",
        "   ",
        "// only a comment",
        "/* only */",
        "/* a /* nested */ b */ fn f() {}",
        "fn f() { /* x */ }\n",
        "fn f() {\n// first\n\n\n// second\nlet x = 1; // after\n}\n",
        "fn f(\na: i32,\nb: i32,\n) -> i32 {\na+b}",
        "let v = [\n1,\n2,\n];",
        "let a = - >;",
        "let a = x - >y;",
        "let s = \"unterminated",
        "let c = 'x'; let d = '\\n'; let z = 'ab';",
        "let a = 1.5e3 + 2_000 + 0x;",
        "let f = |x| x||y; let g = a||b; let h = a | b;",
        "unsafe (\"why\") { f(); }\nunsafe(\"why\") { f(); }",
        "for i in 0 ..10 { a[ i ]; b( i ); c .d; e::f; }",
        "for i in 0..=10 { x = !y; z = &w; }",
        "if a {\nb();\n} else if c {\nd();\n}\n",
        "match x { A => { f(); } B => 1, }",
        "fn f() { g()\n.h()\n.i(); }",
        "fn f() { let x = if a { 1 } else { 2 }; }",
        "fn f() {\nlet x = S {\na: 1,\nb: 2,\n};\n}",
        "fn f() {\r\n    let x = 1;\r\n    // c\r\n}\r\n",
        "// trailing space   \n/* block */   \nfn f() {}\n",
        "// non-breaking space \u{a0}\n// ideographic space \u{3000}\nfn f() {}\n",
        "// caf\u{e9} \u{1f682}\nfn f() { let s = \"caf\u{e9}\"; }\n",
        "fn f() {} // end\n// next\n",
        "}\n{\n)\n(",
        "fn f() { { { } } }\nfn g() {\n{\n{\n}\n}\n}\n",
        "a /* c */ b\n/* c */\nc // d\n// e\nd",
        "x // c\n}",
        "{ // c\n}",
        "{\n\n// c\n\nx;\n\n}",
        "board a;\nboard b;\n\n\n\npub fn f() {}\n",
        "let a = b?; let c = d?.e; let f = g(-h); let i = j[-k];",
        "let a = true-1; let b = false -1; let c = \"s\"-1;",
        "let a = x as i64 -1;",
        "let t: Map<String, Vec<i64>>= Map.new();",
        "x#y",
        "x\u{e9}",
        "let a = 1; \\",
        "x \u{20ac}",
        "x \u{1f682}",
        "a @ b",
        "fn a() { let x=18446744073709551616; }",
        "fn a() { let x=340282366920938463463374607431768211455; }",
        "fn a() { let x=340282366920938463463374607431768211456; }",
        "fn a() { let x=1e999; let y=18446744073709551616; }",
        "fn a() { let x=18446744073709551616; let y=1e999; }",
        "fn a() { let x=18446744073709551616u8; }",
        "fn a() { let x=0xFF; }",
    ];
    texts.iter().enumerate().map(|(i, t)| (format!("case{i}"), t.as_bytes().to_vec())).collect()
}

#[test]
fn trainfmt_matches_the_rust_formatter() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let root = repo();
    let rt = root.join("selfhost/rt");
    let seed = root.join("selfhost/seed");
    let home = std::env::temp_dir().join(format!("trainfmt-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&home);
    std::fs::create_dir_all(home.join("rt")).unwrap();
    std::fs::create_dir_all(home.join("railway")).unwrap();
    let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
    let fs_platform = if cfg!(windows) { "fs_windows.ll" } else { "fs_unix.ll" };
    for name in ["arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", fs_platform, platform] {
        std::fs::copy(rt.join(name), home.join("rt").join(name)).unwrap();
    }
    std::fs::copy(seed.join("rt.ll"), home.join("rt/rt.ll")).unwrap();
    for entry in std::fs::read_dir(root.join("railway")).unwrap() {
        let path = entry.unwrap().path();
        if path.is_file() {
            std::fs::copy(&path, home.join("railway").join(path.file_name().unwrap())).unwrap();
        }
    }
    // The compiler, linked from its seeds.
    let trainself = home.join(locomotive::exe_name("trainself"));
    let mut link = Command::new(&clang);
    link.args(["-O1", "-Wno-override-module"]).arg(seed.join("trainself.ll"));
    for name in ["rt.ll", "arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", fs_platform, platform] {
        link.arg(home.join("rt").join(name));
    }
    link.arg("-o").arg(&trainself);
    if cfg!(windows) {
        link.arg("-Wl,/STACK:268435456");
    }
    let linked = link.output().unwrap();
    assert!(linked.status.success(), "clang rejected the seed: {}", String::from_utf8_lossy(&linked.stderr));
    // The formatter, compiled by it.
    let trainfmt = home.join(locomotive::exe_name("trainfmt"));
    let mut build = if cfg!(unix) {
        let mut c = Command::new("sh");
        c.arg("-c").arg("ulimit -s unlimited 2>/dev/null; exec \"$0\" \"$@\"").arg(&trainself);
        c
    } else {
        Command::new(&trainself)
    };
    let built: Output = build
        .arg(root.join("selfhost/src/trainfmt.train"))
        .arg("-o")
        .arg(&trainfmt)
        .arg("--link")
        .arg(home.join("rt/fs.ll"))
        .arg("--link")
        .arg(home.join("rt").join(fs_platform))
        .arg("--link")
        .arg(home.join("rt/io.ll"))
        .arg("--link")
        .arg(home.join("rt/cli.ll"))
        .env_remove("TRAIN_RAILWAY")
        .env_remove("TRAIN_RT")
        .env("TRAIN_CORE", root.join("core"))
        .env("TRAIN_CLANG", &clang)
        .current_dir(&home)
        .output()
        .unwrap();
    assert!(built.status.success(), "trainself rejected trainfmt: {}", String::from_utf8_lossy(&built.stdout));

    // Inputs: repository files and the hand-written cases, copied into one
    // directory so `trainfmt` can rewrite them in place.
    let mut files = Vec::new();
    corpus(&root, &mut files);
    let repo_files = files.len();
    assert!(repo_files > 150, "only {repo_files} Train files found");
    let work = home.join("work");
    std::fs::create_dir_all(&work).unwrap();
    let mut inputs: Vec<(String, Vec<u8>)> = Vec::new();
    for (i, path) in files.iter().enumerate() {
        let rel = path.strip_prefix(&root).unwrap().display().to_string();
        let ext = path.extension().unwrap().to_string_lossy().to_string();
        inputs.push((format!("{rel} (as f{i}.{ext})"), std::fs::read(path).unwrap()));
    }
    for (name, bytes) in cases() {
        inputs.push((name, bytes));
    }
    let mut names = Vec::new();
    for (i, (_, bytes)) in inputs.iter().enumerate() {
        let name = work.join(format!("f{i}.train"));
        std::fs::write(&name, bytes).unwrap();
        names.push(name);
    }
    let run = |args: &[&Path]| -> Output {
        let mut c = Command::new(&trainfmt);
        c.args(args).current_dir(&home);
        c.output().unwrap()
    };
    let (mut formatted, mut refused, mut unchanged) = (0, 0, 0);
    // The expected results, from the Rust formatter.
    let mut expected: Vec<Result<String, String>> = Vec::new();
    for (name, bytes) in &inputs {
        let text = String::from_utf8(bytes.clone()).unwrap_or_else(|_| panic!("{name} is not UTF-8"));
        expected.push(train_fmt::format(&text));
    }
    // One run over all the files, in batches, rewriting them in place.
    let mut skipped = std::collections::HashMap::new();
    for chunk in names.chunks(60) {
        let mut args: Vec<&Path> = vec![Path::new("--quiet")];
        args.extend(chunk.iter().map(|p| p.as_path()));
        let out = run(&args);
        let stderr = String::from_utf8_lossy(&out.stderr).replace("\r\n", "\n");
        for line in stderr.lines() {
            if let Some(rest) = line.strip_prefix("trainfmt: skipped ") {
                let (path, message) = rest.split_once(": ").unwrap();
                skipped.insert(path.to_string(), message.to_string());
            }
        }
        let any_refused = chunk
            .iter()
            .enumerate()
            .any(|(k, _)| expected[names.iter().position(|n| n == &chunk[k]).unwrap()].is_err());
        assert_eq!(out.status.code(), Some(if any_refused { 1 } else { 0 }), "{stderr}");
    }
    for (i, (name, bytes)) in inputs.iter().enumerate() {
        let after = std::fs::read(&names[i]).unwrap();
        match &expected[i] {
            Ok(want) => {
                assert!(
                    !skipped.contains_key(&names[i].display().to_string()),
                    "{name}: refused: {:?}",
                    skipped.get(&names[i].display().to_string())
                );
                // Like `train fmt`, a file equal to its result up to CRLF is not rewritten.
                let lf = String::from_utf8_lossy(bytes).replace("\r\n", "\n");
                let want = if *want == lf { String::from_utf8_lossy(bytes).to_string() } else { want.clone() };
                assert_eq!(String::from_utf8_lossy(&after), want.as_str(), "{name}: output differs from train_fmt");
                formatted += 1;
                if after == *bytes {
                    unchanged += 1;
                }
            }
            Err(message) => {
                refused += 1;
                assert_eq!(skipped.get(&names[i].display().to_string()), Some(message), "{name}: refusal differs");
                assert_eq!(&after, bytes, "{name}: a refused file was changed");
            }
        }
    }
    println!(
        "trainfmt matches train_fmt on {} inputs ({repo_files} repository files): {formatted} formatted ({unchanged} already formatted), {refused} refused",
        inputs.len()
    );
    assert!(formatted > 150 && refused > 0, "corpus too small: {formatted} formatted, {refused} refused");

    // Idempotence: a second run changes nothing and `--check` accepts it.
    let before: Vec<Vec<u8>> = names.iter().map(|n| std::fs::read(n).unwrap()).collect();
    for chunk in names.chunks(60) {
        let mut args: Vec<&Path> = vec![Path::new("--quiet")];
        args.extend(chunk.iter().map(|p| p.as_path()));
        run(&args);
    }
    for (i, n) in names.iter().enumerate() {
        assert_eq!(std::fs::read(n).unwrap(), before[i], "{}: not idempotent", inputs[i].0);
    }
    for (i, n) in names.iter().enumerate() {
        let out = run(&[Path::new("--check"), n]);
        let stderr = String::from_utf8_lossy(&out.stderr).to_string();
        let want = if expected[i].is_err() { 1 } else { 0 };
        assert_eq!(out.status.code(), Some(want), "{}: --check after formatting: {stderr}", inputs[i].0);
    }

    // `--check` reports unformatted files, changes nothing, exits 1; CRLF
    // input that is otherwise formatted counts as formatted.
    let messy = home.join("messy.train");
    std::fs::write(&messy, "fn a(){let x=1;}\n").unwrap();
    let out = run(&[Path::new("--check"), &messy]);
    assert_eq!(out.status.code(), Some(1));
    let stderr = String::from_utf8_lossy(&out.stderr).replace("\r\n", "\n");
    assert!(stderr.contains("would reformat ") && stderr.contains("1 file(s) checked, 1 need formatting."), "{stderr}");
    assert_eq!(std::fs::read_to_string(&messy).unwrap(), "fn a(){let x=1;}\n");
    let out = run(&[&messy]);
    assert_eq!(out.status.code(), Some(0));
    let stderr = String::from_utf8_lossy(&out.stderr).replace("\r\n", "\n");
    assert!(stderr.contains("formatted ") && stderr.contains("1 file(s) checked, 1 reformatted."), "{stderr}");
    assert_eq!(std::fs::read_to_string(&messy).unwrap(), "fn a() { let x = 1; }\n");
    std::fs::write(&messy, "fn a() {\r\n    let x = 1;\r\n}\r\n").unwrap();
    assert_eq!(run(&[Path::new("--check"), &messy]).status.code(), Some(0));
    // `--out` writes the result elsewhere and leaves the input alone.
    let target = home.join("target.train");
    std::fs::write(&messy, "fn b(){}\n").unwrap();
    let out = run(&[Path::new("--out"), &target, &messy]);
    assert_eq!(out.status.code(), Some(0));
    assert_eq!(std::fs::read_to_string(&target).unwrap(), "fn b() {}\n");
    assert_eq!(std::fs::read_to_string(&messy).unwrap(), "fn b(){}\n");
    // Failures: a missing file is a tool error (2), bad usage too.
    let missing = home.join("missing.train");
    assert_eq!(run(&[&missing]).status.code(), Some(2));
    assert_eq!(run(&[]).status.code(), Some(2));
    assert_eq!(run(&[Path::new("--bogus")]).status.code(), Some(2));
    // Directory arguments: walked in sorted order, only `.train`, `.carriage`
    // and `.ticket` files, with the messages of `train fmt` (compared with the
    // Rust command in crates/train-cli/tests/selfhost_train_tool.rs).
    let tree = home.join("tree");
    let layout: [(&str, &str); 6] = [
        ("b/z.train", "fn z(){}\n"),
        ("a/y.carriage", "carriage y;\nfn y(){}\n"),
        ("a/deep/x.ticket", "fn x( ){ }\n"),
        ("a/bad.train", "fn a( { $ \n"),
        ("a/notes.txt", "fn n(){}\n"),
        ("c.train.bak", "fn n(){}\n"),
    ];
    for (rel, text) in layout {
        let path = tree.join(rel);
        std::fs::create_dir_all(path.parent().unwrap()).unwrap();
        std::fs::write(path, text).unwrap();
    }
    let out = run(&[Path::new("--check"), &tree]);
    let stderr = String::from_utf8_lossy(&out.stderr).replace("\r\n", "\n");
    assert_eq!(out.status.code(), Some(1), "{stderr}");
    let base = tree.display().to_string().replace('\\', "/");
    let lines: Vec<String> = stderr.lines().map(|l| l.replace('\\', "/").replace(&base, "T")).collect();
    let expected_lines = [
        "trainfmt: skipped T/a/bad.train: T0001: unexpected character `$`",
        "would reformat T/a/deep/x.ticket",
        "would reformat T/a/y.carriage",
        "would reformat T/b/z.train",
        "4 file(s) checked, 3 need formatting.",
    ];
    assert_eq!(lines, expected_lines, "{stderr}");
    let out = run(&[&tree]);
    assert_eq!(out.status.code(), Some(1));
    assert_eq!(std::fs::read_to_string(tree.join("b/z.train")).unwrap(), "fn z() {}\n");
    assert_eq!(std::fs::read_to_string(tree.join("a/notes.txt")).unwrap(), "fn n(){}\n");
    assert_eq!(std::fs::read_to_string(tree.join("a/bad.train")).unwrap(), "fn a( { $ \n");
    // A file that is not UTF-8 is a tool error (2), as in `train fmt`.
    std::fs::write(tree.join("b/zz.train"), b"// \xff\n").unwrap();
    let out = run(&[&tree]);
    assert_eq!(out.status.code(), Some(2));
    assert!(String::from_utf8_lossy(&out.stderr).contains("stream did not contain valid UTF-8"));
    // No arguments outside a project: a tool error naming the manifest.
    let out = run(&[]);
    assert_eq!(out.status.code(), Some(2));
    assert!(String::from_utf8_lossy(&out.stderr).contains("no `manifest.freight` found"));
    let _ = std::fs::remove_dir_all(&home);
}
