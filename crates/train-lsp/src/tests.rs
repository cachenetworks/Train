use super::*;

#[test]
fn uris_round_trip() {
    let p = uri_to_path("file:///d%3A/Projects/My%20App/src/main.train").unwrap();
    assert_eq!(p, PathBuf::from("d:/Projects/My App/src/main.train"));
    assert_eq!(path_to_uri(&p), "file:///d:/Projects/My%20App/src/main.train");
    assert_eq!(path_to_uri(Path::new("/home/a b/x.train")), "file:///home/a%20b/x.train");
    assert_eq!(uri_to_path("file:///home/a%20b/x.train").unwrap(), PathBuf::from("/home/a b/x.train"));
}

#[test]
fn positions_use_utf16_columns() {
    let text = "a\n😀b\nc";
    assert_eq!(position_of(text, text.find('b').unwrap()), json!({"line": 1, "character": 2}));
    assert_eq!(offset_of(text, 1, 2), text.find('b').unwrap());
    assert_eq!(offset_of(text, 9, 0), text.len());
}

fn request(id: u64, method: &str, params: Value) -> Value {
    json!({"jsonrpc": "2.0", "id": id, "method": method, "params": params})
}

#[test]
fn session_diagnoses_hovers_and_formats() {
    let dir = std::env::temp_dir().join(format!("signal test {}", std::process::id()));
    std::fs::create_dir_all(dir.join("src")).unwrap();
    std::fs::write(dir.join("manifest.freight"), "freight { name: \"s\", version: \"0.1.0\" }").unwrap();
    let main = dir.join("src/main.train");
    std::fs::write(&main, "depart {}\n").unwrap();
    let uri = path_to_uri(&main);
    let mut s = Server::default();
    assert!(s.handle(&request(1, "initialize", json!({})))[0]["result"]["capabilities"]["hoverProvider"] == true);

    // An unsaved buffer with a type error.
    let open = json!({"method": "textDocument/didOpen", "params": {"textDocument": {"uri": uri, "text": "depart { let x: i32 = true; }"}}});
    let out = s.handle(&open);
    let diags = &out.iter().find(|m| m["params"]["uri"] == uri).unwrap()["params"]["diagnostics"];
    assert_eq!(diags[0]["code"], "T0021");
    assert_eq!(diags[0]["range"]["start"], json!({"line": 0, "character": 22}));

    // Fixing it clears the diagnostics.
    let text = "fn half(x: f64) -> f64 { x / 2.0 }\ndepart {   say(half(3.0)); }";
    let change = json!({"method": "textDocument/didChange", "params": {"textDocument": {"uri": uri}, "contentChanges": [{"text": text}]}});
    let out = s.handle(&change);
    assert_eq!(out.iter().find(|m| m["params"]["uri"] == uri).unwrap()["params"]["diagnostics"], json!([]));

    let at = |line: u64, character: u64| json!({"textDocument": {"uri": uri}, "position": {"line": line, "character": character}});
    let hover = s.handle(&request(2, "textDocument/hover", at(1, 15)));
    assert_eq!(hover[0]["result"]["contents"]["value"], "```train\nf64\n```");
    let def = s.handle(&request(3, "textDocument/definition", at(1, 15)));
    assert_eq!(def[0]["result"]["range"]["start"], json!({"line": 0, "character": 3}));
    let symbols = s.handle(&request(4, "textDocument/documentSymbol", json!({"textDocument": {"uri": uri}})));
    assert_eq!(symbols[0]["result"][0]["name"], "half");
    let edits = s.handle(&request(5, "textDocument/formatting", json!({"textDocument": {"uri": uri}})));
    assert_eq!(edits[0]["result"][0]["newText"], "fn half(x: f64) -> f64 { x / 2.0 }\ndepart { say(half(3.0)); }\n");

    let unknown = s.handle(&request(6, "workspace/symbol", json!({})));
    assert_eq!(unknown[0]["error"]["code"], -32601);
    s.handle(&request(7, "shutdown", Value::Null));
    s.handle(&json!({"method": "exit"}));
    assert!(s.exit);
    std::fs::remove_dir_all(dir).unwrap();
}

#[test]
fn reads_framed_messages() {
    let body = r#"{"jsonrpc":"2.0","id":1,"method":"initialize"}"#;
    let raw = format!("Content-Length: {}\r\nContent-Type: application/vscode-jsonrpc\r\n\r\n{body}", body.len());
    let mut r = std::io::Cursor::new(raw.into_bytes());
    assert_eq!(read_message(&mut r).unwrap()["method"], "initialize");
    assert!(read_message(&mut r).is_none());
}
