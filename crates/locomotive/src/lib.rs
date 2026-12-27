//! Locomotive: the Train compiler driver.
//!
//! Runs the pipeline source → tokens → AST → typed AST → object file →
//! linked executable, and renders diagnostics.
#![forbid(unsafe_code)]

use std::path::{Path, PathBuf};
use std::process::Command;

pub use train_codegen::OptLevel;
use train_diagnostics::{render, render_json, Diagnostic, RenderOptions, Severity, SourceMap, Style};
pub use train_lint::{Fix, Lint};
pub use train_types::ENTRY_MODULE;

pub mod ide;
mod libs;
pub use libs::{
    check_manifest, host_platform, library_options, list_modules, locate, parse_manifest, platform_of_target,
    platform_variant, set_library_options, version_matches, Library, LibraryError, LibraryOptions, Manifest,
    SearchPlaces,
};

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

    /// Inspector lints for every module in the program. Diagnostic spans
    /// identify the file through [`Checked::sources`].
    pub fn lints(&self) -> Vec<Lint> {
        let Some((modules, _)) = &self.program else { return Vec::new() };
        modules.iter().flat_map(|m| train_lint::lint(&m.items, &self.sources.get(m.file).text)).collect()
    }

    /// Parsed modules (entry first is not guaranteed), if the frontend
    /// produced a program.
    pub fn modules(&self) -> &[train_ast::Module] {
        self.program.as_ref().map_or(&[], |(m, _)| m.as_slice())
    }

    /// Named tests in the entry module: free, non-generic `fn test_*()` with
    /// no parameters and no result. Also returns the byte range of the entry
    /// module's `depart` block, if any, so a runner can replace it.
    pub fn named_tests(&self) -> (Vec<String>, Option<(usize, usize)>) {
        let Some((modules, _)) = &self.program else { return (Vec::new(), None) };
        let Some(m) = modules.iter().find(|m| m.name == train_types::ENTRY_MODULE) else {
            return (Vec::new(), None);
        };
        let (mut tests, mut depart) = (Vec::new(), None);
        for item in &m.items {
            match item {
                train_ast::Item::Fn(f)
                    if f.name.starts_with("test_")
                        && f.kind == train_ast::FunctionKind::Train
                        && f.generics.is_empty()
                        && f.receiver.is_none()
                        && f.params.is_empty()
                        && f.ret.is_none() =>
                {
                    tests.push(f.name.clone())
                }
                train_ast::Item::Depart { span, .. } => depart = Some((span.start as usize, span.end as usize)),
                _ => {}
            }
        }
        (tests, depart)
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
    /// A library without a `pub extern "C" fn` was asked for.
    NoExports,
}

impl std::fmt::Display for CompileError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            CompileError::Io(p, e) => write!(f, "cannot read `{}`: {e}", p.display()),
            CompileError::Codegen(m) => write!(f, "code generation failed: {m}"),
            CompileError::Link(m) => write!(f, "linking failed: {m}"),
            CompileError::NoExports => {
                write!(f, "the library exports nothing: declare a function `pub extern \"C\" fn name(...)`")
            }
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

/// [`check_file`] with explicit library options (`--no-core`,
/// `--unstable-raw`, library directories) instead of the process-wide ones.
pub fn check_file_in(path: &Path, libs: &LibraryOptions) -> Result<Checked, CompileError> {
    let text = std::fs::read_to_string(path).map_err(|e| CompileError::Io(path.to_path_buf(), e))?;
    Ok(check_program_in(path, text, &[], &[], libs, &mut |p| std::fs::read_to_string(p).ok()))
}

/// Check a single source file. Any `board` must resolve through the filesystem.
pub fn check_source(path: &Path, text: String) -> Checked {
    check_program(path, text, &[], &mut |p| std::fs::read_to_string(p).ok())
}

