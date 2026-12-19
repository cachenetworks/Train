//! Diagnostics engine for the Train compiler (Locomotive).
//!
//! Owns source files, byte-offset spans, stable diagnostic codes, and the
//! renderers for human-readable (themed or professional, colour or plain)
//! and machine-readable (JSON) output.
#![forbid(unsafe_code)]

use std::fmt::Write as _;
use std::path::{Path, PathBuf};

/// Identifies a file within a [`SourceMap`].
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct FileId(pub u32);

/// A half-open byte range `[start, end)` within a single source file.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct Span {
    pub file: FileId,
    pub start: u32,
    pub end: u32,
}

impl Span {
    pub fn new(file: FileId, start: usize, end: usize) -> Span {
        Span { file, start: start as u32, end: end as u32 }
    }

    /// The smallest span covering both `self` and `other`.
    pub fn to(self, other: Span) -> Span {
        Span { file: self.file, start: self.start.min(other.start), end: self.end.max(other.end) }
    }
}

pub struct SourceFile {
    pub path: PathBuf,
    pub text: String,
    line_starts: Vec<usize>,
}

impl SourceFile {
    /// 1-based (line, column) for a byte offset. Columns count characters.
    pub fn line_col(&self, offset: usize) -> (usize, usize) {
        let line = match self.line_starts.binary_search(&offset) {
            Ok(l) => l,
            Err(l) => l - 1,
        };
        let start = self.line_starts[line];
        let col = self.text[start..offset.min(self.text.len())].chars().count();
        (line + 1, col + 1)
    }

    /// Text of a 1-based line, without its line terminator.
    pub fn line_text(&self, line: usize) -> &str {
        let start = self.line_starts[line - 1];
        let end = self.line_starts.get(line).copied().unwrap_or(self.text.len());
        self.text[start..end].trim_end_matches(['\n', '\r'])
    }

    pub fn line_count(&self) -> usize {
        self.line_starts.len()
    }
}

#[derive(Default)]
pub struct SourceMap {
    files: Vec<SourceFile>,
}

impl SourceMap {
    pub fn new() -> SourceMap {
        SourceMap::default()
    }

    pub fn add(&mut self, path: impl Into<PathBuf>, text: String) -> FileId {
        let mut line_starts = vec![0];
        line_starts.extend(text.match_indices('\n').map(|(i, _)| i + 1));
        self.files.push(SourceFile { path: path.into(), text, line_starts });
        FileId(self.files.len() as u32 - 1)
    }

    pub fn len(&self) -> usize {
        self.files.len()
    }

    pub fn is_empty(&self) -> bool {
        self.files.is_empty()
    }

