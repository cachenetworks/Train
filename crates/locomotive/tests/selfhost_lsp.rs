//! `trainlsp`, the language server written in Train (`selfhost/src/trainlsp.train`),
//! against `signal`, the Rust one (`crates/train-lsp`).
//!
//! `trainlsp` is built by a `trainself` that was itself built from the IR seeds
//! with clang alone. Both servers are then driven with the same scripted
//! sessions over standard input and output, and their replies are compared as
//! JSON. Only the differences documented in D-077 are allowed:
//!
//! * `serverInfo.name` (`trainlsp`, not `signal`);
//! * `signal` also publishes (empty) diagnostics for the core library file;
//! * a `help:` line that `signal` appends to a diagnostic message;
//! * syntax errors (T0010, T0011): wording, column and number of errors, where only the line of the first is compared;
//! * `cannot find` errors (T0020, T0032) in programs of several carriages: wording and range (only the line is compared);
//! * the order of the `publishDiagnostics` notifications of one request.
//!
//! Without clang the test prints a notice and passes without checking.
use serde_json::{json, Value};
use std::io::Write;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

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

/// Build `trainself` from the seeds, then `trainlsp` with it, in an install
/// layout (`trainlsp`, `rt/`, `railway/` side by side). Returns the server.
fn build_trainlsp(clang: &Path, home: &Path) -> PathBuf {
    let root = repo();
    let rt = root.join("selfhost/rt");
    let seed = root.join("selfhost/seed");
    std::fs::create_dir_all(home.join("rt")).unwrap();
    std::fs::create_dir_all(home.join("railway")).unwrap();
    let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
    // trainself lists the Railway directory for an unknown `board railway.*`.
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
    let trainself = home.join(locomotive::exe_name("trainself"));
    let mut link = Command::new(clang);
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
    let server = home.join(locomotive::exe_name("trainlsp"));
    let mut command = if cfg!(unix) {
        let mut c = Command::new("sh");
        c.arg("-c").arg("ulimit -s unlimited 2>/dev/null; exec \"$0\" \"$@\"").arg(&trainself);
        c
    } else {
        Command::new(&trainself)
    };
    command
        .arg(root.join("selfhost/src/trainlsp.train"))
        .arg("--clang")
        .arg(clang)
        .arg("--link")
        .arg(home.join("rt/io.ll"))
        .arg("--link")
        .arg(home.join("rt/cli.ll"));
    if cfg!(windows) {
        command.args(["--link", "-Wl,/STACK:268435456"]);
    }
    let built = command
        .arg("-o")
        .arg(&server)
        .env_remove("TRAIN_RAILWAY")
        .env_remove("TRAIN_RT")
        .env("TRAIN_CORE", root.join("core"))
        .current_dir(home)
        .output()
        .unwrap();
    assert!(
        built.status.success(),
        "trainself could not build trainlsp: {}{}",
        String::from_utf8_lossy(&built.stdout),
        String::from_utf8_lossy(&built.stderr)
    );
    server
}

/// The `signal` binary next to the test executables, building it if needed.
fn signal() -> PathBuf {
    let exe = std::env::current_exe().unwrap();
    let debug = exe.parent().unwrap().parent().unwrap().to_path_buf();
    let path = debug.join(locomotive::exe_name("signal"));
    if !path.is_file() {
        let cargo = std::env::var_os("CARGO").unwrap_or_else(|| "cargo".into());
        let mut build = Command::new(cargo);
        build.args(["build", "-p", "train-lsp", "--target-dir"]).arg(debug.parent().unwrap());
        if debug.file_name().is_some_and(|n| n == "release") {
            build.arg("--release");
        }
        assert!(build.status().unwrap().success(), "could not build signal");
    }
    assert!(path.is_file(), "no signal at {}", path.display());
    path
}

fn frame(v: &Value) -> Vec<u8> {
    let body = v.to_string();
    format!("Content-Length: {}\r\n\r\n{body}", body.len()).into_bytes()
}