/// A new, empty, private directory under the system temp directory.
///
/// The name is unpredictable and the directory is created atomically (it
/// must not already exist), with owner-only permissions on Unix, so other
/// users of a shared temp directory cannot pre-create it or plant symlinks.
pub fn private_temp_dir(prefix: &str) -> std::io::Result<PathBuf> {
    use std::hash::{BuildHasher, Hasher};
    for _ in 0..64 {
        // `RandomState` is seeded from the OS random source.
        let mut h = std::collections::hash_map::RandomState::new().build_hasher();
        h.write_u128(std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap_or_default().as_nanos());
        let dir = std::env::temp_dir().join(format!("{prefix}-{:016x}", h.finish()));
        #[cfg_attr(not(unix), allow(unused_mut))]
        let mut builder = std::fs::DirBuilder::new();
        #[cfg(unix)]
        std::os::unix::fs::DirBuilderExt::mode(&mut builder, 0o700);
        match builder.create(&dir) {
            Ok(()) => return Ok(dir),
            Err(e) if e.kind() == std::io::ErrorKind::AlreadyExists => continue,
            Err(e) => return Err(e),
        }
    }
    Err(std::io::Error::new(std::io::ErrorKind::AlreadyExists, "could not create a unique temp directory"))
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
    check_program_with(entry, text, extra_dirs, &[], read)
}

/// A dependency package: `board name;` loads `src/lib.carriage` and
/// `board name.a.b;` loads `src/a/b.carriage` under its source directory.
#[derive(Clone, Debug)]
pub struct Package {
    /// Module prefix (the package name with `-` replaced by `_`).
    pub name: String,
    pub src: PathBuf,
}

/// [`check_program`] with dependency packages available to `board`.
pub fn check_program_with(
    entry: &Path,
    text: String,
    extra_dirs: &[PathBuf],
    packages: &[Package],
    read: &mut dyn FnMut(&Path) -> Option<String>,
) -> Checked {
    check_program_in(entry, text, extra_dirs, packages, &library_options(), read)
}

/// [`check_program_with`] with explicit library locations instead of the
/// process-wide [`library_options`].
pub fn check_program_in(
    entry: &Path,
    text: String,
    extra_dirs: &[PathBuf],
    packages: &[Package],
    libs: &LibraryOptions,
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
    let platform = libs.platform.as_deref().unwrap_or(libs::host_platform());
    // Railway's directory, resolved the first time a program boards it.
    let mut railway: Option<Option<PathBuf>> = None;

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
            let (head, rest) = target.split_once('.').map_or((target.as_str(), None), |(h, r)| (h, Some(r)));
            if let Some(pkg) = packages.iter().find(|p| p.name == head) {
                let file = match rest {
                    None => pkg.src.join("lib.carriage"),
                    Some(r) => pkg.src.join(format!("{}.carriage", r.replace('.', "/"))),
                };
                let file = libs::platform_variant(file, platform);
                if file.is_file() {
                    pending.push((target.clone(), file, Some(*span)));
                } else {
                    diagnostics.push(
                        Diagnostic::error("T0032", format!("package `{head}` has no carriage `{target}`"), *span)
                            .note(format!("looked for `{}`", file.display())),
                    );
                }
                continue;
            }
            if target.starts_with("railway.") {
                if libs.no_railway {
                    diagnostics.push(
                        Diagnostic::error("T0089", format!("cannot board `{target}`: Railway is disabled"), *span)
                            .label("Railway is not available in this build")
                            .help("Remove `--no-railway`, or remove the `board railway.*` lines."),
                    );
                    continue;
                }
                let dir = railway.get_or_insert_with(|| {
                    let places = SearchPlaces::for_process(Library::Railway, libs.railway.as_deref());
                    match locate(Library::Railway, &places)
                        .and_then(|d| check_manifest(Library::Railway, &d, VERSION).map(|_| d))
                    {
                        Ok(d) => Some(d),
                        Err(e) => {
                            diagnostics.push(Diagnostic::error("T0089", e.message, *span).help(e.help));
                            None
                        }
                    }
                });
                let Some(dir) = dir.clone() else { continue };
                let rel = file_name.strip_prefix("railway/").unwrap_or(&file_name);
                let file = dir.join(rel);
                if file.is_file() {
                    pending.push((target.clone(), file, Some(*span)));
                } else {
                    let names = list_modules(&dir);
                    diagnostics.push(
                        Diagnostic::error("T0032", format!("no Railway module `{target}`"), *span)
                            .label("not in the standard library")
                            .note(format!("available: {}", names.join(", ")))
                            .note(format!("Railway directory: `{}`", dir.display())),
                    );
                }
                continue;
            }
            let mut candidates: Vec<PathBuf> = Vec::new();
            for c in std::iter::once(dir.join(&file_name))
                .chain(std::iter::once(root.join(&file_name)))
                .chain(extra_dirs.iter().map(|d| d.join(&file_name)))
            {
                if !candidates.contains(&c) {
                    candidates.push(c);
                }
            }
            // A platform variant beside a candidate is found even when the
            // plain file is missing.
            let located = candidates.iter().map(|c| libs::platform_variant(c.clone(), platform)).find(|c| c.is_file());
            match located {
                Some(found) => pending.push((target.clone(), found, Some(*span))),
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
            && !libs.library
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
        // `--no-core` skips the core library entirely: it is not even located.
        let prelude = if libs.no_core {
            None
        } else {
            match load_prelude(libs, &mut sources, &mut next_id, read) {
                Ok(m) => Some(m),
                Err(d) => {
                    diagnostics.push(*d);
                    diagnostics.sort_by_key(|d| (d.span.file.0, d.span.start));
                    return Checked { sources, diagnostics, program };
                }
            }
        };
        let options = train_types::CheckOptions { unstable_raw: libs.unstable_raw, no_core: libs.no_core };
        let (info, type_diags) = train_types::check_modules_with(&modules, next_id, prelude.as_ref(), options);
        diagnostics.extend(type_diags);
        if diagnostics.is_empty() {
            let tasks = info.native.values().any(|n| matches!(n, train_types::Native::Start(_)));
            if info.explicit_moves || tasks {
                let tir = train_tir::build_program(&modules, &info, &|s| ("".into(), 1, s.start + 1));
                if info.explicit_moves {
                    diagnostics.extend(train_tir::check_moves(&tir));
                }
                if tasks {
                    diagnostics.extend(train_tir::check_tasks(&tir, &info));
                }
            }
            if diagnostics.is_empty() {
                program = Some((modules, info));
            }
        }
    }
    diagnostics.sort_by_key(|d| (d.span.file.0, d.span.start));
    Checked { sources, diagnostics, program }
}

