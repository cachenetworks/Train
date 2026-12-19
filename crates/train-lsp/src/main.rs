//! Signal: the Train language server (LSP over stdio).
//!
//! Supports diagnostics on open/change/save, hover types, go to definition,
//! document symbols and whole-document formatting with Rail. A file inside a
//! project (a directory with `manifest.freight`) is checked through the
//! project's `src/main.train`, with unsaved editor buffers taking precedence
//! over files on disk.
#![forbid(unsafe_code)]
use std::collections::{HashMap, HashSet};
use std::io::{BufRead, Write};
use std::path::{Path, PathBuf};

use serde_json::{json, Value};
use train_diagnostics::{FileId, Severity};

mod position;
use position::{offset_of, position_of};

fn main() {
    locomotive::with_compiler_stack(|| {
        let stdin = std::io::stdin();
        let mut input = stdin.lock();
        let mut server = Server::default();
        while let Some(msg) = read_message(&mut input) {
            for out in server.handle(&msg) {
                write_message(&out);
            }
            if server.exit {
                break;
            }
        }
    });
}

fn read_message(r: &mut impl BufRead) -> Option<Value> {
    let mut len = None;
    loop {
        let mut line = String::new();
        if r.read_line(&mut line).ok()? == 0 {
            return None;
        }
        let line = line.trim_end();
        if line.is_empty() {
            break;
        }
        if let Some(v) = line.strip_prefix("Content-Length:") {
            len = v.trim().parse::<usize>().ok();
        }
    }
    let mut body = vec![0; len?];
    r.read_exact(&mut body).ok()?;
    serde_json::from_slice(&body).ok()
}

fn write_message(v: &Value) {
    let body = v.to_string();
    let mut out = std::io::stdout().lock();
    let _ = write!(out, "Content-Length: {}\r\n\r\n{body}", body.len());
    let _ = out.flush();
}

/// `file://` URI to a path. Handles percent-encoding and Windows drives.
pub fn uri_to_path(uri: &str) -> Option<PathBuf> {
    let rest = uri.strip_prefix("file://")?;
    let mut bytes = Vec::new();
    let b = rest.as_bytes();
    let mut i = 0;
    while i < b.len() {
        if b[i] == b'%' && i + 2 < b.len() {
            let hex = std::str::from_utf8(&b[i + 1..i + 3]).ok()?;
            bytes.push(u8::from_str_radix(hex, 16).ok()?);
            i += 3;
        } else {
            bytes.push(b[i]);
            i += 1;
        }
    }
    let s = String::from_utf8(bytes).ok()?;
    // `/C:/x` on Windows.
    let s = match s.as_bytes() {
        [b'/', d, b':', ..] if d.is_ascii_alphabetic() => s[1..].to_string(),
        _ => s,
    };
    Some(PathBuf::from(s))
}

pub fn path_to_uri(p: &Path) -> String {
    let s = p.to_string_lossy().replace('\\', "/");
    let s = s.strip_prefix("//?/").unwrap_or(&s);
    let mut out = String::from("file://");
    // Keep a Windows drive (`C:`) unencoded: `file:///C:/...`.
    let rest = match s.as_bytes() {
        [d, b':', ..] if d.is_ascii_alphabetic() => {
            out.push('/');
            out.push_str(&s[..2]);
            &s[2..]
        }
        _ => s,
    };
    for c in rest.chars() {
        match c {
            'A'..='Z' | 'a'..='z' | '0'..='9' | '/' | '-' | '_' | '.' | '~' => out.push(c),
            c => {
                let mut buf = [0; 4];
                for byte in c.encode_utf8(&mut buf).bytes() {
                    out.push_str(&format!("%{byte:02X}"));
                }
            }
        }
    }
    out
}

/// Normalise for comparisons (case-insensitive drive letters, separators).
fn key(p: &Path) -> String {
    let s = p.to_string_lossy().replace('\\', "/");
    if cfg!(windows) {
        s.to_lowercase()
    } else {
        s
    }
}

#[derive(Default)]
struct Server {
    docs: HashMap<String, (PathBuf, String)>,
    published: HashSet<String>,
    exit: bool,
    shutdown: bool,
}

