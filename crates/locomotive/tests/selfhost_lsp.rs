//! `trainlsp`, the language server written in Train (`selfhost/src/trainlsp.train`),
//! against `signal`, the Rust one (`crates/train-lsp`).
//!
//! `trainlsp` is built by a `trainself` that was itself built from the IR seeds
//! with clang alone. Both servers are then driven with the same scripted
//! sessions over standard input and output, and their replies are compared as
//! JSON. Nothing is normalised except `serverInfo.name` (`trainlsp`, not
//! `signal`) and the order of the `publishDiagnostics` notifications of one
//! request (`signal` sends them in hash order): every diagnostic has the same
//! message (with its `help:` line), range, code, severity and file, in the same
//! order; the core prelude is published as a file as well; hover, definition and
//! outline answers are equal at every identifier of several programs.
//!
//! `trainlsp` does more than `signal` (D-109): it has further capabilities, and
//! its definition request also follows types, fields, variants, parameters and
//! carriages. So `signal`'s capabilities must all be there with the same value,
//! and where `signal` answers a definition with null `trainlsp` may give a
//! location. `navigation` checks those answers against written expectations.
//!
//! `trainlsp` caches the analysis of a program until a document is opened,
//! changed, saved or closed; a session counts its analyses through the
//! `trainlsp/analyses` request and checks that answers after edits are fresh.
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
    // The core library beside the executable, where `trainlsp` looks for it.
    std::fs::create_dir_all(home.join("core")).unwrap();
    for entry in std::fs::read_dir(root.join("core")).unwrap() {
        let path = entry.unwrap().path();
        if path.is_file() {
            std::fs::copy(&path, home.join("core").join(path.file_name().unwrap())).unwrap();
        }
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
    command.arg(root.join("selfhost/src/trainlsp.train")).arg("--clang").arg(clang);
    for name in ["fs.ll", fs_platform, "io.ll", "cli.ll"] {
        command.arg("--link").arg(home.join("rt").join(name));
    }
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

/// The server under test, built once for both tests. `TRAIN_TEST_LSP` names an
/// installed one to use instead, for quick runs while working on it.
fn server(clang: &Path) -> PathBuf {
    static BUILT: std::sync::OnceLock<PathBuf> = std::sync::OnceLock::new();
    if let Some(named) = std::env::var_os("TRAIN_TEST_LSP") {
        return PathBuf::from(named);
    }
    BUILT
        .get_or_init(|| {
            let home = Path::new(env!("CARGO_TARGET_TMPDIR")).join("trainlsp-home");
            let _ = std::fs::remove_dir_all(&home);
            build_trainlsp(clang, &home)
        })
        .clone()
}

/// The `signal` binary next to the test executables, building it if needed.
fn signal() -> PathBuf {
    // The profile directory (`target/debug`): the nearest directory of that
    // name above this test executable, wherever Cargo keeps test executables
    // below it (`deps/`, or `build/<package>/<hash>/` in newer layouts).
    let exe = std::env::current_exe().unwrap();
    let debug = exe
        .ancestors()
        .find(|dir| dir.file_name().is_some_and(|name| name == "debug" || name == "release"))
        .expect("the test runs from a Cargo profile directory")
        .to_path_buf();
    let path = debug.join(locomotive::exe_name("signal"));
    // Always build: a `signal` left from an older checkout answers differently
    // (cargo does nothing when it is current).
    {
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
fn drive(server: &Path, input: Vec<u8>, core: Option<&Path>) -> Vec<Value> {
    run_server(server, input, Some(core.map_or_else(|| repo().join("core"), Path::to_path_buf)))
}

/// A session with neither `TRAIN_CORE` nor a development checkout to find the core library in.
fn drive_without_core(server: &Path, input: Vec<u8>) -> Vec<Value> {
    run_server(server, input, None)
}

fn run_server(server: &Path, input: Vec<u8>, core: Option<PathBuf>) -> Vec<Value> {
    let mut command = Command::new(server);
    command.env_remove("TRAIN_CORE");
    if let Some(dir) = core {
        command.env("TRAIN_CORE", dir);
    }
    let mut child = command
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
            let list = r["params"]["diagnostics"].clone();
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
    compare_with(name, trainlsp, signal, input, None)
}

/// `compare`, with both servers told to use the core library in `core`.
fn compare_with(
    name: &str,
    trainlsp: &Path,
    signal: &Path,
    input: Vec<u8>,
    core: Option<&Path>,
) -> (Vec<(String, Value)>, Vec<Value>) {
    let want = normalise(&drive(signal, input.clone(), core));
    let got = normalise(&drive(trainlsp, input, core));
    if got.0 != want.0 {
        let differing = |a: &[(String, Value)], b: &[(String, Value)]| -> Vec<String> {
            a.iter()
                .filter(|x| !b.contains(x))
                .map(|(u, d)| format!("{}: {d}", u.rsplit('/').next().unwrap()))
                .collect()
        };
        panic!(
            "{name}: published diagnostics differ\n only in trainlsp: {:#?}\n only in signal: {:#?}",
            differing(&got.0, &want.0),
            differing(&want.0, &got.0)
        );
    }
    assert_eq!(got.1.len(), want.1.len(), "{name}: number of responses");
    for (g, w) in got.1.iter().zip(&want.1) {
        if w["result"].is_null() && w["error"].is_null() && g["result"]["uri"].is_string() {
            assert_eq!(g["id"], w["id"], "{name}");
            assert!(g["result"]["range"]["start"]["line"].is_u64(), "{name}: not a location: {g}");
            continue;
        }
        assert_eq!(&shared_capabilities(g, w), w, "{name}: response differs (left trainlsp, right signal)");
    }
    want
}

/// Response `g` with only the capabilities that `w` has too.
fn shared_capabilities(g: &Value, w: &Value) -> Value {
    let mut g = g.clone();
    if let Some(wanted) = w["result"]["capabilities"].as_object() {
        g["result"]["capabilities"].as_object_mut().unwrap().retain(|k, _| wanted.contains_key(k));
    }
    g
}

/// UTF-16 positions of the start of every word (identifier or number) of `text`
/// and of the character after it, where hover and definition are asked.
fn word_positions(text: &str, second: bool) -> Vec<Value> {
    let mut out = Vec::new();
    let (mut line, mut col) = (0, 0);
    let mut in_word = false;
    let mut after = false;
    for c in text.chars() {
        let word = c.is_alphanumeric() || c == '_';
        if (word && !in_word) || (second && after) {
            out.push(json!({"line": line, "character": col}));
        }
        after = second && word && !in_word;
        in_word = word;
        if c == '\n' {
            line += 1;
            col = 0;
        } else {
            col += c.len_utf16();
        }
    }
    out
}

/// A session that opens `text` as `uri` and asks hover and definition at every
/// word, then the outline. Returns how many hover answers were not null.
fn sweep(name: &str, trainlsp: &Path, signal: &Path, uri: &str, text: &str, second: bool) -> usize {
    let mut s = Session::new();
    s.open(uri, text);
    for pos in word_positions(text, second) {
        s.query("textDocument/hover", uri, Some(pos.clone()));
        s.query("textDocument/definition", uri, Some(pos));
    }
    s.query("textDocument/documentSymbol", uri, None);
    let (diags, responses) = compare(name, trainlsp, signal, s.finish());
    assert!(diags.iter().all(|(_, d)| d.as_array().unwrap().is_empty()), "{name}: the program must be clean");
    responses.iter().filter(|r| r["result"]["contents"].is_object()).count()
}

#[test]
fn trainlsp_answers_like_signal() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let work = std::env::temp_dir().join(format!("trainlsp-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&work);
    let trainlsp = server(&clang);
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
    s.change(&uri, "#!/usr/bin/env train   \n\n\n\ndepart {   say(1); }");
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
    s.request("workspace/nothing", json!({}));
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
    let first = diags.iter().find(|(_, d)| !d.as_array().unwrap().is_empty()).unwrap();
    assert_eq!(first.1[0]["range"]["start"], json!({"line": 2, "character": 15}));

    // 4. Hover, definition and outline at every word of programs that use
    // generics, closures, floats, arrays, assignments to fields and elements,
    // `?`, `for .. in iter(..)`, `Option` and `Result` from the core prelude,
    // trait impls and tasks.
    let mut answered = 0;
    for name in ["hover_basics", "hover_types", "hover_closures", "hover_tasks", "hover_track"] {
        let text = std::fs::read_to_string(repo().join(format!("crates/locomotive/tests/lsp/{name}.src"))).unwrap();
        answered += sweep(name, &trainlsp, &signal, &uri_of(&docs.join(format!("{name}.train"))), &text, true);
    }
    for name in ["advanced", "generic_methods", "structs_enums", "closures_generic", "ownership"] {
        let path = repo().join(format!("tests/run-pass/{name}.train")).canonicalize().unwrap();
        let text = std::fs::read_to_string(&path).unwrap();
        answered += sweep(name, &trainlsp, &signal, &uri_of(&path), &text, false);
    }
    assert!(answered > 600, "only {answered} hover answers: the sweeps are not testing much");

    // 5. Errors in one file: parser, resolver and checker diagnostics, with
    // their `help:` lines, in the order trainc prints them.
    let mut s = Session::new();
    let singles: &[(&str, &str)] = &[
        ("let_semi", "depart { let a = 1 }"),
        ("missing_paren", "fn f( { }\ndepart { }"),
        ("unclosed", "depart { say(1);"),
        ("bad_expr", "depart { let a = ; }"),
        ("extra_brace", "depart { } }"),
        ("no_name", "fn () {}\ndepart {}"),
        ("struct_field", "struct S { x i64 }\ndepart {}"),
        ("if_no_brace", "depart { if true say(1); }"),
        ("stray_char", "depart { let a = 1 @ 2; }"),
        ("open_string", "depart { say(\"abc); }"),
        ("match_arm", "depart { match 1 { 1 => , } }"),
        ("enum_variants", "enum E { A B }\ndepart {}"),
        ("return_type", "fn f() -> { 1 }\ndepart {}"),
        ("two_syntax_errors", "fn f( {}\nfn g( {}\ndepart {}"),
        ("undefined", "depart { say(zzz); }"),
        ("mismatch", "depart { let a: i32 = true; }"),
        ("arguments", "fn f(a: i64) -> i64 { a }\ndepart { say(f(1, 2)); }"),
        ("no_method", "struct P { x: i64 }\ndepart { let p = P { x: 1 }; p.nothing(); }"),
        ("immutable", "depart { let a = 1; a = 2; }"),
        ("moved", "depart { let s = String.from(\"a\"); let t = s; say(s); }"),
        ("duplicate", "fn f() {}\nfn f() {}\ndepart {}"),
        ("unknown_type", "fn f(a: Nope) {}\ndepart {}"),
        ("break_outside", "depart { break; }"),
        ("no_depart", "fn f() {}"),
        ("missing_board", "board nothere;\ndepart {}"),
        ("carriage_in_entry", "carriage x;\ndepart {}"),
        ("call_a_value", "depart { let a = 1; a(); }"),
        ("condition", "depart { if 1 { } }"),
        ("negative_unsigned", "depart { let a: u8 = -1; }"),
        ("out_of_range", "depart { let a: i32 = 99999999999; }"),
        ("several_checker_errors", "fn f(a: i64) -> bool { a }\ndepart { let x: u8 = 300; say(q); let y: bool = 1; }"),
    ];
    for (name, text) in singles {
        s.open(&uri_of(&docs.join(format!("e_{name}.train"))), text);
    }
    let (diags, _) = compare("single file errors", &trainlsp, &signal, s.finish());
    let with_errors = diags.iter().filter(|(_, d)| !d.as_array().unwrap().is_empty()).count();
    assert!(with_errors >= singles.len() - 1, "{with_errors} of {} programs had diagnostics", singles.len());

    // 6. Programs of several files: every diagnostic is published for its own
    // file with trainc's message and range; unsaved edits count.
    #[allow(clippy::type_complexity)]
    let scenarios: &[(&str, &[(&str, &str)], &[&str])] = &[
        (
            "clean",
            &[
                ("main.train", "board util;\ndepart { say(util.triple(3)); }\n"),
                ("util.carriage", "carriage util;\n\npub fn triple(n: i64) -> i64 { n * 3 }\n"),
            ],
            &["main.train"],
        ),
        (
            "checker_error_in_carriage",
            &[
                ("main.train", "board util;\ndepart { say(util.triple(3)); }\n"),
                ("util.carriage", "carriage util;\n\npub fn triple(n: i64) -> i64 { n * true }\n"),
            ],
            &["main.train"],
        ),
        (
            "errors_in_both",
            &[
                ("main.train", "board util;\ndepart { let a: i32 = true; say(util.triple(3)); }\n"),
                (
                    "util.carriage",
                    "carriage util;\n\npub fn triple(n: i64) -> i64 { n * true }\nfn other() { let q: u8 = 300; }\n",
                ),
            ],
            &["main.train"],
        ),
        (
            "private_function",
            &[
                ("main.train", "board util;\ndepart { say(util.hidden(3)); }\n"),
                ("util.carriage", "carriage util;\n\nfn hidden(n: i64) -> i64 { n }\n"),
            ],
            &["main.train"],
        ),
        (
            "private_field",
            &[
                ("main.train", "board util;\ndepart { let p = util.make(); say(p.secret); }\n"),
                (
                    "util.carriage",
                    "carriage util;\n\npub struct P { secret: i64 }\npub fn make() -> P { P { secret: 1 } }\n",
                ),
            ],
            &["main.train"],
        ),
        (
            "syntax_error_in_carriage",
            &[
                ("main.train", "board util;\ndepart { say(util.triple(3)); }\n"),
                ("util.carriage", "carriage util;\n\npub fn triple(n: i64) -> i64 { n * }\n"),
            ],
            &["main.train"],
        ),
        (
            "missing_declaration",
            &[("main.train", "board util;\ndepart { }\n"), ("util.carriage", "pub fn triple(n: i64) -> i64 { n }\n")],
            &["main.train"],
        ),
        (
            "wrong_declaration",
            &[
                ("main.train", "board util;\ndepart { }\n"),
                ("util.carriage", "carriage other;\npub fn triple(n: i64) -> i64 { n }\n"),
            ],
            &["main.train"],
        ),
        (
            "two_carriages",
            &[
                ("main.train", "board a;\nboard b;\ndepart { say(a.fa(1) + b.fb(2)); }\n"),
                ("a.carriage", "carriage a;\nboard b;\npub fn fa(n: i64) -> i64 { b.fb(n) + true }\n"),
                ("b.carriage", "carriage b;\npub fn fb(n: i64) -> i64 { n + \"x\" }\n"),
            ],
            &["main.train"],
        ),
        (
            "unknown_name_in_carriage",
            &[
                ("main.train", "board util;\ndepart { say(util.f(1)); }\n"),
                ("util.carriage", "carriage util;\n\npub fn f(n: i64) -> i64 { zzz(n) }\n"),
            ],
            &["main.train"],
        ),
        (
            "unknown_function_in_carriage",
            &[
                ("main.train", "board util;\ndepart { say(util.double(3)); }\n"),
                ("util.carriage", "carriage util;\n\npub fn triple(n: i64) -> i64 { n }\n"),
            ],
            &["main.train"],
        ),
        (
            "duplicates_in_two_files",
            &[
                ("main.train", "board util;\nfn t(n: i64) -> i64 { n }\nfn t(n: i64) -> i64 { n }\ndepart { }\n"),
                ("util.carriage", "carriage util;\n\npub fn t(n: i64) -> i64 { n }\npub fn t(n: i64) -> i64 { n }\n"),
            ],
            &["main.train"],
        ),
        (
            "both_open",
            &[
                ("main.train", "board util;\ndepart { let a: i32 = true; say(util.triple(3)); }\n"),
                ("util.carriage", "carriage util;\n\npub fn triple(n: i64) -> i64 { n * true }\n"),
            ],
            &["main.train", "util.carriage"],
        ),
        (
            "carriage_open_only",
            &[
                ("main.train", "board util;\ndepart { say(util.triple(3)); }\n"),
                ("util.carriage", "carriage util;\n\npub fn triple(n: i64) -> i64 { n * true }\n"),
            ],
            &["util.carriage"],
        ),
        ("railway_and_error", &[("main.train", "board railway.text;\ndepart { say(1 + true); }\n")], &["main.train"]),
        ("missing_board_and_name", &[("main.train", "board nothing;\ndepart { say(zzz); }\n")], &["main.train"]),
    ];
    for (name, files, open) in scenarios {
        let dir = work.join(format!("scenario_{name}"));
        std::fs::create_dir_all(dir.join("src")).unwrap();
        std::fs::write(dir.join("manifest.freight"), "freight { name: \"p\", version: \"0.1.0\" }").unwrap();
        for (file, text) in *files {
            std::fs::write(dir.join("src").join(file), text).unwrap();
        }
        let mut s = Session::new();
        for file in *open {
            let text = files.iter().find(|(f, _)| f == file).unwrap().1;
            s.open(&uri_of(&dir.join("src").join(file)), text);
        }
        compare(name, &trainlsp, &signal, s.finish());
    }
    // Unsaved edits: the open buffer, not the file on disk, is what is checked.
    let dir = work.join("scenario_clean");
    let main = uri_of(&dir.join("src/main.train"));
    let lib = uri_of(&dir.join("src/util.carriage"));
    let mut s = Session::new();
    s.open(&main, "board util;\ndepart { say(util.triple(3)); }\n");
    s.open(&lib, "carriage util;\n\npub fn triple(n: i64) -> i64 { n * 3 }\n");
    s.change(&lib, "carriage util;\n\npub fn triple(n: i64) -> i64 { n * true }\n");
    s.change(&lib, "carriage util;\n\npub fn triple(n: i64) -> i64 { n * }\n");
    s.change(&lib, "carriage util;\n\npub fn triple(n: i64) -> i64 { n * 3 }\npub fn extra() -> bool { 1 }\n");
    s.change(&main, "board util;\ndepart { say(util.triple(3)); let a: u8 = 300; }\n");
    s.query(
        "textDocument/hover",
        &main,
        Some(at("board util;\ndepart { say(util.triple(3)); let a: u8 = 300; }\n", "triple", 1)),
    );
    s.change(&lib, "carriage util;\n\npub fn triple(n: i64) -> i64 { n * 3 }\n");
    s.change(&main, "board util;\ndepart { say(util.triple(3)); }\n");
    s.query("textDocument/hover", &main, Some(at("board util;\ndepart { say(util.triple(3)); }\n", "triple", 1)));
    s.query("textDocument/definition", &main, Some(at("board util;\ndepart { say(util.triple(3)); }\n", "triple", 1)));
    compare("unsaved edits", &trainlsp, &signal, s.finish());

    // 7. The analysis cache: requests without edits in between reuse one
    // analysis; an edit of any open document of the program (here a boarded
    // carriage) or closing it is seen by the next request.
    let dir = work.join("scenario_cache");
    std::fs::create_dir_all(dir.join("src")).unwrap();
    std::fs::write(dir.join("manifest.freight"), "freight { name: \"p\", version: \"0.1.0\" }").unwrap();
    let main_text = "board util;\ndepart { say(util.triple(3)); }\n";
    let util_text = "carriage util;\n\npub fn triple(n: i64) -> i64 { n * 3 }\n";
    std::fs::write(dir.join("src/main.train"), main_text).unwrap();
    std::fs::write(dir.join("src/util.carriage"), util_text).unwrap();
    let main = uri_of(&dir.join("src/main.train"));
    let lib = uri_of(&dir.join("src/util.carriage"));
    let call = at(main_text, "triple", 1);
    let mut s = Session::new();
    let mut counts = Vec::new();
    let mut count = |s: &mut Session, want: u64| {
        counts.push((s.next, want));
        s.request("trainlsp/analyses", Value::Null);
    };
    s.open(&main, main_text);
    for _ in 0..3 {
        s.query("textDocument/hover", &main, Some(call.clone()));
        s.query("textDocument/definition", &main, Some(call.clone()));
    }
    s.query("textDocument/documentSymbol", &main, None);
    count(&mut s, 1);
    s.open(&lib, util_text);
    s.change(&lib, "carriage util;\n\npub fn triple(n: i64) -> bool { n > 3 }\n");
    s.query("textDocument/hover", &main, Some(call.clone()));
    s.query("textDocument/definition", &main, Some(call.clone()));
    count(&mut s, 3);
    s.notify("textDocument/didClose", json!({"textDocument": {"uri": lib}}));
    s.query("textDocument/hover", &main, Some(call.clone()));
    s.query("textDocument/hover", &main, Some(call.clone()));
    count(&mut s, 4);
    s.notify("textDocument/didClose", json!({"textDocument": {"uri": main}}));
    s.query("textDocument/hover", &main, Some(call.clone()));
    count(&mut s, 4);
    let input = s.finish();
    let is_count = |r: &Value| counts.iter().any(|(id, _)| r["id"] == *id);
    let want: Vec<Value> =
        normalise(&drive(&signal, input.clone(), None)).1.into_iter().filter(|r| !is_count(r)).collect();
    let (_, got) = normalise(&drive(&trainlsp, input, None));
    for (id, n) in &counts {
        let reply = got.iter().find(|r| r["id"] == *id).expect("an answer to trainlsp/analyses");
        assert_eq!(reply["result"]["analyses"], json!(n), "analyses after request {id}");
    }
    let mut got: Vec<Value> = got.into_iter().filter(|r| !is_count(r)).collect();
    got[0] = shared_capabilities(&got[0], &want[0]);
    assert_eq!(got, want, "cache: answers differ from signal's (left trainlsp)");
    let hovers: Vec<String> = got
        .iter()
        .filter(|r| r["result"]["contents"].is_object())
        .map(|r| r["result"]["contents"]["value"].to_string())
        .collect();
    assert!(
        hovers.iter().filter(|h| h.contains("i64")).count() == 5 && hovers.iter().any(|h| h.contains("bool")),
        "{hovers:?}"
    );

    // 8. The core library comes from disk: TRAIN_CORE, else `core/` beside the
    // executable. A broken one is reported as `signal` reports it.
    let good = std::fs::read_to_string(repo().join("core/prelude.carriage")).unwrap();
    let toml = std::fs::read_to_string(repo().join("core/core.toml")).unwrap();
    let make = |name: &str, prelude: Option<&str>, manifest: bool| {
        let dir = work.join(format!("core_{name}"));
        std::fs::create_dir_all(&dir).unwrap();
        if manifest {
            std::fs::write(dir.join("core.toml"), &toml).unwrap();
        }
        if let Some(p) = prelude {
            std::fs::write(dir.join("prelude.carriage"), p).unwrap();
        }
        dir
    };
    let broken: Vec<(&str, PathBuf)> = vec![
        ("syntax", make("syntax", Some(&format!("{good}\nfn broken( {{\n")), true)),
        ("no_prelude", make("no_prelude", None, true)),
        ("missing", work.join("core_missing")),
        ("fine", make("fine", Some(&good), true)),
    ];
    for (name, dir) in &broken {
        let mut s = Session::new();
        s.open(&uri_of(&docs.join(format!("core_{name}.train"))), "depart { say(1); }\n");
        let (diags, _) = compare_with(&format!("core {name}"), &trainlsp, &signal, s.finish(), Some(dir));
        assert_eq!(*name == "fine", diags.iter().all(|(_, d)| d.as_array().unwrap().is_empty()), "core {name}");
    }
    // Both report a missing manifest; only the operating system's wording of why differs.
    let no_manifest = make("no_manifest", Some(&good), false);
    let mut s = Session::new();
    s.open(&uri_of(&docs.join("core_no_manifest.train")), "depart { say(1); }\n");
    let input = s.finish();
    for server in [&trainlsp, &signal] {
        let (diags, _) = normalise(&drive(server, input.clone(), Some(&no_manifest)));
        let message = diags.iter().flat_map(|(_, d)| d.as_array().unwrap().iter()).find_map(|d| d["message"].as_str());
        assert!(
            message.is_some_and(|m| m.starts_with("cannot read the core library manifest")
                && m.contains("help: A core library directory must contain `core.toml`.")),
            "{server:?}: {message:?}"
        );
    }
    // With nothing set, `trainlsp` finds `core/` next to itself and publishes it.
    let mut s = Session::new();
    s.open(&uri_of(&docs.join("beside.train")), "depart { let a: i32 = true; }\n");
    let out = drive_without_core(&trainlsp, s.finish());
    let beside = uri_of(&trainlsp.with_file_name("core").join("prelude.carriage"));
    assert!(
        out.iter().any(|r| r["method"] == "textDocument/publishDiagnostics" && r["params"]["uri"] == beside.as_str()),
        "the prelude beside the executable was not used: {out:?}"
    );

    let _ = std::fs::remove_dir_all(&work);
}

const NAV_MAIN: &str = r#"board geo;
board railway.text;

enum Light { Red, Green(u8) }

struct Train { speed: i64, name: String }

impl Train {
    fn new(name: String) -> Train { Train { speed: 0, name: name } }
    fn faster(&mut self, by: i64) { self.speed += by; }
}

fn pick<T>(first: bool, a: T, b: T) -> T { if first { a } else { b } }

depart {
    let mut t = Train.new(String.from("express"));
    t.faster(5);
    let speed = t.speed;
    let p = geo.Point { x: 1, y: 2 };
    let q = geo.shift(p, speed);
    let light = Light.Green(3);
    match light {
        Light.Red => say("red"),
        Light.Green(n) => say("green {n}"),
    }
    say("{t.speed} {q.x} {q.len()} {speed}");
    say(text.trim(t.name));
    for i in 0..3 { say(pick(i > 1, i, speed)); }
}
"#;

const NAV_GEO: &str = r#"carriage geo;

pub struct Point { pub x: i64, pub y: i64 }

impl Point {
    pub fn len(&self) -> i64 { self.x + self.y }
}

pub fn shift(p: Point, by: i64) -> Point { Point { x: p.x + by, y: p.y } }
"#;

/// `text` with the edits of a rename answer applied to `uri`.
fn renamed(text: &str, changes: &Value, uri: &str) -> String {
    let mut lines: Vec<String> = text.split('\n').map(String::from).collect();
    let mut edits: Vec<&Value> = changes[uri].as_array().map(|a| a.iter().collect()).unwrap_or_default();
    // Last edit first, so that earlier columns stay right.
    edits.sort_by_key(|e| {
        let s = &e["range"]["start"];
        std::cmp::Reverse((s["line"].as_u64().unwrap(), s["character"].as_u64().unwrap()))
    });
    for e in edits {
        let place = |k: &str| {
            (e["range"][k]["line"].as_u64().unwrap() as usize, e["range"][k]["character"].as_u64().unwrap() as usize)
        };
        let ((line, from), (_, to)) = (place("start"), place("end"));
        lines[line].replace_range(from..to, e["newText"].as_str().unwrap());
    }
    lines.join("\n")
}

/// What only `trainlsp` answers: references, highlights, rename, completion,
/// signature help, semantic tokens and workspace symbols.
#[test]
fn navigation() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let trainlsp = &server(&clang);
    let work = &std::env::temp_dir().join(format!("trainlsp-navigation-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(work);
    let dir = work.join("navigation");
    std::fs::create_dir_all(dir.join("src")).unwrap();
    std::fs::write(dir.join("manifest.freight"), "freight { name: \"p\", version: \"0.1.0\" }").unwrap();
    std::fs::write(dir.join("src/main.train"), NAV_MAIN).unwrap();
    std::fs::write(dir.join("src/geo.carriage"), NAV_GEO).unwrap();
    let main = uri_of(&dir.join("src/main.train"));
    let geo = uri_of(&dir.join("src/geo.carriage"));
    let run = |s: Session| normalise(&drive(trainlsp, s.finish(), None)).1;
    let position = |text: &str, needle: &str, skip: usize| json!({"textDocument": {"uri": main}, "position": at(text, needle, skip)});

    // References: (where asked, the lines of the uses in main and in geo).
    #[allow(clippy::type_complexity)]
    let references: &[(&str, usize, &[u64], &[u64])] = &[
        ("Train {", 0, &[5, 7, 8, 8, 15], &[]),
        ("speed: i64", 0, &[5, 8, 9, 17, 25], &[]),
        ("t.faster", 2, &[9, 16], &[]),
        ("q.x", 2, &[18, 25], &[2, 5, 8, 8]),
        ("q.len", 2, &[25], &[5]),
        ("geo.shift", 0, &[0, 18, 19], &[]),
        ("shift(p", 0, &[19], &[8]),
        ("Green(u8", 0, &[3, 20, 23], &[]),
        ("n) =>", 0, &[23, 23], &[]),
        ("T>(", 0, &[12, 12, 12, 12], &[]),
        ("let speed", 4, &[17, 19, 25, 27], &[]),
        ("i > 1", 0, &[27, 27, 27], &[]),
    ];
    let mut s = Session::new();
    s.open(&main, NAV_MAIN);
    for (needle, skip, _, _) in references {
        let mut p = position(NAV_MAIN, needle, *skip);
        p["context"] = json!({"includeDeclaration": true});
        s.request("textDocument/references", p);
    }
    let mut p = position(NAV_MAIN, "t.faster", 2);
    p["context"] = json!({"includeDeclaration": false});
    s.request("textDocument/references", p);
    s.request("textDocument/documentHighlight", position(NAV_MAIN, "q.x", 2));
    s.request("textDocument/definition", position(NAV_MAIN, "q.x", 2));
    s.request("textDocument/prepareRename", position(NAV_MAIN, "t.faster", 2));
    s.request("textDocument/prepareRename", position(NAV_MAIN, "geo.shift", 0));
    s.request("workspace/symbol", json!({"query": "SHI"}));
    s.request("textDocument/semanticTokens/full", json!({"textDocument": {"uri": geo}}));
    s.open(&geo, NAV_GEO);
    s.request("textDocument/semanticTokens/full", json!({"textDocument": {"uri": geo}}));
    let got = run(s);
    let lines = |r: &Value, uri: &str| -> Vec<u64> {
        let all = r["result"].as_array().unwrap().iter();
        all.filter(|l| l["uri"] == uri).map(|l| l["range"]["start"]["line"].as_u64().unwrap()).collect()
    };
    for (i, (needle, _, in_main, in_geo)) in references.iter().enumerate() {
        let r = &got[i + 1];
        assert_eq!((&lines(r, &main)[..], &lines(r, &geo)[..]), (*in_main, *in_geo), "references of {needle}");
        assert_eq!(r["result"].as_array().unwrap().len(), in_main.len() + in_geo.len(), "references of {needle}");
    }
    let rest = &got[references.len() + 1..];
    assert_eq!(lines(&rest[0], &main), [16], "without the declaration");
    assert_eq!(rest[1]["result"].as_array().unwrap().len(), 2, "highlights stay in the document: {}", rest[1]);
    assert_eq!(rest[2]["result"]["uri"], geo.as_str());
    assert_eq!(rest[2]["result"]["range"]["start"], json!({"line": 2, "character": 23}));
    assert_eq!(rest[3]["result"]["start"], json!({"line": 16, "character": 6}));
    assert!(rest[4]["result"].is_null(), "a carriage cannot be renamed: {}", rest[4]);
    let names: Vec<&str> = rest[5]["result"].as_array().unwrap().iter().map(|x| x["name"].as_str().unwrap()).collect();
    assert_eq!(names, ["shift"]);
    // Tokens are given for open documents only, five numbers each.
    assert_eq!(rest[6]["result"]["data"], json!([]));
    let data: Vec<u64> = rest[7]["result"]["data"].as_array().unwrap().iter().map(|n| n.as_u64().unwrap()).collect();
    assert!(data.len() == 100, "{data:?}");
    let legend = &got[0]["result"]["capabilities"]["semanticTokensProvider"]["legend"]["tokenTypes"];
    let (mut line, mut column) = (0, 0);
    let mut spelled = Vec::new();
    for t in data.chunks(5) {
        column = if t[0] > 0 { t[1] } else { column + t[1] };
        line += t[0];
        let text = NAV_GEO.lines().nth(line as usize).unwrap();
        let word = &text[column as usize..(column + t[2]) as usize];
        spelled.push(format!("{word}:{}:{}", legend[t[3] as usize].as_str().unwrap(), t[4]));
    }
    for must in
        ["Point:struct:1", "x:property:1", "len:method:1", "shift:function:1", "by:parameter:0", "Point:struct:0"]
    {
        assert!(spelled.iter().any(|s| s == must), "no {must} in {spelled:?}");
    }

    // Rename: the edited program must check and print what it printed before
    // (`same` below); what cannot be renamed safely is refused.
    let renames: &[(&str, usize, &str, bool)] = &[
        ("t.faster", 2, "quicker", true),
        ("speed: i64", 0, "rate", true),
        ("let speed", 4, "v", true),
        ("shift(p", 0, "move_by", true),
        ("q.x", 2, "left", true),
        ("q.len", 2, "norm", true),
        ("Light {", 0, "Lamp", true),
        ("Green(u8", 0, "Go", true),
        ("T>(", 0, "U", true),
        // Another local, a built-in, a keyword, no identifier, a library.
        ("let speed", 4, "t", false),
        ("n) =>", 0, "say", false),
        ("n) =>", 0, "let", false),
        ("n) =>", 0, "a b", false),
        ("n) =>", 0, "", false),
        ("text.trim", 5, "cut", false),
        ("geo.shift", 0, "map", false),
    ];
    let mut s = Session::new();
    s.open(&main, NAV_MAIN);
    for (needle, skip, name, _) in renames {
        let mut p = position(NAV_MAIN, needle, *skip);
        p["newName"] = json!(name);
        s.request("textDocument/rename", p);
    }
    let got = run(s);
    for ((needle, _, name, fine), r) in renames.iter().zip(&got[1..]) {
        if !fine {
            assert!(r["error"]["message"].is_string() && r["result"].is_null(), "{needle} -> {name}: {r}");
            continue;
        }
        let changes = &r["result"]["changes"];
        let texts =
            [("main.train", renamed(NAV_MAIN, changes, &main)), ("geo.carriage", renamed(NAV_GEO, changes, &geo))];
        let out = work.join(format!("renamed_{name}"));
        std::fs::create_dir_all(&out).unwrap();
        for (file, text) in &texts {
            std::fs::write(out.join(file), text).unwrap();
        }
        assert!(texts.iter().any(|(_, t)| t.contains(name)), "{needle} -> {name}: {r}");
        let exe = out.join(locomotive::exe_name("p"));
        let built = Command::new(env!("CARGO_BIN_EXE_trainc"))
            .arg(out.join("main.train"))
            .arg("-o")
            .arg(&exe)
            .output()
            .unwrap();
        assert!(built.status.success(), "{needle} -> {name}: {}", String::from_utf8_lossy(&built.stderr));
        let printed = String::from_utf8(Command::new(&exe).output().unwrap().stdout).unwrap().replace("\r\n", "\n");
        assert_eq!(printed, "green 3\n5 6 8 5\nexpress\n5\n5\n2\n", "{needle} -> {name}");
    }

    // A method a trait asks for is not renamed on one side only.
    let shape = "trait Shape { fn area(&self) -> i64; }\nstruct Box2 { w: i64 }\nimpl Shape for Box2 { fn area(&self) -> i64 { self.w } }\ndepart { let b = Box2 { w: 2 }; say(b.area()); }\n";
    let single = uri_of(&work.join("shape.train"));
    let mut s = Session::new();
    s.open(&single, shape);
    for needle in ["area(&self) -> i64;", "area(&self) -> i64 {", "area());"] {
        s.request(
            "textDocument/rename",
            json!({"textDocument": {"uri": single}, "position": at(shape, needle, 0), "newName": "size"}),
        );
    }
    for r in &run(s)[1..4] {
        assert!(r["error"]["message"].is_string(), "a trait's method was renamed: {r}");
    }

    // Completion while typing: (text replaced, typed instead, the cursor
    // stands after, labels offered, labels not offered).
    #[allow(clippy::type_complexity)]
    let completions: &[(&str, &str, &str, &[&str], &[&str])] = &[
        ("t.faster(5);", "t.", "    t.", &["speed", "name", "faster"], &["new", "let", "x"]),
        ("t.faster(5);", "t.fa", "    t.fa", &["faster"], &["let"]),
        ("geo.shift(p, speed)", "geo.", "let q = geo.", &["Point", "shift"], &["pick", "let"]),
        ("text.trim(t.name)", "text.", "say(text.", &["trim", "split"], &["pick"]),
        ("Light.Green(3)", "Light.", "= Light.", &["Red", "Green"], &["speed"]),
        ("Train.new(String", "Train.(String", "= Train.", &["new"], &["faster", "speed"]),
        ("text.trim(t.name)", "t.name.", "say(t.name.", &["len", "push_str"], &["trim"]),
        (
            "let speed = t.speed;",
            "let speed = t.speed; let z = sp",
            "let z = sp",
            &["speed", "t", "pick", "geo", "if"],
            &["q", "n"],
        ),
        ("say(pick(i", "sa(pick(i", "{ sa", &["say", "i", "q", "while"], &["n"]),
        ("(first: bool", "(first: b", "(first: b", &["bool", "T", "Train", "String"], &["speed"]),
        // With other lines that do not parse: a wrong one, an unfinished one, both.
        (
            "let speed = t.speed;",
            "let speed = t.speed;\n    let bad = = 3;\n    let z = sp",
            "let z = sp",
            &["speed", "t", "pick"],
            &["q", "bad"],
        ),
        (
            "let speed = t.speed;",
            "let speed = t.speed;\n    t.\n    let bad = 3\n    let z = 1;",
            "    t.",
            &["speed", "faster"],
            &["let"],
        ),
        ("t.faster(5);", "let bad = = 3;\n    let worse = 4\n    t.fa", "    t.fa", &["faster"], &["let"]),
    ];
    let mut s = Session::new();
    s.open(&main, NAV_MAIN);
    for (old, new, cursor, _, _) in completions {
        let text = NAV_MAIN.replacen(old, new, 1);
        s.change(&main, &text);
        s.request("textDocument/completion", position(&text, cursor, cursor.len()));
    }
    let got = run(s);
    for ((_, new, _, offered, not), r) in completions.iter().zip(&got[1..]) {
        let labels: Vec<&str> = r["result"].as_array().unwrap().iter().map(|i| i["label"].as_str().unwrap()).collect();
        assert!(offered.iter().all(|l| labels.contains(l)), "after {new}: {labels:?}");
        assert!(!not.iter().any(|l| labels.contains(l)), "after {new}: {labels:?}");
    }

    // Signature help: the heading, the parameter's text and its index.
    let calls: &[(&str, &str, &str, &str, u64, &str)] = &[
        ("t.faster(5)", "t.faster(", "t.faster(", "fn faster(&mut self, by: i64)", 0, "by: i64"),
        (
            "pick(i > 1, i, speed)",
            "pick(i > 1, )",
            "pick(i > 1, ",
            "fn pick<T>(first: bool, a: T, b: T) -> T",
            1,
            "a: T",
        ),
        (
            "geo.shift(p, speed)",
            "geo.shift(p, )",
            "geo.shift(p, ",
            "fn shift(p: Point, by: i64) -> Point",
            1,
            "by: i64",
        ),
        ("Train.new(String", "Train.new(", "Train.new(", "fn new(name: String) -> Train", 0, "name: String"),
    ];
    let mut s = Session::new();
    s.open(&main, NAV_MAIN);
    for (old, new, cursor, ..) in calls {
        let text = NAV_MAIN.replacen(old, new, 1);
        s.change(&main, &text);
        s.request("textDocument/signatureHelp", position(&text, cursor, cursor.len()));
    }
    s.change(&main, NAV_MAIN);
    s.request("textDocument/signatureHelp", position(NAV_MAIN, "enum Light", 0));
    let got = run(s);
    for ((_, new, _, heading, index, parameter), r) in calls.iter().zip(&got[1..]) {
        let shown = &r["result"]["signatures"][0];
        assert_eq!(shown["label"], *heading, "in {new}: {r}");
        assert_eq!(r["result"]["activeParameter"], json!(index), "in {new}");
        let range = &shown["parameters"][*index as usize]["label"];
        let (from, to) = (range[0].as_u64().unwrap() as usize, range[1].as_u64().unwrap() as usize);
        assert_eq!(&heading[from..to], *parameter, "in {new}");
    }
    assert!(got[calls.len() + 1]["result"].is_null());
    let _ = std::fs::remove_dir_all(work);
}

/// Packages come from `freight.lock`, and a library without a program is
/// checked too. Names a package declares cannot be renamed from outside it.
#[test]
fn packages_and_libraries() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let trainlsp = &server(&clang);
    let work = &std::env::temp_dir().join(format!("trainlsp-packages-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(work);
    let write = |path: &str, text: &str| {
        let path = work.join(path);
        std::fs::create_dir_all(path.parent().unwrap()).unwrap();
        std::fs::write(&path, text).unwrap();
        uri_of(&path)
    };
    let program = "board geo_kit;\ndepart { say(geo_kit.area(2)); }\n";
    write(
        "app/manifest.freight",
        "freight { name: \"app\", version: \"0.1.0\", dependencies { geo-kit { path: \"../kit\" } } }",
    );
    write(
        "app/freight.lock",
        "lock-version = 2\n\n[[package]]\nname = \"geo-kit\"\nversion = \"0.1.0\"\npath = \"../kit\"\nchecksum = \"x\"\n",
    );
    let main = write("app/src/main.train", program);
    write("kit/manifest.freight", "freight { name: \"geo-kit\", version: \"0.1.0\" }");
    let lib = "carriage geo_kit;\nboard deep;\npub fn area(n: i64) -> i64 { n * deep.one() }\n";
    let deep = "carriage deep;\npub fn one() -> i64 { true }\n";
    let lib_uri = write("kit/src/lib.carriage", lib);
    let deep_uri = write("kit/src/deep.carriage", &deep.replace("true", "1"));

    let mut s = Session::new();
    s.open(&main, program);
    s.request("textDocument/definition", json!({"textDocument": {"uri": main}, "position": at(program, "area", 1)}));
    s.request(
        "textDocument/rename",
        json!({"textDocument": {"uri": main}, "position": at(program, "area", 1), "newName": "size"}),
    );
    let (diagnostics, replies) = normalise(&drive(trainlsp, s.finish(), None));
    assert!(diagnostics.iter().all(|(_, list)| *list == json!([])), "{diagnostics:?}");
    let target = replies[1]["result"]["uri"].as_str().unwrap();
    assert!(target.ends_with("/kit/src/lib.carriage"), "{target}");
    assert!(replies[2]["error"]["message"].as_str().unwrap().contains("in a library"), "{}", replies[2]);

    // The library on its own: its carriages are checked, whichever is open.
    let mut s = Session::new();
    s.open(&lib_uri, lib);
    s.open(&deep_uri, deep);
    s.request("textDocument/definition", json!({"textDocument": {"uri": lib_uri}, "position": at(lib, "deep.one", 6)}));
    let (diagnostics, replies) = normalise(&drive(trainlsp, s.finish(), None));
    for (uri, list) in &diagnostics {
        for d in list.as_array().unwrap() {
            assert_eq!((d["code"].as_str(), uri.as_str()), (Some("T0021"), deep_uri.as_str()), "{d}");
        }
    }
    assert!(diagnostics.iter().any(|(_, list)| *list != json!([])), "the edited carriage is wrong");
    assert_eq!(replies[1]["result"]["uri"], deep_uri.as_str());
    let _ = std::fs::remove_dir_all(work);
}