/// Run one session: write the framed messages, read every framed reply.
fn drive(server: &Path, input: Vec<u8>) -> Vec<Value> {
    let mut child = Command::new(server)
        .env("TRAIN_RAILWAY", repo().join("railway"))
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .unwrap();
    let mut stdin = child.stdin.take().unwrap();
    let writer = std::thread::spawn(move || {
        let _ = stdin.write_all(&input);
    });
    let out = child.wait_with_output().unwrap();
    writer.join().unwrap();
    assert!(
        out.status.success(),
        "{} exited with {:?}: {}",
        server.display(),
        out.status.code(),
        String::from_utf8_lossy(&out.stderr)
    );
    let mut replies = Vec::new();
    let mut rest = &out.stdout[..];
    while !rest.is_empty() {
        let end = rest.windows(4).position(|w| w == b"\r\n\r\n").expect("header end");
        let head = std::str::from_utf8(&rest[..end]).unwrap();
        let len: usize = head.strip_prefix("Content-Length: ").expect("length").trim().parse().unwrap();
        replies.push(serde_json::from_slice(&rest[end + 4..end + 4 + len]).unwrap());
        rest = &rest[end + 4 + len..];
    }
    replies
}

/// The replies reduced to what must agree: responses by id, and the last
/// diagnostics published for each file, with the documented differences removed.
fn normalise(replies: &[Value]) -> (Vec<(String, Value)>, Vec<Value>) {
    let mut diagnostics = Vec::new();
    let mut responses = Vec::new();
    for r in replies {
        if r["method"] == "textDocument/publishDiagnostics" {
            let uri = r["params"]["uri"].as_str().unwrap().to_string();
            if uri.contains("/core/") {
                continue;
            }
            let mut list = r["params"]["diagnostics"].clone();
            let syntax = |d: &Value| matches!(d["code"].as_str(), Some("T0010" | "T0011"));
            for d in list.as_array_mut().unwrap() {
                let message = d["message"].as_str().unwrap();
                d["message"] = json!(message.split("\nhelp:").next().unwrap());
                // Where a name or carriage cannot be found the Train front end names
                // the item differently (`util__double`) and marks another range.
                if matches!(d["code"].as_str(), Some("T0020" | "T0032"))
                    && d["message"].as_str().unwrap().contains("cannot find")
                {
                    d["message"] = json!("");
                    d["range"] = json!(d["range"]["start"]["line"]);
                }
            }
            // The Train parser words syntax errors differently, recovers at another token
            // and may report more of them: only the line of the first one must agree.
            if let Some(first) = list.as_array().unwrap().iter().find(|d| syntax(d)) {
                list = json!([{"syntax error on line": first["range"]["start"]["line"]}]);
            }
            diagnostics.push((uri, list));
        } else {
            let mut r = r.clone();
            if r["result"]["serverInfo"].is_object() {
                r["result"]["serverInfo"]["name"] = json!("-");
            }
            responses.push(r);
        }
    }
    diagnostics.sort_by(|a, b| a.0.cmp(&b.0).then(a.1.to_string().cmp(&b.1.to_string())));
    (diagnostics, responses)
}

fn uri_of(path: &Path) -> String {
    let s = path.to_string_lossy().replace('\\', "/");
    let mut out = String::from("file://");
    let rest = if s.as_bytes().get(1) == Some(&b':') {
        out.push('/');
        out.push_str(&s[..2]);
        &s[2..]
    } else {
        &s[..]
    };
    for b in rest.bytes() {
        if b.is_ascii_alphanumeric() || b"/-_.~".contains(&b) {
            out.push(b as char);
        } else {
            out.push_str(&format!("%{b:02X}"));
        }
    }
    out
}

/// UTF-16 position of the first `needle` in `text`, `skip` columns in.
fn at(text: &str, needle: &str, skip: usize) -> Value {
    let i = text.find(needle).unwrap_or_else(|| panic!("`{needle}` not in the text")) + skip;
    let line = text[..i].matches('\n').count();
    let start = text[..i].rfind('\n').map_or(0, |n| n + 1);
    let character: usize = text[start..i].chars().map(char::len_utf16).sum();
    json!({"line": line, "character": character})
}

struct Session {
    msgs: Vec<Value>,
    next: u64,
}