/// Project root and entry file for a document.
fn entry_for(path: &Path) -> (PathBuf, Vec<PathBuf>) {
    for dir in path.ancestors().skip(1) {
        if dir.join("manifest.freight").is_file() {
            let entry = dir.join("src/main.train");
            if entry.is_file() {
                return (entry, vec![dir.join("src")]);
            }
        }
    }
    (path.to_path_buf(), Vec::new())
}

impl Server {
    fn handle(&mut self, msg: &Value) -> Vec<Value> {
        let method = msg["method"].as_str().unwrap_or("");
        let id = msg.get("id").cloned();
        let params = &msg["params"];
        let reply = |result: Value| vec![json!({"jsonrpc": "2.0", "id": id.clone(), "result": result})];
        match method {
            "initialize" => reply(json!({
                "capabilities": {
                    "textDocumentSync": 1,
                    "hoverProvider": true,
                    "definitionProvider": true,
                    "documentSymbolProvider": true,
                    "documentFormattingProvider": true,
                },
                "serverInfo": {"name": "signal", "version": locomotive::VERSION},
            })),
            "shutdown" => {
                self.shutdown = true;
                reply(Value::Null)
            }
            "exit" => {
                self.exit = true;
                Vec::new()
            }
            "textDocument/didOpen" => {
                let doc = &params["textDocument"];
                self.open(doc["uri"].as_str().unwrap_or(""), doc["text"].as_str().unwrap_or("").to_string());
                self.diagnose(params["textDocument"]["uri"].as_str().unwrap_or(""))
            }
            "textDocument/didChange" => {
                let uri = params["textDocument"]["uri"].as_str().unwrap_or("");
                if let Some(text) =
                    params["contentChanges"].as_array().and_then(|c| c.last()).and_then(|c| c["text"].as_str())
                {
                    self.open(uri, text.to_string());
                }
                self.diagnose(uri)
            }
            "textDocument/didSave" => self.diagnose(params["textDocument"]["uri"].as_str().unwrap_or("")),
            "textDocument/didClose" => {
                self.docs.remove(params["textDocument"]["uri"].as_str().unwrap_or(""));
                Vec::new()
            }
            "textDocument/hover" => reply(self.hover(params).unwrap_or(Value::Null)),
            "textDocument/definition" => reply(self.definition(params).unwrap_or(Value::Null)),
            "textDocument/documentSymbol" => reply(self.symbols(params).unwrap_or(json!([]))),
            "textDocument/formatting" => reply(self.format(params).unwrap_or(Value::Null)),
            _ if id.is_some() => vec![json!({
                "jsonrpc": "2.0", "id": id, "error": {"code": -32601, "message": format!("unsupported method `{method}`")}
            })],
            _ => Vec::new(),
        }
    }

    fn open(&mut self, uri: &str, text: String) {
        if let Some(path) = uri_to_path(uri) {
            self.docs.insert(uri.to_string(), (path, text));
        }
    }

    /// Check the program containing `path`, with open buffers overriding disk.
    fn program(&self, path: &Path) -> Option<locomotive::Checked> {
        let (entry, extra) = entry_for(path);
        let overlay: HashMap<String, String> = self.docs.values().map(|(p, t)| (key(p), t.clone())).collect();
        let read = |p: &Path| overlay.get(&key(p)).cloned().or_else(|| std::fs::read_to_string(p).ok());
        let text = read(&entry)?;
        Some(locomotive::check_program(&entry, text, &extra, &mut |p| read(p)))
    }

    /// The program containing `uri` and the document's file id in it.
    fn check(&self, uri: &str) -> Option<(locomotive::Checked, FileId)> {
        let (path, _) = self.docs.get(uri)?;
        let checked = self.program(path)?;
        let file = (0..u32::MAX)
            .map(FileId)
            .take_while(|&f| (f.0 as usize) < checked.sources.len())
            .find(|&f| key(&checked.sources.get(f).path) == key(path))?;
        Some((checked, file))
    }

