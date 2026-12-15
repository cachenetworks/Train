//! Locomotive: the Train compiler driver.
//!
//! Runs the pipeline source → tokens → AST → typed AST → object file →
//! linked executable, and renders diagnostics.

use std::path::{Path, PathBuf};
use std::process::Command;

pub use train_codegen::OptLevel;
use train_diagnostics::{render, render_json, Diagnostic, RenderOptions, Severity, SourceMap, Style};

pub const VERSION: &str = env!("CARGO_PKG_VERSION");

/// Stack size for the compiler thread. The parser bounds nesting depth, but
/// recursive passes still need more than the platform default in debug builds.
const COMPILER_STACK: usize = 64 * 1024 * 1024;

/// Run `f` on a thread with a large stack.
pub fn with_compiler_stack<T: Send>(f: impl FnOnce() -> T + Send) -> T {
    std::thread::scope(|s| {
        std::thread::Builder::new()
            .stack_size(COMPILER_STACK)
            .spawn_scoped(s, f)
            .expect("failed to spawn compiler thread")
            .join()
            .unwrap_or_else(|e| std::panic::resume_unwind(e))
    })
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum MessageFormat {
    Human,
    Json,
}

#[derive(Clone, Copy, Debug)]
pub struct ReportOptions {
    pub format: MessageFormat,
    pub style: Style,
    pub color: bool,
}

/// The result of running the frontend over one source file.
pub struct Checked {
    pub sources: SourceMap,
    pub diagnostics: Vec<Diagnostic>,
    program: Option<(train_ast::Program, train_types::TypeInfo)>,
}

impl Checked {
    pub fn error_count(&self) -> usize {
        self.diagnostics.iter().filter(|d| d.severity == Severity::Error).count()
    }

    pub fn warning_count(&self) -> usize {
        self.diagnostics.len() - self.error_count()
    }

    pub fn render(&self, opts: ReportOptions) -> String {
        let mut out = String::new();
        for d in &self.diagnostics {
            match opts.format {
                MessageFormat::Human => {
                    out.push_str(&render(&self.sources, d, RenderOptions { style: opts.style, color: opts.color }));
                    out.push('\n');
                }
                MessageFormat::Json => {
                    out.push_str(&render_json(&self.sources, d));
                    out.push('\n');
                }
            }
        }
        out
    }
}

#[derive(Debug)]
pub enum CompileError {
    /// The source could not be read.
    Io(PathBuf, std::io::Error),
    /// Code generation failed (a compiler bug if the frontend succeeded).
    Codegen(String),
    /// The system linker was missing or failed.
    Link(String),
}

impl std::fmt::Display for CompileError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            CompileError::Io(p, e) => write!(f, "cannot read `{}`: {e}", p.display()),
            CompileError::Codegen(m) => write!(f, "code generation failed: {m}"),
            CompileError::Link(m) => write!(f, "linking failed: {m}"),
        }
    }
}

/// Lex, parse and type-check a single file.
pub fn check_file(path: &Path) -> Result<Checked, CompileError> {
    let text = std::fs::read_to_string(path).map_err(|e| CompileError::Io(path.to_path_buf(), e))?;
    Ok(check_source(path, text))
}

pub fn check_source(path: &Path, text: String) -> Checked {
    let mut sources = SourceMap::new();
    let file = sources.add(path, text);
    let parsed = train_parser::parse_source(file, &sources.get(file).text);
    let mut diagnostics = parsed.diagnostics;
    let has_depart = parsed.program.items.iter().any(|i| matches!(i, train_ast::Item::Depart { .. }));
    if !has_depart && diagnostics.is_empty() {
        let end = sources.get(file).text.len();
        diagnostics.push(
            Diagnostic::error("T0012", "no `depart` block found", train_diagnostics::Span::new(file, end, end))
                .label("the program needs an entry point")
                .help("Add an entry point:\n\ndepart {\n    say(\"All aboard!\");\n}"),
        );
    }
    let mut program = None;
    // Type checking assumes a well-formed tree, so it only runs after a clean parse.
    if diagnostics.is_empty() {
        let (info, mut type_diags) = train_types::check(&parsed.program, parsed.expr_count);
        diagnostics.append(&mut type_diags);
        if diagnostics.is_empty() {
            program = Some((parsed.program, info));
        }
    }
    diagnostics.sort_by_key(|d| (d.span.file.0, d.span.start));
    Checked { sources, diagnostics, program }
}