impl Session {
    fn new() -> Self {
        let mut s = Session { msgs: Vec::new(), next: 1 };
        s.request("initialize", json!({"capabilities": {}}));
        s
    }
    fn request(&mut self, method: &str, params: Value) {
        let id = self.next;
        self.next += 1;
        self.msgs.push(json!({"jsonrpc": "2.0", "id": id, "method": method, "params": params}));
    }
    fn notify(&mut self, method: &str, params: Value) {
        self.msgs.push(json!({"jsonrpc": "2.0", "method": method, "params": params}));
    }
    fn open(&mut self, uri: &str, text: &str) {
        self.notify(
            "textDocument/didOpen",
            json!({"textDocument": {"uri": uri, "languageId": "train", "version": 1, "text": text}}),
        );
    }
    fn change(&mut self, uri: &str, text: &str) {
        self.notify(
            "textDocument/didChange",
            json!({"textDocument": {"uri": uri, "version": 2}, "contentChanges": [{"text": text}]}),
        );
    }
    fn query(&mut self, method: &str, uri: &str, pos: Option<Value>) {
        let mut params = json!({"textDocument": {"uri": uri}});
        if let Some(p) = pos {
            params["position"] = p;
        }
        self.request(method, params);
    }
    fn finish(mut self) -> Vec<u8> {
        self.request("shutdown", Value::Null);
        self.notify("exit", Value::Null);
        self.msgs.iter().flat_map(frame).collect()
    }
}

fn compare(name: &str, trainlsp: &Path, signal: &Path, input: Vec<u8>) -> (Vec<(String, Value)>, Vec<Value>) {
    let want = normalise(&drive(signal, input.clone()));
    let got = normalise(&drive(trainlsp, input));
    assert_eq!(got.0, want.0, "{name}: published diagnostics differ (left trainlsp, right signal)");
    assert_eq!(got.1.len(), want.1.len(), "{name}: number of responses");
    for (g, w) in got.1.iter().zip(&want.1) {
        assert_eq!(g, w, "{name}: response differs (left trainlsp, right signal)");
    }
    want
}