/// Load the core library's prelude (`prelude.carriage`) from its directory.
fn load_prelude(
    libs: &LibraryOptions,
    sources: &mut SourceMap,
    next_id: &mut u32,
    read: &mut dyn FnMut(&Path) -> Option<String>,
) -> Result<train_ast::Module, Box<Diagnostic>> {
    use train_diagnostics::Span;
    let at = Span::new(train_diagnostics::FileId(0), 0, 0);
    let fatal = |e: LibraryError| Box::new(Diagnostic::error("T0089", e.message, at).help(e.help));
    let places = SearchPlaces::for_process(Library::Core, libs.core.as_deref());
    let dir = locate(Library::Core, &places).map_err(fatal)?;
    check_manifest(Library::Core, &dir, VERSION).map_err(fatal)?;
    let path = dir.join("prelude.carriage");
    let text = read(&path).ok_or_else(|| {
        Box::new(
            Diagnostic::error("T0089", format!("cannot read the core prelude `{}`", path.display()), at)
                .help("A core library directory must contain `core.toml` and `prelude.carriage`."),
        )
    })?;
    let file = sources.add(&path, text);
    let parsed = train_parser::parse_source_from(file, &sources.get(file).text, *next_id);
    *next_id = parsed.expr_count;
    if let Some(d) = parsed.diagnostics.into_iter().next() {
        return Err(Box::new(d));
    }
    Ok(train_ast::Module { name: "core.prelude".into(), file, items: parsed.program.items })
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
    let library = libs::library_options().library;
    let options = train_codegen::Options { opt, backend, debug_info, target: target.map(str::to_string), library };
    train_codegen::compile_object(program, info, &options, &locate).map_err(CompileError::Codegen)
}

/// The file name of the shared library `stem` for the target.
pub fn library_name(stem: &str, target: Option<&str>) -> String {
    match target.map_or_else(host_platform, platform_of_target) {
        "windows" => format!("{stem}.dll"),
        "macos" => format!("lib{stem}.dylib"),
        _ => format!("lib{stem}.so"),
    }
}

