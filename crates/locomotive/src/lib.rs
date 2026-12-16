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
    program: Option<(Vec<train_ast::Module>, train_types::TypeInfo)>,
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
/// Lex, parse and type-check a program starting from its entry file.
/// Boarded modules are looked up next to the file that boards them.
pub fn check_file(path: &Path) -> Result<Checked, CompileError> {
    check_file_with(path, &[])
}

/// Like [`check_file`], also searching `extra_dirs` (in order) for boarded
/// modules that are not found next to the boarding file.
pub fn check_file_with(path: &Path, extra_dirs: &[PathBuf]) -> Result<Checked, CompileError> {
    let text = std::fs::read_to_string(path).map_err(|e| CompileError::Io(path.to_path_buf(), e))?;
    Ok(check_program(path, text, extra_dirs, &mut |p| std::fs::read_to_string(p).ok()))
}

/// Check a single source file. Any `board` must resolve through the filesystem.
pub fn check_source(path: &Path, text: String) -> Checked {
    check_program(path, text, &[], &mut |p| std::fs::read_to_string(p).ok())
}

/// Upper bound on modules in one program, protecting against runaway inputs.
const MAX_MODULES: usize = 4096;

/// Core of module loading, with file access abstracted for testing.
pub fn check_program(
    entry: &Path,
    text: String,
    extra_dirs: &[PathBuf],
    read: &mut dyn FnMut(&Path) -> Option<String>,
) -> Checked {
    use train_ast::{Item, Module};
    use train_diagnostics::Span;

    let mut sources = SourceMap::new();
    let mut diagnostics = Vec::new();
    let mut modules: Vec<Module> = Vec::new();
    let mut next_id = 0;
    // (module name, path of the file that defines it)
    let mut pending: Vec<(String, PathBuf, Option<Span>)> =
        vec![(train_types::ENTRY_MODULE.to_string(), entry.to_path_buf(), None)];
    let mut entry_text = Some(text);
    let root = entry.parent().map(Path::to_path_buf).unwrap_or_default();

    while let Some((name, path, boarded_at)) = pending.pop() {
        let text = match entry_text.take() {
            Some(t) => t,
            None => match read(&path) {
                Some(t) => t,
                None => {
                    // Callers only queue paths they found, so this is a read error.
                    let span = boarded_at.expect("entry text is provided");
                    diagnostics.push(
                        Diagnostic::error("T0032", format!("cannot read carriage `{name}`"), span)
                            .note(format!("tried `{}`", path.display())),
                    );
                    continue;
                }
            },
        };
        let file = sources.add(&path, text);
        let parsed = train_parser::parse_source_from(file, &sources.get(file).text, next_id);
        next_id = parsed.expr_count;
        diagnostics.extend(parsed.diagnostics);
        let items = parsed.program.items;
        let is_entry = boarded_at.is_none();

        // Validate the `carriage` declaration.
        let carriages: Vec<(&String, Span)> = items
            .iter()
            .filter_map(|i| match i {
                Item::Carriage { name, span } => Some((name, *span)),
                _ => None,
            })
            .collect();
        if is_entry {
            for (_, span) in &carriages {
                diagnostics.push(
                    Diagnostic::error("T0034", "`carriage` declarations belong in `.carriage` files", *span)
                        .label("not allowed in the entry file")
                        .help("Remove this line; the entry file is the program's main module."),
                );
            }
        } else {
            match carriages.first() {
                None => {
                    let end = sources.get(file).text.len().min(1);
                    diagnostics.push(
                        Diagnostic::error(
                            "T0034",
                            format!("missing `carriage {name};` declaration"),
                            Span::new(file, 0, end),
                        )
                        .label("expected at the top of the file")
                        .help(format!("Start the file with:\n\ncarriage {name};")),
                    );
                }
                Some((declared, span)) if **declared != name => {
                    diagnostics.push(
                        Diagnostic::error(
                            "T0034",
                            format!("carriage name `{declared}` does not match its file name `{name}.carriage`"),
                            *span,
                        )
                        .help(format!("Rename the declaration to `carriage {name};` or rename the file.")),
                    );
                }
                Some(_) if !matches!(items.first(), Some(Item::Carriage { .. })) => {
                    diagnostics.push(
                        Diagnostic::error("T0034", "`carriage` must be the first item in the file", carriages[0].1)
                            .label("move this to the top"),
                    );
                }
                _ => {}
            }
            for (_, span) in carriages.iter().skip(1) {
                diagnostics.push(Diagnostic::error("T0034", "duplicate `carriage` declaration", *span));
            }
        }

        // Queue boarded modules.
        let dir = path.parent().map(Path::to_path_buf).unwrap_or_default();
        // Modules are referred to by the last segment of their path.
        let mut boarded_here: Vec<&str> = Vec::new();
        for item in &items {
            let Item::Board { name: target, span } = item else { continue };
            let alias = target.rsplit('.').next().unwrap_or(target);
            if boarded_here.contains(&alias) {
                diagnostics.push(
                    Diagnostic::error("T0025", format!("a module named `{alias}` is boarded more than once"), *span)
                        .label("duplicate import"),
                );
                continue;
            }
            boarded_here.push(alias);
            if target == train_types::ENTRY_MODULE {
                diagnostics.push(
                    Diagnostic::error("T0032", "the entry module cannot be boarded", *span)
                        .help("Move shared functions into a `.carriage` file and board that instead."),
                );
                continue;
            }
            if *target == name
                || modules.iter().any(|m| m.name == *target)
                || pending.iter().any(|(n, _, _)| n == target)
            {
                continue; // already loaded or queued; cycles are fine
            }
            // `engine.boiler` lives in `engine/boiler.carriage`, looked up next to the
            // boarding file, then next to the entry file, then in `extra_dirs`.
            let file_name = format!("{}.carriage", target.replace('.', "/"));
            let mut candidates: Vec<PathBuf> = Vec::new();
            for c in std::iter::once(dir.join(&file_name))
                .chain(std::iter::once(root.join(&file_name)))
                .chain(extra_dirs.iter().map(|d| d.join(&file_name)))
            {
                if !candidates.contains(&c) {
                    candidates.push(c);
                }
            }
            match candidates.iter().find(|c| c.is_file()) {
                Some(found) => pending.push((target.clone(), found.clone(), Some(*span))),
                None => {
                    let tried: Vec<String> = candidates.iter().map(|c| c.display().to_string()).collect();
                    diagnostics.push(
                        Diagnostic::error("T0032", format!("cannot find carriage `{target}`"), *span)
                            .label("no such module")
                            .note(format!("looked for: {}", tried.join(", ")))
                            .help(format!(
                                "Create `{file_name}` next to this file, starting with `carriage {target};`."
                            )),
                    );
                }
            }
        }

        if is_entry
            && !items.iter().any(|i| matches!(i, Item::Depart { .. }))
            && !diagnostics.iter().any(|d| d.span.file == file)
        {
            let end = sources.get(file).text.len();
            diagnostics.push(
                Diagnostic::error("T0012", "no `depart` block found", Span::new(file, end, end))
                    .label("the program needs an entry point")
                    .help("Add an entry point:\n\ndepart {\n    say(\"All aboard!\");\n}"),
            );
        }
        modules.push(Module { name, file, items });
        if modules.len() + pending.len() > MAX_MODULES {
            diagnostics.push(
                Diagnostic::error("T0006", "too many modules", boarded_at.unwrap_or(Span::new(file, 0, 0)))
                    .note(format!("the limit is {MAX_MODULES}")),
            );
            break;
        }
    }

    let mut program = None;
    // Type checking assumes well-formed trees, so it only runs after clean parses.
    if diagnostics.is_empty() {
        let (info, type_diags) = train_types::check_modules(&modules, next_id);
        diagnostics.extend(type_diags);
        if diagnostics.is_empty() {
            program = Some((modules, info));
        }
    }
    diagnostics.sort_by_key(|d| (d.span.file.0, d.span.start));
    Checked { sources, diagnostics, program }
}