    fn diagnose(&mut self, uri: &str) -> Vec<Value> {
        let Some(checked) = self.docs.get(uri).and_then(|(path, _)| self.program(path)) else { return Vec::new() };
        let mut by_uri: HashMap<String, Vec<Value>> = HashMap::new();
        for f in 0..checked.sources.len() {
            let src = checked.sources.get(FileId(f as u32));
            if src.path.to_string_lossy().starts_with('<') {
                continue;
            }
            by_uri.entry(path_to_uri(&src.path)).or_default();
        }
        for d in &checked.diagnostics {
            let src = checked.sources.get(d.span.file);
            if src.path.to_string_lossy().starts_with('<') {
                continue;
            }
            let mut message = d.message.clone();
            if let Some(h) = &d.help {
                message.push_str(&format!("\nhelp: {h}"));
            }
            by_uri.entry(path_to_uri(&src.path)).or_default().push(json!({
                "range": {
                    "start": position_of(&src.text, d.span.start as usize),
                    "end": position_of(&src.text, d.span.end as usize),
                },
                "severity": if d.severity == Severity::Error { 1 } else { 2 },
                "code": d.code,
                "source": "train",
                "message": message,
            }));
        }
        // Clear files that no longer have diagnostics.
        for old in std::mem::take(&mut self.published) {
            by_uri.entry(old).or_default();
        }
        let mut out = Vec::new();
        for (uri, diagnostics) in by_uri {
            if !diagnostics.is_empty() {
                self.published.insert(uri.clone());
            }
            out.push(json!({
                "jsonrpc": "2.0",
                "method": "textDocument/publishDiagnostics",
                "params": {"uri": uri, "diagnostics": diagnostics},
            }));
        }
        out
    }

    fn at(&self, params: &Value) -> Option<(locomotive::Checked, FileId, u32)> {
        let uri = params["textDocument"]["uri"].as_str()?;
        let (checked, file) = self.check(uri)?;
        let pos = &params["position"];
        let text = &checked.sources.get(file).text;
        let offset = offset_of(text, pos["line"].as_u64()? as usize, pos["character"].as_u64()? as usize);
        Some((checked, file, offset as u32))
    }

    fn range(checked: &locomotive::Checked, span: train_diagnostics::Span) -> Value {
        let text = &checked.sources.get(span.file).text;
        json!({"start": position_of(text, span.start as usize), "end": position_of(text, span.end as usize)})
    }

    fn hover(&self, params: &Value) -> Option<Value> {
        let (checked, file, offset) = self.at(params)?;
        let (span, ty) = checked.type_at(file, offset)?;
        Some(json!({
            "contents": {"kind": "markdown", "value": format!("```train\n{ty}\n```")},
            "range": Self::range(&checked, span),
        }))
    }

    fn definition(&self, params: &Value) -> Option<Value> {
        let (checked, file, offset) = self.at(params)?;
        let span = checked.definition_at(file, offset)?;
        let path = &checked.sources.get(span.file).path;
        if path.to_string_lossy().starts_with('<') {
            return None;
        }
        Some(json!({"uri": path_to_uri(path), "range": Self::range(&checked, span)}))
    }

    fn symbols(&self, params: &Value) -> Option<Value> {
        let uri = params["textDocument"]["uri"].as_str()?;
        let (checked, file) = self.check(uri)?;
        let kind = |k: &str| match k {
            "struct" => 23,
            "enum" => 10,
            "trait" => 11,
            "method" => 6,
            _ => 12,
        };
        let list: Vec<Value> = checked
            .symbols(file)
            .into_iter()
            .map(|s| {
                json!({
                    "name": s.name,
                    "kind": kind(s.kind),
                    "range": Self::range(&checked, s.span),
                    "selectionRange": Self::range(&checked, s.name_span),
                })
            })
            .collect();
        Some(Value::Array(list))
    }

    fn format(&self, params: &Value) -> Option<Value> {
        let (_, text) = self.docs.get(params["textDocument"]["uri"].as_str()?)?;
        let formatted = train_fmt::format(text).ok()?;
        if formatted == *text {
            return Some(json!([]));
        }
        let end = position_of(text, text.len());
        Some(json!([{"range": {"start": {"line": 0, "character": 0}, "end": end}, "newText": formatted}]))
    }
}

#[cfg(test)]
mod tests;