/// A C header declaring the exported functions of the library `name`.
/// Parameter names are comments: any Train name is allowed there, a C or C++
/// keyword included.
pub fn c_header(checked: &Checked, name: &str) -> String {
    let Some((program, info)) = &checked.program else { return String::new() };
    fn c_type(info: &train_types::TypeInfo, ty: train_types::Ty) -> String {
        use train_types::Ty;
        if let Some(elem) = info.pointee(ty) {
            return format!("{} *", c_type(info, elem));
        }
        match ty {
            Ty::I8 => "int8_t",
            Ty::U8 => "uint8_t",
            Ty::I16 => "int16_t",
            Ty::U16 => "uint16_t",
            Ty::I32 => "int32_t",
            Ty::U32 => "uint32_t",
            Ty::I64 => "int64_t",
            Ty::U64 => "uint64_t",
            Ty::F32 => "float",
            Ty::F64 => "double",
            Ty::Bool => "bool",
            _ => "void",
        }
        .to_string()
    }
    let guard: String =
        name.chars().map(|c| if c.is_ascii_alphanumeric() { c.to_ascii_uppercase() } else { '_' }).collect();
    let mut out = format!(
        "/* The C functions of the Train library {name}. Written by train; do not edit. */\n\
         #ifndef TRAIN_LIBRARY_{guard}_H\n#define TRAIN_LIBRARY_{guard}_H\n\n\
         #include <stdbool.h>\n#include <stdint.h>\n\n#ifdef __cplusplus\nextern \"C\" {{\n#endif\n\n"
    );
    // By name, so that the order carriages are loaded in does not matter.
    let mut declared = std::collections::BTreeMap::new();
    for m in program {
        for item in &m.items {
            let train_ast::Item::Fn(f) = item else { continue };
            let Some((symbol, key)) = info.exports.iter().find(|(symbol, _)| f.exported && *symbol == f.name) else {
                continue;
            };
            let sig = &info.fns[key];
            let params: Vec<String> = f
                .params
                .iter()
                .zip(&sig.params)
                .map(|(p, &ty)| format!("{} /* {} */", c_type(info, ty), p.name))
                .collect();
            let params = if params.is_empty() { "void".to_string() } else { params.join(", ") };
            declared.insert(symbol, format!("{} {symbol}({params});\n", c_type(info, sig.ret)));
        }
    }
    out.extend(declared.into_values());
    out.push_str("\n#ifdef __cplusplus\n}\n#endif\n\n#endif\n");
    out
}

/// The C symbols of the `pub extern "C"` functions, in source order.
pub fn exports(checked: &Checked) -> Vec<String> {
    checked.program.iter().flat_map(|(_, info)| info.exports.iter().map(|(symbol, _)| symbol.clone())).collect()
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
    link_debug(object, output, target, false, &[], None)
}
/// Prefix of a native input naming a system library (`lib:m` links `-lm`
/// or `m.lib`) rather than a file.
pub const SYSTEM_LIBRARY: &str = "lib:";

/// Linker arguments for native inputs: files are checked and made absolute;
/// `lib:<name>` becomes `-l<name>` (Unix) or `<name>.lib` (MSVC).
fn native_inputs(inputs: &[PathBuf], windows: bool) -> Result<Vec<std::ffi::OsString>, CompileError> {
    inputs
        .iter()
        .map(|path| {
            if let Some(name) = path.to_str().and_then(|p| p.strip_prefix(SYSTEM_LIBRARY)) {
                let valid = !name.is_empty()
                    && !name.starts_with('-')
                    && name.chars().all(|c| c.is_ascii_alphanumeric() || matches!(c, '_' | '-' | '.' | '+'));
                if !valid {
                    return Err(CompileError::Link(format!("invalid system library name `{name}`")));
                }
                return Ok(if windows { format!("{name}.lib") } else { format!("-l{name}") }.into());
            }
            let extension = path.extension().and_then(|e| e.to_str()).unwrap_or_default().to_ascii_lowercase();
            if !(if windows {
                matches!(extension.as_str(), "obj" | "o" | "lib")
            } else {
                matches!(extension.as_str(), "o" | "a")
            }) {
                return Err(CompileError::Link(format!(
                    "unsupported native input `{}`: use a target object or static library",
                    path.display()
                )));
            }
            let absolute = std::path::absolute(path).map_err(|e| CompileError::Io(path.clone(), e))?;
            if !absolute.is_file() {
                return Err(CompileError::Link(format!("native input `{}` is not a file", path.display())));
            }
            Ok(absolute.into_os_string())
        })
        .collect()
}