/// Build and validate TIR for a successfully checked program.
pub fn build_tir(checked: &Checked) -> Result<train_tir::Program, CompileError> {
    let (program, info) = checked.program.as_ref().expect("build_tir requires a program without errors");
    let locate = |span: train_diagnostics::Span| {
        let f = checked.sources.get(span.file);
        let (l, c) = f.line_col(span.start as usize);
        (f.path.to_string_lossy().replace('\\', "/"), l as u32, c as u32)
    };
    let tir = train_tir::build_program(program, info, &locate);
    train_tir::validate(&tir, info).map_err(CompileError::Codegen)?;
    Ok(tir)
}

/// Generate an object file for a successfully checked program.
pub fn emit_object(checked: &Checked, opt: OptLevel) -> Result<Vec<u8>, CompileError> {
    emit_object_for(checked, opt, None)
}

/// Generate an object file for `target` (a triple from
/// [`train_codegen::SUPPORTED_TARGETS`]), or for the host when `None`.
pub fn emit_object_for(checked: &Checked, opt: OptLevel, target: Option<&str>) -> Result<Vec<u8>, CompileError> {
    emit_object_with(checked, opt, target, false)
}

/// [`emit_object_for`], optionally with DWARF debug info.
pub fn emit_object_with(
    checked: &Checked,
    opt: OptLevel,
    target: Option<&str>,
    debug_info: bool,
) -> Result<Vec<u8>, CompileError> {
    emit_object_backend(checked, opt, target, debug_info, train_codegen::Backend::default())
}