    pub fn get(&self, id: FileId) -> &SourceFile {
        &self.files[id.0 as usize]
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Severity {
    Error,
    Warning,
}

#[derive(Clone, Debug)]
pub struct Diagnostic {
    pub severity: Severity,
    /// Stable code such as `T0042`. See `docs/diagnostics/CODES.md`.
    pub code: &'static str,
    pub message: String,
    pub span: Span,
    pub label: String,
    pub notes: Vec<String>,
    pub help: Option<String>,
}

impl Diagnostic {
    pub fn error(code: &'static str, message: impl Into<String>, span: Span) -> Diagnostic {
        Diagnostic {
            severity: Severity::Error,
            code,
            message: message.into(),
            span,
            label: String::new(),
            notes: Vec::new(),
            help: None,
        }
    }

    pub fn warning(code: &'static str, message: impl Into<String>, span: Span) -> Diagnostic {
        Diagnostic { severity: Severity::Warning, ..Diagnostic::error(code, message, span) }
    }

    pub fn label(mut self, label: impl Into<String>) -> Self {
        self.label = label.into();
        self
    }

    pub fn note(mut self, note: impl Into<String>) -> Self {
        self.notes.push(note.into());
        self
    }

    pub fn help(mut self, help: impl Into<String>) -> Self {
        self.help = Some(help.into());
        self
    }
}

/// How human-readable diagnostics are presented.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Style {
    /// Railway-themed headings ("DERAILED", "Suggested repair").
    Themed,
    /// Plain conventional headings ("error", "help") for enterprise logs.
    Professional,
}

#[derive(Clone, Copy, Debug)]
pub struct RenderOptions {
    pub style: Style,
    pub color: bool,
}

const RED: &str = "\x1b[1;31m";
const YELLOW: &str = "\x1b[1;33m";
const BLUE: &str = "\x1b[1;34m";
const BOLD: &str = "\x1b[1m";
const RESET: &str = "\x1b[0m";

fn paint(on: bool, color: &str, text: &str) -> String {
    if on {
        format!("{color}{text}{RESET}")
    } else {
        text.to_string()
    }
}

/// Render one diagnostic as human-readable text.
pub fn render(sm: &SourceMap, d: &Diagnostic, opts: RenderOptions) -> String {
    let file = sm.get(d.span.file);
    let (line, col) = file.line_col(d.span.start as usize);
    let (end_line, end_col) = file.line_col(d.span.end as usize);
    let c = opts.color;
    let sev_color = if d.severity == Severity::Error { RED } else { YELLOW };
    let heading = match (opts.style, d.severity) {
        (Style::Themed, Severity::Error) => "DERAILED",
        (Style::Themed, Severity::Warning) => "CAUTION",
        (Style::Professional, Severity::Error) => "error",
        (Style::Professional, Severity::Warning) => "warning",
    };

    let mut out = String::new();
    let _ =
        writeln!(out, "{} {}", paint(c, sev_color, &format!("{heading} [{}]:", d.code)), paint(c, BOLD, &d.message));
    let gutter = line.to_string().len().max(2);
    let pad = " ".repeat(gutter);
    let _ = writeln!(out, "{pad}{} {}:{line}:{col}", paint(c, BLUE, "-->"), display_path(&file.path));

    // Up to two lines of leading context.
    for l in line.saturating_sub(2).max(1)..line {
        let _ = writeln!(out, "{} {}", paint(c, BLUE, &format!("{l:>gutter$} |")), file.line_text(l));
    }
    let text = file.line_text(line);
    let _ = writeln!(out, "{} {}", paint(c, BLUE, &format!("{line:>gutter$} |")), text);
    let width = if end_line == line {
        end_col.saturating_sub(col).max(1)
    } else {
        text.chars().count().saturating_sub(col - 1).max(1)
    };
    let carets = format!("{}{}", " ".repeat(col - 1), "^".repeat(width));
    let _ = writeln!(out, "{pad} {} {}", paint(c, BLUE, "|"), paint(c, sev_color, &carets));
    if !d.label.is_empty() {
        let _ = writeln!(out, "{pad} {} {}{}", paint(c, BLUE, "|"), " ".repeat(col - 1), paint(c, sev_color, &d.label));
    }
    for note in &d.notes {
        let _ = writeln!(out, "{pad} = note: {note}");
    }
    if let Some(help) = &d.help {
        match opts.style {
            Style::Themed => {
                let _ = writeln!(out, "\n{}\n", paint(c, BOLD, "Suggested repair:"));
                for l in help.lines() {
                    let _ = writeln!(out, "    {l}");
                }
            }
            Style::Professional => {
                let _ = writeln!(out, "{pad} = help: {help}");
            }
        }
    }
    out
}

/// Render a diagnostic as a single-line JSON object.
pub fn render_json(sm: &SourceMap, d: &Diagnostic) -> String {
    let file = sm.get(d.span.file);
    let (line, col) = file.line_col(d.span.start as usize);
    let (end_line, end_col) = file.line_col(d.span.end as usize);
    serde_json::json!({
        "severity": match d.severity { Severity::Error => "error", Severity::Warning => "warning" },
        "code": d.code,
        "message": d.message,
        "file": display_path(&file.path),
        "span": { "start": d.span.start, "end": d.span.end },
        "line": line, "column": col, "end_line": end_line, "end_column": end_col,
        "label": d.label,
        "notes": d.notes,
        "help": d.help,
    })
    .to_string()
}

fn display_path(p: &Path) -> String {
    p.to_string_lossy().replace('\\', "/")
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn line_col_is_one_based_and_counts_chars() {
        let mut sm = SourceMap::new();
        let id = sm.add("a.train", "ab\ncé d\n".to_string());
        let f = sm.get(id);
        assert_eq!(f.line_col(0), (1, 1));
        assert_eq!(f.line_col(3), (2, 1));
        assert_eq!(f.line_col(7), (2, 4)); // 'd' follows the 2-byte 'é' and a space
        assert_eq!(f.line_text(2), "cé d");
    }

    #[test]
    fn renders_themed_error_with_snippet() {
        let mut sm = SourceMap::new();
        let id = sm.add("src/main.train", "depart {\n    say(cargo);\n}\n".to_string());
        let d = Diagnostic::error("T0042", "Use after ownership transfer", Span::new(id, 17, 22))
            .label("Cargo ownership was transferred.")
            .help("Borrow the value instead.");
        let out = render(&sm, &d, RenderOptions { style: Style::Themed, color: false });
        assert!(out.starts_with("DERAILED [T0042]: Use after ownership transfer"));
        assert!(out.contains("--> src/main.train:2:9"));
        assert!(out.contains("        ^^^^^"));
        assert!(out.contains("Suggested repair:"));
    }

    #[test]
    fn renders_json() {
        let mut sm = SourceMap::new();
        let id = sm.add("m.train", "x".to_string());
        let d = Diagnostic::error("T0001", "bad", Span::new(id, 0, 1));
        let v: serde_json::Value = serde_json::from_str(&render_json(&sm, &d)).unwrap();
        assert_eq!(v["code"], "T0001");
        assert_eq!(v["line"], 1);
    }
}