/// What the linker is told to keep visible: a linker version script, or the
/// list of names that Apple's linker reads.
fn export_list(symbols: &[String], macos: bool) -> String {
    if macos {
        return symbols.iter().map(|s| format!("_{s}\n")).collect();
    }
    let names: String = symbols.iter().map(|s| format!(" {s};")).collect();
    format!("{{ global:{names} local: *; }};\n")
}

fn link_debug(
    object: &Path,
    output: &Path,
    target: Option<&str>,
    debug: bool,
    inputs: &[PathBuf],
    // A shared library with these symbols instead of an executable.
    exports: Option<&[String]>,
) -> Result<(), CompileError> {
    let override_linker = std::env::var_os("TRAIN_LINKER");
    if target.is_some() && override_linker.is_none() {
        return Err(CompileError::Link(
            "cross-linking needs a linker for the target: set TRAIN_LINKER, or emit an object file with              `--emit obj` and link it on the target"
                .into(),
        ));
    }
    let windows = target.map_or(cfg!(windows), train_codegen::is_windows_target);
    let inputs = native_inputs(inputs, windows)?;
    let runtime = object.with_extension("collections.o");
    use object::{Object, ObjectSymbol};
    let bytes = std::fs::read(object).map_err(|e| CompileError::Io(object.to_owned(), e))?;
    let file = object::File::parse(&bytes[..]).map_err(|e| CompileError::Link(e.to_string()))?;
    let needs_runtime = file.symbols().any(|s| {
        s.is_undefined()
            && matches!(s.name().map(|n| n.trim_start_matches('_')), Ok("train_collection" | "train_variadic"))
    });
    let tasks = object.with_extension("tasks.o");
    let needs_tasks = file.symbols().filter(|s| s.is_undefined()).filter_map(|s| s.name().ok()).any(|s| {
        matches!(
            s.trim_start_matches('_'),
            "train_spawn"
                | "train_join"
                | "train_cancel"
                | "train_cancelled"
                | "train_emit"
                | "train_listen"
                | "train_say_begin"
        )
    });
    if (needs_runtime || needs_tasks) && target.is_some_and(|t| t != env!("TRAIN_HOST")) {
        return Err(CompileError::Link(
            "compile the required collections.c or tasks.c runtime for the target and link it with the emitted object"
                .into(),
        ));
    }
    if needs_tasks {
        std::fs::write(&tasks, include_bytes!(env!("TRAIN_TASKS"))).map_err(|e| CompileError::Io(tasks.clone(), e))?;
    }
    if needs_runtime {
        std::fs::write(&runtime, include_bytes!(env!("TRAIN_COLLECTIONS")))
            .map_err(|e| CompileError::Io(runtime.clone(), e))?;
    }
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
        if debug {
            cmd.args(["/DEBUG:FULL", "/INCREMENTAL:NO"]);
        }
        cmd.arg("/NOLOGO")
            .arg("/SUBSYSTEM:CONSOLE")
            // Reserve what Linux gives a program; the default is 1 MiB.
            .arg("/STACK:8388608")
            .arg(format!("/OUT:{}", output.display()))
            .arg(object)
            // Static CRT so the executable has no runtime DLL dependencies.
            // Sockets have their own system library, which a package cannot
            // ask for; an unused import library costs nothing (D-102).
            // `printf` and its relatives are inline in Microsoft's C headers;
            // imports find them in the "legacy" library.
            .args(["libcmt.lib", "libucrt.lib", "libvcruntime.lib", "legacy_stdio_definitions.lib"])
            .args(["kernel32.lib", "ws2_32.lib"]);
        if let Some(symbols) = exports {
            cmd.arg("/DLL").args(symbols.iter().map(|s| format!("/EXPORT:{s}")));
        }
        cmd
    } else {
        let mut cmd = Command::new(override_linker.unwrap_or_else(|| "cc".into()));
        cmd.arg(object).arg("-o").arg(output);
        if let Some(symbols) = exports {
            let list = object.with_extension("exports");
            let macos = target.map_or_else(host_platform, platform_of_target) == "macos";
            std::fs::write(&list, export_list(symbols, macos)).map_err(|e| CompileError::Io(list.clone(), e))?;
            let name = output.file_name().unwrap_or_default();
            let mut linker = |arg: &std::ffi::OsStr| {
                cmd.arg("-Xlinker").arg(arg);
            };
            if macos {
                let mut install = std::ffi::OsString::from("@rpath/");
                install.push(name);
                linker("-install_name".as_ref());
                linker(&install);
                linker("-exported_symbols_list".as_ref());
                linker(list.as_ref());
                cmd.arg("-dynamiclib");
            } else {
                linker("-soname".as_ref());
                linker(name);
                linker("--version-script".as_ref());
                linker(list.as_ref());
                // Missing symbols are errors, as for an executable.
                linker("-z".as_ref());
                linker("defs".as_ref());
                cmd.arg("-shared");
            }
        }
        cmd
    };
    // A foreign target would need its own build of guard.c; there an overflow
    // ends with the system's signal.
    if exports.is_none() && target.is_none_or(|t| t == env!("TRAIN_HOST")) {
        let guard = object.with_extension("guard.o");
        std::fs::write(&guard, include_bytes!(env!("TRAIN_GUARD"))).map_err(|e| CompileError::Io(guard.clone(), e))?;
        cmd.arg(guard);
    }
    if needs_tasks {
        cmd.arg(tasks);
        if !windows {
            cmd.arg("-pthread");
        }
    }
    if needs_runtime {
        cmd.arg(runtime);
    }
    cmd.args(inputs);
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
    build_executable_configured(
        checked,
        BuildOptions { opt, target, debug_info, backend, ..Default::default() },
        work_dir,
        output,
    )
}

