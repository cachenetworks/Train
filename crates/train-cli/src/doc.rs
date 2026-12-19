//! Manual: HTML documentation for a project's modules.
//!
//! Each module gets a page listing its public items (every item for the
//! entry module) with the signature taken from the source text and the `///`
//! comment lines directly above it.
use std::path::Path;

use train_ast::{Item, Module};

pub struct Entry {
    pub kind: &'static str,
    pub name: String,
    pub signature: String,
    pub doc: String,
}

pub struct Page {
    pub module: String,
    pub doc: String,
    pub entries: Vec<Entry>,
}

/// `///` lines immediately above byte offset `at`, without the markers.
fn doc_above(text: &str, at: usize) -> String {
    // Drop the item's own indentation, then read whole lines upwards.
    let before = text[..at].trim_end_matches([' ', '\t']);
    let Some(before) = before.strip_suffix('\n') else { return String::new() };
    let mut lines: Vec<&str> = Vec::new();
    for line in before.lines().rev() {
        match line.trim_start().strip_prefix("///") {
            Some(rest) => lines.push(rest.strip_prefix(' ').unwrap_or(rest)),
            None => break,
        }
    }
    lines.reverse();
    lines.join("\n")
}

/// `//!` lines at the top of a module.
fn module_doc(text: &str) -> String {
    let lines: Vec<&str> = text
        .lines()
        .map_while(|l| l.trim_start().strip_prefix("//!"))
        .map(|rest| rest.strip_prefix(' ').unwrap_or(rest))
        .collect();
    lines.join("\n")
}

fn slice(text: &str, start: u32, end: u32) -> String {
    let s = text.get(start as usize..end as usize).unwrap_or("");
    s.split_whitespace().collect::<Vec<_>>().join(" ")
}

pub fn page(m: &Module, text: &str, entry: bool) -> Page {
    let mut entries = Vec::new();
    let mut push = |kind, name: &str, start: u32, signature: String| {
        entries.push(Entry { kind, name: name.to_string(), signature, doc: doc_above(text, start as usize) });
    };
    for item in &m.items {
        match item {
            Item::Fn(f) if f.public || entry => {
                push("fn", &f.name, f.span.start, slice(text, f.span.start, f.body.span.start).trim_end().to_string())
            }
            Item::Struct(s) if s.public || entry => {
                push("struct", &s.name, s.span.start, text_block(text, s.span.start, s.span.end))
            }
            Item::Enum(e) if e.public || entry => {
                push("enum", &e.name, e.span.start, text_block(text, e.span.start, e.span.end))
            }
            Item::Trait(t) if t.public || entry => {
                let sigs: Vec<String> = t
                    .methods
                    .iter()
                    .map(|f| {
                        format!(
                            "    {};",
                            slice(text, f.span.start, f.body.span.start).trim_end_matches(';').trim_end()
                        )
                    })
                    .collect();
                let head = slice(text, t.span.start, t.name_span.end);
                push("trait", &t.name, t.span.start, format!("{head} {{\n{}\n}}", sigs.join("\n")))
            }
            _ => {}
        }
    }
    Page { module: m.name.clone(), doc: module_doc(text), entries }
}

/// Source text of a declaration with `//` comments removed.
fn text_block(text: &str, start: u32, end: u32) -> String {
    let raw = text.get(start as usize..end as usize).unwrap_or("");
    raw.lines()
        .map(|l| l.split("//").next().unwrap_or("").trim_end())
        .filter(|l| !l.trim().is_empty())
        .collect::<Vec<_>>()
        .join("\n")
}

fn esc(s: &str) -> String {
    s.replace('&', "&amp;").replace('<', "&lt;").replace('>', "&gt;").replace('"', "&quot;")
}

const STYLE: &str = ":root{--bg:#fbfaf7;--fg:#1d1c1a;--muted:#6b6760;--code:#f0eee8;--accent:#8a3b12}\
@media (prefers-color-scheme:dark){:root{--bg:#161514;--fg:#ecebe8;--muted:#a19d96;--code:#23211f;--accent:#e58a5a}}\
body{background:var(--bg);color:var(--fg);font:16px/1.55 system-ui,sans-serif;max-width:52rem;margin:0 auto;padding:2rem 1rem}\
a{color:var(--accent)}pre{background:var(--code);padding:.75rem 1rem;border-radius:6px;overflow-x:auto}\
h2{margin-top:2.2rem;font-size:1.1rem}.kind{color:var(--muted);font-weight:normal}p.doc{white-space:pre-wrap}";

fn html(title: &str, body: &str) -> String {
    format!(
        "<!doctype html>\n<html lang=\"en\"><head><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">\
<title>{}</title><style>{STYLE}</style></head><body>\n{body}</body></html>\n",
        esc(title)
    )
}

fn file_name(module: &str) -> String {
    format!("{}.html", module.replace('.', "-"))
}

/// Write `index.html` and one page per module into `out`.
pub fn write(project: &str, pages: &[Page], out: &Path) -> std::io::Result<()> {
    std::fs::create_dir_all(out)?;
    let mut index = format!("<h1>{}</h1>\n<ul>\n", esc(project));
    for p in pages {
        index.push_str(&format!(
            "<li><a href=\"{}\">{}</a> <span class=\"kind\">({} item{})</span></li>\n",
            file_name(&p.module),
            esc(&p.module),
            p.entries.len(),
            if p.entries.len() == 1 { "" } else { "s" }
        ));
        let mut body = format!("<p><a href=\"index.html\">{}</a></p>\n<h1>{}</h1>\n", esc(project), esc(&p.module));
        if !p.doc.is_empty() {
            body.push_str(&format!("<p class=\"doc\">{}</p>\n", esc(&p.doc)));
        }
        for e in &p.entries {
            body.push_str(&format!(
                "<h2 id=\"{kind}.{name}\"><span class=\"kind\">{kind}</span> {name}</h2>\n<pre><code>{sig}</code></pre>\n",
                kind = e.kind,
                name = esc(&e.name),
                sig = esc(&e.signature)
            ));
            if !e.doc.is_empty() {
                body.push_str(&format!("<p class=\"doc\">{}</p>\n", esc(&e.doc)));
            }
        }
        std::fs::write(out.join(file_name(&p.module)), html(&format!("{} — {project}", p.module), &body))?;
    }
    index.push_str("</ul>\n");
    std::fs::write(out.join("index.html"), html(project, &index))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn doc_comments_attach_to_the_next_item() {
        let text =
            "//! Module docs.\n\n/// Adds.\n/// Twice.\npub fn add(a: i64) -> i64 { a }\n// plain\nfn hidden() {}\n";
        let at = text.find("pub fn").unwrap();
        assert_eq!(doc_above(text, at), "Adds.\nTwice.");
        assert_eq!(doc_above(text, text.find("fn hidden").unwrap()), "");
        assert_eq!(module_doc(text), "Module docs.");
    }

    #[test]
    fn escapes_html() {
        assert_eq!(esc("Vec<i64> & \"x\""), "Vec&lt;i64&gt; &amp; &quot;x&quot;");
    }
}