/// [`emit_object_with`] using a specific code generation backend.
pub fn emit_object_backend(
    checked: &Checked,
    opt: OptLevel,
    target: Option<&str>,
    debug_info: bool,
    backend: train_codegen::Backend,
) -> Result<Vec<u8>, CompileError> {
    let (program, info) = checked.program.as_ref().expect("emit_object requires a program without errors");
    let locate = |span: train_diagnostics::Span| {
        let f = checked.sources.get(span.file);
        let (l, c) = f.line_col(span.start as usize);
        (f.path.to_string_lossy().replace('\\', "/"), l as u32, c as u32)
    };
    let options = train_codegen::Options { opt, backend, debug_info, target: target.map(str::to_string) };
    train_codegen::compile_object(program, info, &options, &locate).map_err(CompileError::Codegen)
}

/// Name of an executable on the host platform.
pub fn exe_name(stem: &str) -> String {
    format!("{stem}{}", std::env::consts::EXE_SUFFIX)
}

/// Link an object file into a standalone executable using the platform's
/// system linker. `TRAIN_LINKER` overrides the linker program.
pub fn link(object: &Path, output: &Path) -> Result<(), CompileError> {
    link_for(object, output, None)
}

/// Link for `target`. A foreign target needs `TRAIN_LINKER`: an MSVC-style
/// linker for Windows targets, a `cc`-style driver otherwise.
pub fn link_for(object: &Path, output: &Path, target: Option<&str>) -> Result<(), CompileError> {
    let override_linker = std::env::var_os("TRAIN_LINKER");
    if target.is_some() && override_linker.is_none() {
        return Err(CompileError::Link(
            "cross-linking needs a linker for the target: set TRAIN_LINKER, or emit an object file with              `--emit obj` and link it on the target"
                .into(),
        ));
    }
    let windows = target.map_or(cfg!(windows), train_codegen::is_windows_target);
    let mut cmd = if windows {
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
    build_executable_for(checked, opt, None, work_dir, output)
}

/// [`build_executable`] for a target triple (`None` for the host).
pub fn build_executable_for(
    checked: &Checked,
    opt: OptLevel,
    target: Option<&str>,
    work_dir: &Path,
    output: &Path,
) -> Result<(), CompileError> {
    build_executable_with(checked, opt, target, false, work_dir, output)
}

/// [`build_executable_for`], optionally with DWARF debug info.
pub fn build_executable_with(
    checked: &Checked,
    opt: OptLevel,
    target: Option<&str>,
    debug_info: bool,
    work_dir: &Path,
    output: &Path,
) -> Result<(), CompileError> {
    build_executable_backend(checked, opt, target, debug_info, train_codegen::Backend::default(), work_dir, output)
}

/// [`build_executable_with`] using a specific code generation backend.
pub fn build_executable_backend(
    checked: &Checked,
    opt: OptLevel,
    target: Option<&str>,
    debug_info: bool,
    backend: train_codegen::Backend,
    work_dir: &Path,
    output: &Path,
) -> Result<(), CompileError> {
    let object = emit_object_backend(checked, opt, target, debug_info, backend)?;
    std::fs::create_dir_all(work_dir).map_err(|e| CompileError::Io(work_dir.to_path_buf(), e))?;
    let stem = output.file_stem().map_or("program".into(), |s| s.to_string_lossy().into_owned());
    let windows = target.map_or(cfg!(windows), train_codegen::is_windows_target);
    let obj_path = work_dir.join(format!("{stem}.{}", if windows { "obj" } else { "o" }));
    std::fs::write(&obj_path, object).map_err(|e| CompileError::Io(obj_path.clone(), e))?;
    if let Some(parent) = output.parent() {
        std::fs::create_dir_all(parent).map_err(|e| CompileError::Io(parent.to_path_buf(), e))?;
    }
    link_for(&obj_path, output, target)
}