/// Native executable configuration. Additional linker inputs are explicit
/// object/archive paths, in order, and are never interpreted as linker flags.
pub struct BuildOptions<'a> {
    pub opt: OptLevel,
    pub target: Option<&'a str>,
    pub debug_info: bool,
    pub backend: train_codegen::Backend,
    pub native_inputs: &'a [PathBuf],
    /// Link a shared library of the exported functions, not an executable.
    pub library: bool,
}

impl Default for BuildOptions<'_> {
    fn default() -> Self {
        Self {
            opt: OptLevel::Debug,
            target: None,
            debug_info: false,
            backend: train_codegen::Backend::default(),
            native_inputs: &[],
            library: false,
        }
    }
}

pub fn build_executable_configured(
    checked: &Checked,
    options: BuildOptions<'_>,
    work_dir: &Path,
    output: &Path,
) -> Result<(), CompileError> {
    let BuildOptions { opt, target, debug_info, backend, native_inputs, library } = options;
    let symbols = library.then(|| exports(checked));
    if symbols.as_ref().is_some_and(Vec::is_empty) {
        return Err(CompileError::NoExports);
    }
    let object = emit_object_backend(checked, opt, target, debug_info, backend)?;
    std::fs::create_dir_all(work_dir).map_err(|e| CompileError::Io(work_dir.to_path_buf(), e))?;
    let stem = output.file_stem().map_or("program".into(), |s| s.to_string_lossy().into_owned());
    let windows = target.map_or(cfg!(windows), train_codegen::is_windows_target);
    let obj_path = work_dir.join(format!("{stem}.{}", if windows { "obj" } else { "o" }));
    std::fs::write(&obj_path, object).map_err(|e| CompileError::Io(obj_path.clone(), e))?;
    if let Some(parent) = output.parent() {
        std::fs::create_dir_all(parent).map_err(|e| CompileError::Io(parent.to_path_buf(), e))?;
    }
    link_debug(&obj_path, output, target, debug_info, native_inputs, symbols.as_deref())
}