/// Generate an object file for a successfully checked program.
pub fn emit_object(checked: &Checked, opt: OptLevel) -> Result<Vec<u8>, CompileError> {
    let (program, info) = checked.program.as_ref().expect("emit_object requires a program without errors");
    let locate = |span: train_diagnostics::Span| {
        let f = checked.sources.get(span.file);
        let (l, c) = f.line_col(span.start as usize);
        format!("{}:{l}:{c}", f.path.to_string_lossy().replace('\\', "/"))
    };
    train_codegen::compile_object(program, info, &train_codegen::Options { opt }, &locate)
        .map_err(CompileError::Codegen)
}

/// Name of an executable on the host platform.
pub fn exe_name(stem: &str) -> String {
    format!("{stem}{}", std::env::consts::EXE_SUFFIX)
}

/// Link an object file into a standalone executable using the platform's
/// system linker. `TRAIN_LINKER` overrides the linker program.
pub fn link(object: &Path, output: &Path) -> Result<(), CompileError> {
    let override_linker = std::env::var_os("TRAIN_LINKER");
    let mut cmd = if cfg!(windows) {
        let mut cmd = match &override_linker {
            Some(l) => Command::new(l),
            None => cc::windows_registry::find("x86_64-pc-windows-msvc", "link.exe").ok_or_else(|| {
                CompileError::Link(
                    "could not find the MSVC linker (link.exe). Install \"Visual Studio Build Tools\" \
                     with the \"Desktop development with C++\" workload, or set TRAIN_LINKER."
                        .into(),
                )
            })?,
        };
        cmd.arg("/NOLOGO")
            .arg("/SUBSYSTEM:CONSOLE")
            .arg(format!("/OUT:{}", output.display()))
            .arg(object)
            // Static CRT so the executable has no runtime DLL dependencies.
            .args(["libcmt.lib", "libucrt.lib", "libvcruntime.lib", "kernel32.lib"]);
        cmd
    } else {
        let mut cmd = Command::new(override_linker.unwrap_or_else(|| "cc".into()));
        cmd.arg(object).arg("-o").arg(output);
        cmd
    };
    let out = cmd.output().map_err(|e| CompileError::Link(format!("could not run the linker: {e}")))?;
    if !out.status.success() {
        let mut msg = String::from_utf8_lossy(&out.stdout).into_owned();
        msg.push_str(&String::from_utf8_lossy(&out.stderr));
        return Err(CompileError::Link(msg.trim().to_string()));
    }
    Ok(())
}

/// Compile an already-checked program to an executable at `output`.
/// Intermediate files go in `work_dir`.
pub fn build_executable(checked: &Checked, opt: OptLevel, work_dir: &Path, output: &Path) -> Result<(), CompileError> {
    let object = emit_object(checked, opt)?;
    std::fs::create_dir_all(work_dir).map_err(|e| CompileError::Io(work_dir.to_path_buf(), e))?;
    let stem = output.file_stem().map_or("program".into(), |s| s.to_string_lossy().into_owned());
    let obj_path = work_dir.join(format!("{stem}.{}", if cfg!(windows) { "obj" } else { "o" }));
    std::fs::write(&obj_path, object).map_err(|e| CompileError::Io(obj_path.clone(), e))?;
    if let Some(parent) = output.parent() {
        std::fs::create_dir_all(parent).map_err(|e| CompileError::Io(parent.to_path_buf(), e))?;
    }
    link(&obj_path, output)
}