#[test]
fn trainlsp_answers_like_signal() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let work = std::env::temp_dir().join(format!("trainlsp-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&work);
    let trainlsp = build_trainlsp(&clang, &work.join("home"));
    let signal = signal();

    // The version and capabilities of the Rust server are the server's own.
    let docs = work.join("docs dir");
    std::fs::create_dir_all(&docs).unwrap();

    // 1. A single file: diagnostics, hover, definition, outline, formatting.
    let file = docs.join("a.train");
    let uri = uri_of(&file);
    let clean = "struct P { x: i64 }\nimpl P {\n    fn get(&self) -> i64 { self.x }\n}\nfn twice(n: i64) -> i64 { n * 2 }\nfn nothing() {}\ndepart {\n    let p = P { x: 4 };\n    let total = twice(p.get());\n    let ok = total > 3;\n    nothing();\n    say(\"total {total} {ok}\");\n    say(total);\n}\n";
    let mut s = Session::new();
    s.open(&uri, "depart { let x: i32 = true; }");
    s.change(&uri, "fn half(x: i64) -> i64 {   x / 2 }\ndepart {   say(half(3)); }");
    s.query("textDocument/formatting", &uri, None);
    s.change(&uri, clean);
    for (needle, skip) in [
        ("total >", 0),
        ("twice(p", 1),
        ("p.get", 0),
        ("p.get", 2),
        ("x: 4", 0),
        ("ok}", 0),
        ("4 };", 0),
        ("\"total", 3),
        ("say(total", 5),
        ("nothing();", 2),
        ("n * 2", 0),
    ] {
        s.query("textDocument/hover", &uri, Some(at(clean, needle, skip)));
        s.query("textDocument/definition", &uri, Some(at(clean, needle, skip)));
    }
    s.query("textDocument/documentSymbol", &uri, None);
    s.query("textDocument/formatting", &uri, None);
    s.query("textDocument/hover", &uri, Some(json!({"line": 99, "character": 0})));
    s.query("textDocument/hover", "file:///nowhere/unopened.train", Some(json!({"line": 0, "character": 0})));
    s.query("textDocument/documentSymbol", "file:///nowhere/unopened.train", None);
    s.query("textDocument/formatting", "file:///nowhere/unopened.train", None);
    s.request("workspace/symbol", json!({}));
    s.notify("workspace/didChangeConfiguration", json!({}));
    s.notify("textDocument/didSave", json!({"textDocument": {"uri": uri}}));
    s.change(&uri, "depart { let a = 1 }");
    s.change(&uri, "depart { say(missing); }");
    s.change(&uri, "depart { let a: u8 = 300; }");
    s.change(&uri, "depart {\n    let t = \"caf\u{e9} \u{1F600}\";\n    let n: i32 = true;\n}\n");
    s.notify("textDocument/didClose", json!({"textDocument": {"uri": uri}}));
    s.query("textDocument/documentSymbol", &uri, None);
    let (_, responses) = compare("single file", &trainlsp, &signal, s.finish());
    // The scripted answers are real ones, not all null.
    let text = serde_json::to_string(&responses).unwrap();
    for must in ["```train\\ni64\\n```", "\"name\":\"P.get\"", "\"newText\"", "\"character\":3", "-32601"] {
        assert!(text.contains(must), "the session never produced {must}");
    }

    // 2. A project: the entry is `src/main.train`, other buffers override disk,
    // a boarded carriage has its own diagnostics and definitions.
    let proj = work.join("proj");
    std::fs::create_dir_all(proj.join("src")).unwrap();
    std::fs::write(proj.join("manifest.freight"), "freight { name: \"p\", version: \"0.1.0\" }").unwrap();
    let main_text = "board util;\ndepart {\n    say(util.triple(3));\n}\n";
    std::fs::write(proj.join("src/main.train"), main_text).unwrap();
    let util_text = "carriage util;\n\npub fn triple(n: i64) -> i64 {\n    n * 3\n}\n";
    std::fs::write(proj.join("src/util.carriage"), util_text).unwrap();
    let main_uri = uri_of(&proj.join("src/main.train"));
    let util_uri = uri_of(&proj.join("src/util.carriage"));
    let mut s = Session::new();
    s.open(&main_uri, main_text);
    s.query("textDocument/definition", &main_uri, Some(at(main_text, "triple", 1)));
    s.query("textDocument/hover", &main_uri, Some(at(main_text, "triple", 1)));
    s.query("textDocument/documentSymbol", &main_uri, None);
    s.open(&util_uri, util_text);
    s.query("textDocument/documentSymbol", &util_uri, None);
    s.query("textDocument/formatting", &util_uri, None);
    // An unsaved edit of the carriage breaks the program; the error is in that file.
    s.change(&util_uri, "carriage util;\n\npub fn triple(n: i64) -> i64 {\n    n * \n}\n");
    s.change(&util_uri, util_text);
    s.change(&main_uri, "board util;\ndepart {\n    say(util.double(3));\n}\n");
    s.change(&main_uri, "board nothing;\ndepart {}\n");
    let (diags, _) = compare("project", &trainlsp, &signal, s.finish());
    assert!(!diags.is_empty());

    // 3. Framing: an extra header, escapes and surrogate pairs in the JSON text.
    let mut raw = Vec::new();
    let init = r#"{"jsonrpc":"2.0","id":"abc","method":"initialize","params":{}}"#;
    raw.extend(
        format!(
            "Content-Type: application/vscode-jsonrpc; charset=utf-8\r\nContent-Length: {}\r\n\r\n{init}",
            init.len()
        )
        .bytes(),
    );
    let open = format!(
        r#"{{"jsonrpc":"2.0","method":"textDocument/didOpen","params":{{"textDocument":{{"uri":"{}","text":"depart {{\n  let s = \"\ud83d\ude00 \u00e9\\\"\";\n  let n: i32 = true;\n}}"}}}}}}"#,
        uri_of(&docs.join("b.train"))
    );
    raw.extend(format!("Content-Length: {}\r\n\r\n{open}", open.len()).bytes());
    let tail = r#"{"jsonrpc":"2.0","id":null,"method":"shutdown"}"#;
    raw.extend(format!("Content-Length: {}\r\n\r\n{tail}", tail.len()).bytes());
    let exit = r#"{"jsonrpc":"2.0","method":"exit"}"#;
    raw.extend(format!("Content-Length: {}\r\n\r\n{exit}", exit.len()).bytes());
    let (diags, responses) = compare("framing", &trainlsp, &signal, raw);
    assert_eq!(responses[0]["id"], "abc");
    assert_eq!(diags[0].1[0]["range"]["start"], json!({"line": 2, "character": 15}));

    let _ = std::fs::remove_dir_all(&work);
}
