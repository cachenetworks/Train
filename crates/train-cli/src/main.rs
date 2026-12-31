//! `train`: the Train command-line interface.
#![forbid(unsafe_code)]

mod doc;
mod freight;
mod manifest;
mod registry;
mod repl;
mod sha256;
mod tar;

use std::io::IsTerminal;
use std::path::{Path, PathBuf};
use std::process::{Command, ExitCode};

use locomotive::{Checked, MessageFormat, OptLevel, ReportOptions};
use train_diagnostics::Style;

const MANIFEST: &str = "manifest.freight";
const ENTRY: &str = "src/main.train";
const BUILD_DIR: &str = "build";
/// How the name of a program's source file ends.
const SOURCE: &str = ".train";

/// Exit codes shared by every command.
mod exit {
    pub const COMPILE_FAILED: u8 = 1;
    pub const TOOL_ERROR: u8 = 2;
    pub const USAGE: u8 = 64;
}

const HELP: &str = "\
Train — Write safe code. Stay on track. Never derail.

USAGE:
    train <COMMAND> [OPTIONS]

COMMANDS:
    new <name>           Create a new project in a new directory
    init                 Create a project in the current directory
    depart  (run)        Build and run the project; arguments go to the program
    run <FILE.train> [ARGS...]  Run one source file without leaving an executable (also `train <FILE.train>`)
    assemble (build)     Build a standalone executable
    inspect (check)      Check the project for errors without building
    test [FILTER...]     Run tickets under tests/; each `fn test_*()` runs separately
    fmt                  Format sources with Rail (--check to only report)
    lint                 Run the Inspector linter over the project
    repair               Apply the linter's safe fixes (--dry-run to preview)
    repl                 Platform: evaluate Train interactively
    doc                  Manual: write HTML documentation to build/doc/
    speedtest            Speedometer: time compile stages and release runs
    debug [ARGS...]      Conductor: build with debug info and start a debugger
    publish              Depot: publish this package to the registry (--registry, $TRAIN_REGISTRY)
    login <token>        Depot: store a registry token in ~/.train/credentials
    logout               Depot: forget the stored registry token
    add <name>[@<req>]   Depot: add a registry package to this project's dependencies
    search <words>       Depot: search the registry
    yank <version>       Depot: withdraw a published version of this package (--undo to restore it)
    owner [add|remove <account>]  Depot: list or change the accounts that own this package
    clean                Remove build output
    version              Print version information
    help                 Print this message

OPTIONS:
    --lib                      Build src/lib.carriage as a shared library for other languages, with a C header (assemble)
    --release                  Build with optimisations (assemble, depart, test)
    --target <triple>          Target platform (only the host is supported)
    --verbose, -v              Show each compiler stage
    --quiet, -q                Hide progress output
    --railway <dir>            Use this Railway standard library (else $TRAIN_RAILWAY, else next to the executable)
    --core <dir>               Use this core library, which holds the prelude (else $TRAIN_CORE, else next to the executable)
    --no-railway               Reject `board railway.*`; programs that do not board Railway compile as usual
    --no-core                  Compile without the core library: no `Option`, `Result` or `?`
    --unstable-raw             Allow the raw storage primitives (`Raw.*`) outside the core library
    --professional             Plain diagnostic headings, no railway theme
    --message-format <fmt>     human (default) or json
    --color <when>             auto (default), always or never
    --strict                   Treat warnings as errors (inspect, lint)
    --dry-run                  Show what `repair` would change without writing
    --check                    Report unformatted files without changing them (fmt)
    --locked                   Fail if freight.lock would change
    --runs <n>                 Program runs for `speedtest` (default 10)
    --debugger <command>       Debugger for `debug` (default: first of cdb, lldb, gdb on PATH)
    --timeout <secs>           Per-test time limit for `test` (default 60)
    --registry <url>           Depot registry for the Depot commands (default $TRAIN_REGISTRY, else https://trainlang.xyz)
    --undo                     `yank`: make a yanked version available again
    --local                    `publish` into the local Depot ($TRAIN_DEPOT) instead of the registry

EXIT CODES:
    0 success, 1 compile errors, failed tests or lint/format checks,
    2 tool or environment error, 64 usage error. `depart` exits with the
    program's own exit code.";

struct Opts {
    release: bool,
    verbose: bool,
    quiet: bool,
    strict: bool,
    dry_run: bool,
    check: bool,
    runs: u32,
    debugger: Option<String>,
    report: ReportOptions,
    target: Option<String>,
    timeout: u64,
    registry: Option<String>,
    local: bool,
    undo: bool,
    positional: Vec<String>,
    /// `train run FILE.train`: the source file to run instead of a project.
    file: Option<String>,
    /// `assemble --lib`: build a shared library of `src/lib.carriage`.
    lib: bool,
}

fn main() -> ExitCode {
    locomotive::with_compiler_stack(run)
}

fn run() -> ExitCode {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let Some(cmd) = args.first().cloned() else {
        println!("{HELP}");
        return ExitCode::SUCCESS;
    };
    // `train FILE.train` is short for `train run FILE.train`, which also makes
    // `#!/usr/bin/env train` work as the first line of a file.
    let (cmd, rest) = if cmd.ends_with(SOURCE) { ("run".to_string(), &args[..]) } else { (cmd, &args[1..]) };
    let opts = match parse_opts(&cmd, rest) {
        Ok(o) => o,
        Err(e) => {
            eprintln!("train: {e}\nRun `train help` for usage.");
            return ExitCode::from(exit::USAGE);
        }
    };
    match cmd.as_str() {
        "new" => cmd_new(&opts),
        "init" => cmd_init(),
        "depart" | "run" => cmd_depart(&opts),
        "assemble" | "build" => cmd_assemble(&opts).map_or_else(|c| c, |_| ExitCode::SUCCESS),
        "inspect" | "check" => cmd_inspect(&opts),
        "test" => cmd_test(&opts),
        "lint" => cmd_lint(&opts),
        "fmt" => cmd_fmt(&opts),
        "repair" => cmd_repair(&opts),
        "clean" => cmd_clean(),
        "version" | "--version" | "-V" => {
            println!("train {v}\nLocomotive compiler {v}", v = locomotive::VERSION);
            ExitCode::SUCCESS
        }
        "help" | "--help" | "-h" => {
            println!("{HELP}");
            ExitCode::SUCCESS
        }
        "repl" => cmd_repl(),
        "bind" => {
            eprintln!("train: `train bind` is in the released toolchain only, whose `train` is written in Train");
            ExitCode::from(exit::TOOL_ERROR)
        }
        "doc" => cmd_doc(&opts),
        "speedtest" => cmd_speedtest(&opts),
        "debug" => cmd_debug(&opts),
        "publish" => cmd_publish(&opts),
        "login" => cmd_login(&opts),
        "logout" => cmd_logout(&opts),
        "add" => cmd_add(&opts),
        "search" => cmd_search(&opts),
        "yank" => cmd_yank(&opts),
        "owner" => cmd_owner(&opts),
        other => {
            eprintln!("train: unknown command `{other}`\nRun `train help` for usage.");
            ExitCode::from(exit::USAGE)
        }
    }
}

fn parse_opts(cmd: &str, args: &[String]) -> Result<Opts, String> {
    let mut o = Opts {
        release: false,
        verbose: false,
        quiet: false,
        strict: false,
        dry_run: false,
        check: false,
        runs: 10,
        debugger: None,
        report: ReportOptions {
            format: MessageFormat::Human,
            style: Style::Themed,
            color: std::io::stderr().is_terminal() && std::env::var_os("NO_COLOR").is_none(),
        },
        target: None,
        timeout: DEFAULT_TIMEOUT,
        registry: None,
        local: false,
        undo: false,
        positional: Vec::new(),
        file: None,
        lib: false,
    };
    let runs_program = matches!(cmd, "depart" | "run");
    let mut libs = locomotive::LibraryOptions::default();
    let mut it = args.iter();
    while let Some(a) = it.next() {
        match a.as_str() {
            "--railway" => libs.railway = Some(it.next().ok_or("--railway needs a directory")?.into()),
            "--core" => libs.core = Some(it.next().ok_or("--core needs a directory")?.into()),
            "--no-railway" => libs.no_railway = true,
            "--no-core" => libs.no_core = true,
            "--unstable-raw" => libs.unstable_raw = true,
            "--release" => o.release = true,
            "--lib" if matches!(cmd, "assemble" | "build") => {
                o.lib = true;
                libs.library = true;
            }
            "--lib" => return Err("--lib goes with `assemble`".into()),
            "--verbose" | "-v" => o.verbose = true,
            "--quiet" | "-q" => o.quiet = true,
            "--strict" => o.strict = true,
            "--dry-run" => o.dry_run = true,
            "--locked" => LOCKED.store(true, std::sync::atomic::Ordering::Relaxed),
            "--check" => o.check = true,
            "--all" => {} // `train test` runs every ticket unless filtered.
            "--professional" => o.report.style = Style::Professional,
            "--debugger" => o.debugger = Some(it.next().ok_or("--debugger needs a command")?.clone()),
            "--runs" => {
                let v = it.next().ok_or("--runs needs a number")?;
                o.runs =
                    v.parse().ok().filter(|&n: &u32| (1..=10_000).contains(&n)).ok_or("--runs must be 1 to 10000")?;
            }
            "--timeout" => {
                let v = it.next().ok_or("--timeout needs a number of seconds")?;
                o.timeout =
                    v.parse().ok().filter(|&n: &u64| n > 0).ok_or("--timeout must be a positive number of seconds")?;
            }
            "--target" => o.target = Some(it.next().ok_or("--target needs a value")?.clone()),
            "--registry" => o.registry = Some(it.next().ok_or("--registry needs a URL")?.clone()),
            "--local" => o.local = true,
            "--undo" => o.undo = true,
            "--message-format" => match it.next().map(String::as_str) {
                Some("human") => o.report.format = MessageFormat::Human,
                Some("json") => o.report.format = MessageFormat::Json,
                _ => return Err("--message-format must be `human` or `json`".into()),
            },
            "--color" => match it.next().map(String::as_str) {
                Some("always") => o.report.color = true,
                Some("never") => o.report.color = false,
                Some("auto") => {}
                _ => return Err("--color must be `auto`, `always` or `never`".into()),
            },
            // What follows is for the program, whatever it looks like.
            "--" if runs_program || cmd == "debug" => o.positional.extend(it.by_ref().cloned()),
            s if s.starts_with('-') => return Err(format!("unknown option `{s}`")),
            s if runs_program => {
                if s.ends_with(SOURCE) {
                    o.file = Some(s.to_string());
                } else {
                    o.positional.push(s.to_string());
                }
                o.positional.extend(it.by_ref().cloned());
            }
            s => o.positional.push(s.to_string()),
        }
    }
    if o.report.format == MessageFormat::Json {
        o.quiet = true;
    }
    locomotive::set_library_options(libs);
    Ok(o)
}

fn tool_error(msg: impl std::fmt::Display) -> ExitCode {
    eprintln!("train: {msg}");
    ExitCode::from(exit::TOOL_ERROR)
}

// ---- project scaffolding ------------------------------------------------

const MAIN_TEMPLATE: &str = "\
depart {
    say(\"Hello from Train!\");

    let a = 20;
    let b = 22;

    say(\"The answer is {a + b}\");
}
";

const TICKET_TEMPLATE: &str = "\
fn add(a: i64, b: i64) -> i64 {
    a + b
}

depart {
    assert(add(20, 22) == 42);
    say(\"addition works\");
}
";

fn scaffold(dir: &Path, name: &str) -> Result<(), String> {
    let files = [
        (MANIFEST, manifest::template(name)),
        (ENTRY, MAIN_TEMPLATE.to_string()),
        ("tests/basics.ticket", TICKET_TEMPLATE.to_string()),
        (".gitignore", format!("/{BUILD_DIR}/\n")),
    ];
    for (rel, _) in &files {
        if dir.join(rel).exists() {
            return Err(format!("`{}` already exists; refusing to overwrite it", dir.join(rel).display()));
        }
    }
    for (rel, content) in files {
        let path = dir.join(rel);
        std::fs::create_dir_all(path.parent().unwrap()).map_err(|e| e.to_string())?;
        std::fs::write(&path, content).map_err(|e| format!("cannot write `{}`: {e}", path.display()))?;
    }
    Ok(())
}

fn valid_name(name: &str) -> bool {
    !name.is_empty() && name.chars().all(|c| c.is_ascii_alphanumeric() || c == '-' || c == '_')
}

fn cmd_new(o: &Opts) -> ExitCode {
    let [name] = o.positional.as_slice() else {
        eprintln!("train: usage: train new <name>");
        return ExitCode::from(exit::USAGE);
    };
    if !valid_name(name) {
        eprintln!("train: invalid project name `{name}`: use letters, digits, `-` and `_`");
        return ExitCode::from(exit::USAGE);
    }
    let dir = PathBuf::from(name);
    if dir.exists() {
        return tool_error(format!("`{name}` already exists"));
    }
    if let Err(e) = scaffold(&dir, name) {
        return tool_error(e);
    }
    println!("Laid new track: `{name}`\n\n    cd {name}\n    train depart");
    ExitCode::SUCCESS
}

fn cmd_init() -> ExitCode {
    let cwd = match std::env::current_dir() {
        Ok(d) => d,
        Err(e) => return tool_error(e),
    };
    let name = cwd.file_name().map(|n| n.to_string_lossy().into_owned()).unwrap_or_default();
    let name = if valid_name(&name) { name } else { "train-project".to_string() };
    if let Err(e) = scaffold(&cwd, &name) {
        return tool_error(e);
    }
    println!("Initialised Train project `{name}`. Run `train depart` to start.");
    ExitCode::SUCCESS
}

// ---- building ---------------------------------------------------------------

struct Project {
    /// Empty for a source file that belongs to no project.
    root: PathBuf,
    manifest: manifest::Manifest,
    packages: Vec<locomotive::Package>,
    /// The system libraries the dependencies ask for.
    libraries: Vec<String>,
}

impl Project {
    /// The manifest's native inputs and the dependencies' system libraries
    /// for the platform being built for, each once.
    fn native_inputs(&self, target: Option<&str>) -> Vec<PathBuf> {
        let platform = target.map_or_else(locomotive::host_platform, locomotive::platform_of_target);
        let mut out: Vec<PathBuf> = Vec::new();
        for value in self.manifest.native.values().chain(&self.libraries) {
            let input = match freight::system_library(value) {
                Some((Some(only), _)) if only != platform => continue,
                Some((_, name)) => PathBuf::from(format!("{}{name}", locomotive::SYSTEM_LIBRARY)),
                None => self.root.join(value),
            };
            if !out.contains(&input) {
                out.push(input);
            }
        }
        out
    }

    /// Check `path` (whose text is `text`) with the project's `src/` and
    /// dependency packages available to `board`.
    fn check(&self, path: &Path, text: String, read: &mut dyn FnMut(&Path) -> Option<String>) -> Checked {
        let sources = if self.root.as_os_str().is_empty() { vec![] } else { vec![self.root.join("src")] };
        locomotive::check_program_with(path, text, &sources, &self.packages, read)
    }
}

/// Set by `--locked`: fail instead of updating `freight.lock`.
static LOCKED: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);

/// The project's directory, the text of its manifest and the manifest,
/// without resolving dependencies.
fn find_manifest() -> Result<(PathBuf, String, manifest::Manifest), String> {
    find_manifest_from(&std::env::current_dir().map_err(|e| e.to_string())?)
}

/// The nearest directory at or above `dir` that holds a manifest.
fn project_root(dir: &Path) -> Option<&Path> {
    dir.ancestors().find(|d| d.join(MANIFEST).is_file())
}

fn find_manifest_from(dir: &Path) -> Result<(PathBuf, String, manifest::Manifest), String> {
    let root = project_root(dir)
        .ok_or_else(|| {
            format!("no `{MANIFEST}` found in this directory or any parent. Create a project with `train new <name>`.")
        })?
        .to_path_buf();
    let text = std::fs::read_to_string(root.join(MANIFEST)).map_err(|e| format!("cannot read {MANIFEST}: {e}"))?;
    let manifest = manifest::parse(&text).map_err(|e| format!("{MANIFEST}: {e}"))?;
    Ok((root, text, manifest))
}

fn find_project() -> Result<Project, String> {
    find_project_from(&std::env::current_dir().map_err(|e| e.to_string())?)
}

/// What a source file run on its own can board: everything its project can,
/// when it lies in one, else the carriages beside it and Railway.
fn file_project(file: &Path) -> Result<Project, String> {
    let full = std::path::absolute(file).map_err(|e| e.to_string())?;
    match full.parent() {
        Some(dir) if project_root(dir).is_some() => find_project_from(dir),
        _ => {
            let manifest = manifest::parse(&manifest::template("file"))?;
            Ok(Project { root: PathBuf::new(), manifest, packages: Vec::new(), libraries: Vec::new() })
        }
    }
}

fn find_project_from(dir: &Path) -> Result<Project, String> {
    let (root, _, manifest) = find_manifest_from(dir)?;
    let lock_path = root.join(freight::LOCKFILE);
    let current = std::fs::read_to_string(&lock_path).ok().map(|t| t.replace("\r\n", "\n"));
    let locked = freight::locked_versions(current.as_deref().unwrap_or(""));
    let resolved = freight::resolve(&root, &manifest, &locked).map_err(|e| format!("{MANIFEST}: {e}"))?;
    let lock = freight::lockfile(&root, &resolved);
    // A project without dependencies needs no lockfile, but keeps one it has.
    if current.as_deref() != Some(lock.as_str()) && (current.is_some() || !resolved.is_empty()) {
        if LOCKED.load(std::sync::atomic::Ordering::Relaxed) {
            return Err(format!("{} is out of date and --locked was given", freight::LOCKFILE));
        }
        std::fs::write(&lock_path, &lock).map_err(|e| format!("cannot write {}: {e}", freight::LOCKFILE))?;
    }
    let mut packages: Vec<locomotive::Package> = resolved
        .iter()
        .map(|r| locomotive::Package { name: r.name.replace('-', "_"), src: r.root.join("src") })
        .collect();
    // A library is a package to its own project too, so its tickets and
    // examples board it by name, as a project that depends on it would.
    let own = manifest.name.replace('-', "_");
    if root.join("src/lib.carriage").is_file() && packages.iter().all(|p| p.name != own) {
        packages.push(locomotive::Package { name: own, src: root.join("src") });
    }
    let libraries = resolved.iter().flat_map(|r| r.native.iter().cloned()).collect();
    Ok(Project { root, manifest, packages, libraries })
}

/// Progress output in the railway theme (or plain in professional mode).
struct Progress<'a> {
    o: &'a Opts,
}

impl Progress<'_> {
    fn header(&self) {
        if self.o.quiet {
            return;
        }
        match self.o.report.style {
            Style::Themed => eprintln!("TRAIN COMPILER — LOCOMOTIVE v{}\n", locomotive::VERSION),
            Style::Professional => eprintln!("Locomotive {}", locomotive::VERSION),
        }
    }

    fn stage(&self, themed: &str, plain: &str) {
        if self.o.quiet || !self.o.verbose && self.o.report.style == Style::Professional {
            return;
        }
        let text = if self.o.report.style == Style::Themed { themed } else { plain };
        let ok = if self.o.report.color { "\x1b[1;32m[OK]\x1b[0m" } else { "[OK]" };
        eprintln!("{ok} {text}");
    }

    fn failed(&self, checked: &Checked) {
        let (e, w) = (checked.error_count(), checked.warning_count());
        let plural = |n: usize, s: &str| format!("{n} {s}{}", if n == 1 { "" } else { "s" });
        if self.o.report.format == MessageFormat::Json {
            return;
        }
        match self.o.report.style {
            Style::Themed => eprintln!("Departure cancelled.\n{}, {}.", plural(e, "error"), plural(w, "warning")),
            Style::Professional => eprintln!("Build failed: {}, {}.", plural(e, "error"), plural(w, "warning")),
        }
    }
}

fn check_entry(o: &Opts, p: &Project, progress: &Progress, path: &Path) -> Result<Checked, ExitCode> {
    progress.stage("Starting locomotive", "Reading sources");
    let text = match std::fs::read_to_string(path) {
        Ok(t) => t,
        Err(e) => return Err(tool_error(format!("cannot read `{}`: {e}", path.display()))),
    };
    let checked = p.check(path, text, &mut |f| std::fs::read_to_string(f).ok());
    let rendered = checked.render(o.report);
    let root = p.root.to_string_lossy().replace('\\', "/");
    let rendered = if root.is_empty() { rendered } else { rendered.replace(&root, ".") };
    eprint!("{rendered}");
    if checked.error_count() > 0 || (o.strict && checked.warning_count() > 0) {
        progress.failed(&checked);
        return Err(ExitCode::from(exit::COMPILE_FAILED));
    }
    progress.stage("Inspecting tracks", "Parsed");
    progress.stage("Checking signals (types)", "Type-checked");
    Ok(checked)
}

fn check_target(o: &Opts) -> Result<(), ExitCode> {
    if let Some(t) = &o.target {
        let host = format!("{}-{}", std::env::consts::OS, std::env::consts::ARCH);
        if *t != host {
            eprintln!("train: cross-compilation is not supported yet; the only available target is `{host}`");
            return Err(ExitCode::from(exit::TOOL_ERROR));
        }
    }
    Ok(())
}

fn profile(o: &Opts) -> (OptLevel, &'static str) {
    if o.release {
        (OptLevel::Release, "release")
    } else {
        (OptLevel::Debug, "debug")
    }
}

/// The entry of `assemble --lib`: the library boards itself, as a package that
/// depends on it does.
fn library_entry(p: &Project, name: &str, dir: &Path) -> Result<PathBuf, String> {
    if !p.root.join("src/lib.carriage").is_file() {
        return Err("`assemble --lib` builds the library in src/lib.carriage, which this project does not have".into());
    }
    if name.starts_with(|c: char| c.is_ascii_digit()) {
        return Err(format!(
            "`assemble --lib` cannot use the package name `{name}`: `board` needs a name that starts with a letter"
        ));
    }
    let entry = dir.join("library.train");
    std::fs::create_dir_all(dir)
        .and_then(|()| std::fs::write(&entry, format!("board {name};\n")))
        .map_err(|e| format!("cannot write `{}`: {e}", entry.display()))?;
    Ok(entry)
}

/// Build the project; returns the path of the executable or library.
fn cmd_assemble(o: &Opts) -> Result<PathBuf, ExitCode> {
    check_target(o)?;
    let p = find_project().map_err(tool_error)?;
    let progress = Progress { o };
    progress.header();
    let (opt, prof) = profile(o);
    let out_dir = p.root.join(BUILD_DIR).join(prof);
    let library = p.manifest.name.replace('-', "_");
    let (entry, exe) = if o.lib {
        let entry = library_entry(&p, &library, &out_dir.join("obj")).map_err(tool_error)?;
        (entry, out_dir.join(locomotive::library_name(&library, None)))
    } else {
        (p.root.join(ENTRY), out_dir.join(locomotive::exe_name(&p.manifest.name)))
    };
    let checked = check_entry(o, &p, &progress, &entry)?;
    locomotive::build_executable_configured(
        &checked,
        locomotive::BuildOptions {
            opt,
            debug_info: !o.release,
            native_inputs: &p.native_inputs(o.target.as_deref()),
            library: o.lib,
            ..Default::default()
        },
        &out_dir.join("obj"),
        &exe,
    )
    .map_err(tool_error)?;
    if o.lib {
        let header = out_dir.join(format!("{library}.h"));
        std::fs::write(&header, locomotive::c_header(&checked, &library))
            .map_err(|e| tool_error(format!("cannot write `{}`: {e}", header.display())))?;
    }
    progress.stage("Generating machine code", "Generated code");
    progress.stage("Coupling carriages (linking)", "Linked");
    progress.stage("All signals green", "Done");
    if !o.quiet {
        let shown = exe.strip_prefix(&p.root).unwrap_or(&exe).display().to_string();
        match o.report.style {
            Style::Themed => eprintln!("\nALL ABOARD!\nDeparture successful: {shown} [{prof}]\n"),
            Style::Professional => eprintln!("Built {shown} [{prof}]"),
        }
    }
    Ok(exe)
}

fn cmd_depart(o: &Opts) -> ExitCode {
    let quiet_build = Opts { quiet: o.quiet || !o.verbose, ..clone_opts(o) };
    if let Some(file) = &o.file {
        return run_file(&quiet_build, Path::new(file));
    }
    let exe = match cmd_assemble(&quiet_build) {
        Ok(e) => e,
        Err(code) => return code,
    };
    match Command::new(&exe).args(&o.positional).status() {
        Ok(s) => program_exit(s),
        Err(e) => tool_error(format!("could not start `{}`: {e}", exe.display())),
    }
}

fn program_exit(status: std::process::ExitStatus) -> ExitCode {
    match status.code() {
        Some(c) => ExitCode::from(c.clamp(0, 255) as u8),
        None => tool_error("the program was terminated by a signal"),
    }
}

/// Run one source file without leaving an executable behind (D-112): it is
/// built in a private temporary directory that is removed again.
fn run_file(o: &Opts, file: &Path) -> ExitCode {
    if let Err(code) = check_target(o) {
        return code;
    }
    let p = match file_project(file) {
        Ok(p) => p,
        Err(e) => return tool_error(e),
    };
    let progress = Progress { o };
    progress.header();
    let checked = match check_entry(o, &p, &progress, file) {
        Ok(c) => c,
        Err(code) => return code,
    };
    let work = match locomotive::private_temp_dir("train-run") {
        Ok(w) => w,
        Err(e) => return tool_error(format!("cannot create a work directory: {e}")),
    };
    let stem = file.file_stem().map(|s| s.to_string_lossy().into_owned()).unwrap_or_default();
    let exe = work.join(locomotive::exe_name(&stem));
    let started = locomotive::build_executable_configured(
        &checked,
        locomotive::BuildOptions {
            opt: profile(o).0,
            native_inputs: &p.native_inputs(o.target.as_deref()),
            ..Default::default()
        },
        &work.join("obj"),
        &exe,
    )
    .map_err(|e| e.to_string())
    .and_then(|()| {
        progress.stage("Generating machine code", "Generated code");
        progress.stage("Coupling carriages (linking)", "Linked");
        progress.stage("All signals green", "Done");
        Command::new(&exe).args(&o.positional).spawn().map_err(|e| format!("could not start the program: {e}"))
    });
    // On Unix a running program does not need its file, so nothing stays
    // behind even when both are killed. Windows locks the file until the end.
    let clean = || {
        let _ = std::fs::remove_dir_all(&work);
    };
    if cfg!(unix) || started.is_err() {
        clean();
    }
    let status = started.and_then(|mut child| child.wait().map_err(|e| e.to_string()));
    if cfg!(not(unix)) {
        clean();
    }
    match status {
        Ok(s) => program_exit(s),
        Err(e) => tool_error(e),
    }
}

fn clone_opts(o: &Opts) -> Opts {
    Opts {
        positional: o.positional.clone(),
        target: o.target.clone(),
        debugger: o.debugger.clone(),
        registry: o.registry.clone(),
        file: o.file.clone(),
        ..*o
    }
}

fn cmd_inspect(o: &Opts) -> ExitCode {
    let p = match find_project() {
        Ok(p) => p,
        Err(e) => return tool_error(e),
    };
    let progress = Progress { o };
    progress.header();
    match check_entry(o, &p, &progress, &p.root.join(ENTRY)) {
        Ok(_) => {
            progress.stage("All signals green", "No problems found");
            ExitCode::SUCCESS
        }
        Err(code) => code,
    }
}

fn find_tickets(dir: &Path, out: &mut Vec<PathBuf>) {
    let Ok(entries) = std::fs::read_dir(dir) else { return };
    let mut entries: Vec<_> = entries.flatten().map(|e| e.path()).collect();
    entries.sort();
    for path in entries {
        if path.is_dir() {
            find_tickets(&path, out);
        } else if path.extension().is_some_and(|e| e == "ticket") {
            out.push(path);
        }
    }
}

/// Default wall-clock limit for one test run, in seconds.
const DEFAULT_TIMEOUT: u64 = 60;

/// One runnable test: a whole ticket (its `depart` block) or one named
/// `fn test_*()` inside it.
struct Case {
    ticket: PathBuf,
    rel: String,
    name: Option<String>,
}

impl Case {
    fn id(&self) -> String {
        match &self.name {
            Some(n) => format!("{}::{n}", self.rel),
            None => self.rel.clone(),
        }
    }
}

/// Ticket text with its `depart` block replaced by a call to `name`.
fn named_entry(text: &str, depart: Option<(usize, usize)>, name: &str) -> String {
    let call = format!("depart {{ {name}(); }}");
    match depart {
        Some((a, b)) if a <= b && b <= text.len() && text.is_char_boundary(a) && text.is_char_boundary(b) => {
            format!("{}{call}{}", &text[..a], &text[b..])
        }
        _ => format!("{text}\n{call}\n"),
    }
}

/// Run `exe`, killing it once `timeout` seconds have passed.
fn run_with_timeout(exe: &Path, timeout: u64) -> Result<(), String> {
    use std::io::Read;
    use std::time::{Duration, Instant};
    let mut child = Command::new(exe)
        .stdout(std::process::Stdio::null())
        .stderr(std::process::Stdio::piped())
        .spawn()
        .map_err(|e| format!("could not run: {e}"))?;
    // Drain stderr on a thread so a chatty test cannot block on a full pipe.
    let mut pipe = child.stderr.take();
    let reader = std::thread::spawn(move || {
        let mut buf = Vec::new();
        if let Some(p) = pipe.as_mut() {
            let _ = p.read_to_end(&mut buf);
        }
        buf
    });
    let deadline = Instant::now() + Duration::from_secs(timeout);
    let status = loop {
        match child.try_wait().map_err(|e| e.to_string())? {
            Some(s) => break s,
            None if Instant::now() >= deadline => {
                let _ = child.kill();
                let _ = child.wait();
                return Err(format!("timed out after {timeout}s"));
            }
            None => std::thread::sleep(Duration::from_millis(10)),
        }
    };
    let stderr = reader.join().unwrap_or_default();
    if status.success() {
        Ok(())
    } else {
        Err(format!(
            "exited with {}\n{}",
            status.code().map_or("a signal".into(), |c| c.to_string()),
            String::from_utf8_lossy(&stderr).trim_end()
        ))
    }
}

fn cmd_test(o: &Opts) -> ExitCode {
    let p = match find_project() {
        Ok(p) => p,
        Err(e) => return tool_error(e),
    };
    let mut tickets = Vec::new();
    find_tickets(&p.root.join("tests"), &mut tickets);
    let json = o.report.format == MessageFormat::Json;
    if tickets.is_empty() {
        if !json {
            eprintln!("No tickets found under tests/. Add a `.ticket` file containing a `depart` block.");
        }
        return ExitCode::SUCCESS;
    }
    let (opt, prof) = profile(o);
    let work = p.root.join(BUILD_DIR).join(prof).join("tickets");
    let quiet = Opts { quiet: true, ..clone_opts(o) };
    let progress = Progress { o: &quiet };
    let (mut passed, mut failed) = (0, 0);

    // A ticket with named tests runs each in its own executable; otherwise
    // its `depart` block is the single case.
    let mut cases = Vec::new();
    let mut texts = std::collections::HashMap::new();
    for t in &tickets {
        let rel = t.strip_prefix(&p.root).unwrap_or(t).to_string_lossy().replace('\\', "/");
        let Ok(checked) = check_entry(&quiet, &p, &progress, t) else {
            if o.positional.is_empty() || o.positional.iter().any(|f| rel.contains(f.as_str())) {
                failed += 1;
                report_case(json, &rel, &Err("did not compile".into()));
            }
            continue;
        };
        let (names, depart) = checked.named_tests();
        if names.is_empty() {
            cases.push(Case { ticket: t.clone(), rel, name: None });
        } else {
            texts.insert(t.clone(), (std::fs::read_to_string(t).unwrap_or_default(), depart));
            cases.extend(names.into_iter().map(|n| Case { ticket: t.clone(), rel: rel.clone(), name: Some(n) }));
        }
    }
    let total = cases.len();
    cases.retain(|c| o.positional.is_empty() || o.positional.iter().any(|f| c.id().contains(f.as_str())));
    let filtered = total - cases.len();
    if !json {
        eprintln!("Checking {} test(s)\n", cases.len());
    }
    for c in &cases {
        let id = c.id();
        let stem = id.trim_end_matches(".ticket").replace(['/', '\\', ':', '.'], "_");
        let result: Result<(), String> = (|| {
            let checked = match &c.name {
                None => check_entry(&quiet, &p, &progress, &c.ticket).map_err(|_| "did not compile".to_string())?,
                Some(n) => {
                    let (text, depart) = &texts[&c.ticket];
                    let entry = named_entry(text, *depart, n);
                    let checked = p.check(&c.ticket, entry, &mut |f| std::fs::read_to_string(f).ok());
                    if checked.error_count() > 0 {
                        eprint!("{}", checked.render(o.report));
                        return Err("did not compile".into());
                    }
                    checked
                }
            };
            let exe = work.join(locomotive::exe_name(&stem));
            locomotive::build_executable_configured(
                &checked,
                locomotive::BuildOptions { opt, native_inputs: &p.native_inputs(None), ..Default::default() },
                &work.join("obj"),
                &exe,
            )
            .map_err(|e| e.to_string())?;
            run_with_timeout(&exe, o.timeout)
        })();
        match result {
            Ok(()) => passed += 1,
            Err(_) => failed += 1,
        }
        report_case(json, &id, &result);
    }
    if !json {
        let skipped = if filtered > 0 { format!(", {filtered} filtered out") } else { String::new() };
        eprintln!("\nresult: {passed} passed, {failed} failed{skipped}");
    }
    if failed > 0 {
        ExitCode::from(exit::COMPILE_FAILED)
    } else {
        ExitCode::SUCCESS
    }
}

fn report_case(json: bool, id: &str, result: &Result<(), String>) {
    if json {
        println!("{}", serde_like_json(id, result));
    } else {
        match result {
            Ok(()) => eprintln!("ticket {id} ... punched"),
            Err(e) => eprintln!("ticket {id} ... REJECTED: {e}"),
        }
    }
}

fn json_escape(s: &str) -> String {
    let mut out = String::new();
    for c in s.chars() {
        match c {
            '"' => out.push_str("\\\""),
            '\\' => out.push_str("\\\\"),
            '\n' => out.push_str("\\n"),
            '\r' => out.push_str("\\r"),
            '\t' => out.push_str("\\t"),
            c if (c as u32) < 0x20 => out.push_str(&format!("\\u{:04x}", c as u32)),
            c => out.push(c),
        }
    }
    out
}

fn serde_like_json(ticket: &str, r: &Result<(), String>) -> String {
    match r {
        Ok(()) => format!("{{\"ticket\":\"{}\",\"status\":\"passed\"}}", json_escape(ticket)),
        Err(e) => format!(
            "{{\"ticket\":\"{}\",\"status\":\"failed\",\"reason\":\"{}\"}}",
            json_escape(ticket),
            json_escape(e)
        ),
    }
}

/// Lints whose file lies inside the project, in source order.
fn project_lints(p: &Project, checked: &Checked) -> Vec<locomotive::Lint> {
    checked
        .lints()
        .into_iter()
        .filter(|l| checked.sources.get(l.diagnostic.span.file).path.starts_with(&p.root))
        .collect()
}

fn cmd_lint(o: &Opts) -> ExitCode {
    let p = match find_project() {
        Ok(p) => p,
        Err(e) => return tool_error(e),
    };
    let progress = Progress { o };
    progress.header();
    let mut checked = match check_entry(o, &p, &progress, &p.root.join(ENTRY)) {
        Ok(c) => c,
        Err(code) => return code,
    };
    let lints = project_lints(&p, &checked);
    let fixable = lints.iter().filter(|l| l.fix.is_some()).count();
    checked.diagnostics = lints.into_iter().map(|l| l.diagnostic).collect();
    let rendered = checked.render(o.report).replace(&p.root.to_string_lossy().replace('\\', "/"), ".");
    eprint!("{rendered}");
    let count = checked.diagnostics.len();
    if o.report.format == MessageFormat::Human && !o.quiet {
        match count {
            0 => eprintln!("Inspector found nothing to report."),
            _ => eprintln!("Inspector found {count} issue(s); `train repair` can fix {fixable}."),
        }
    }
    if count > 0 && o.strict {
        ExitCode::from(exit::COMPILE_FAILED)
    } else {
        ExitCode::SUCCESS
    }
}

/// Apply non-overlapping fixes to `text`, last first. Returns how many applied.
fn apply_fixes(text: &mut String, fixes: &mut [locomotive::Fix]) -> usize {
    fixes.sort_by_key(|f| std::cmp::Reverse((f.span.start, f.span.end)));
    let mut applied = 0;
    let mut limit = usize::MAX;
    for f in fixes.iter() {
        let (a, b) = (f.span.start as usize, f.span.end as usize);
        if b > limit || b > text.len() || !text.is_char_boundary(a) || !text.is_char_boundary(b) {
            continue;
        }
        text.replace_range(a..b, &f.replacement);
        limit = a;
        applied += 1;
    }
    applied
}

fn cmd_repair(o: &Opts) -> ExitCode {
    let p = match find_project() {
        Ok(p) => p,
        Err(e) => return tool_error(e),
    };
    let quiet = Opts { quiet: true, ..clone_opts(o) };
    let progress = Progress { o: &quiet };
    let entry = p.root.join(ENTRY);
    let checked = match check_entry(&quiet, &p, &progress, &entry) {
        Ok(c) => c,
        Err(code) => {
            eprintln!("train repair: fix the compile errors above first; nothing was changed.");
            return code;
        }
    };
    let mut by_file: std::collections::BTreeMap<PathBuf, Vec<locomotive::Fix>> = Default::default();
    for l in project_lints(&p, &checked) {
        if let Some(f) = l.fix {
            by_file.entry(checked.sources.get(f.span.file).path.clone()).or_default().push(f);
        }
    }
    let mut edited = std::collections::HashMap::new();
    let mut total = 0;
    for (path, mut fixes) in by_file {
        let mut text = match std::fs::read_to_string(&path) {
            Ok(t) => t,
            Err(e) => return tool_error(format!("cannot read `{}`: {e}", path.display())),
        };
        let n = apply_fixes(&mut text, &mut fixes);
        if n > 0 {
            total += n;
            edited.insert(path, text);
        }
    }
    if edited.is_empty() {
        eprintln!("Nothing to repair.");
        return ExitCode::SUCCESS;
    }
    // Re-check the repaired program before touching any file.
    let entry_text = match edited.get(&entry) {
        Some(t) => t.clone(),
        None => std::fs::read_to_string(&entry).unwrap_or_default(),
    };
    let recheck =
        p.check(&entry, entry_text, &mut |f| edited.get(f).cloned().or_else(|| std::fs::read_to_string(f).ok()));
    if recheck.error_count() > 0 {
        eprint!("{}", recheck.render(o.report));
        eprintln!("train repair: the repairs would break the build, so nothing was changed. Please report this.");
        return ExitCode::from(exit::TOOL_ERROR);
    }
    let dry = o.dry_run;
    for (path, text) in &edited {
        let rel = path.strip_prefix(&p.root).unwrap_or(path).to_string_lossy().replace('\\', "/");
        if dry {
            eprintln!("would repair {rel}");
        } else if let Err(e) = std::fs::write(path, text) {
            return tool_error(format!("cannot write `{}`: {e}", path.display()));
        } else {
            eprintln!("repaired {rel}");
        }
    }
    let verb = if dry { "Would apply" } else { "Applied" };
    eprintln!("{verb} {total} repair(s) in {} file(s).", edited.len());
    ExitCode::SUCCESS
}

/// Train sources under `dir`, recursively and in sorted order.
fn find_sources(dir: &Path, out: &mut Vec<PathBuf>) {
    let Ok(entries) = std::fs::read_dir(dir) else { return };
    let mut entries: Vec<_> = entries.flatten().map(|e| e.path()).collect();
    entries.sort();
    for path in entries {
        if path.is_dir() {
            find_sources(&path, out);
        } else if path.extension().is_some_and(|e| e == "train" || e == "carriage" || e == "ticket") {
            out.push(path);
        }
    }
}

fn cmd_fmt(o: &Opts) -> ExitCode {
    let p = match find_project() {
        Ok(p) => p,
        Err(e) => return tool_error(e),
    };
    let mut files = Vec::new();
    find_sources(&p.root.join("src"), &mut files);
    find_sources(&p.root.join("tests"), &mut files);
    let (mut changed, mut failed) = (0, 0);
    for path in &files {
        let rel = path.strip_prefix(&p.root).unwrap_or(path).to_string_lossy().replace('\\', "/");
        let text = match std::fs::read_to_string(path) {
            Ok(t) => t,
            Err(e) => return tool_error(format!("cannot read `{rel}`: {e}")),
        };
        let formatted = match train_fmt::format(&text) {
            Ok(f) => f,
            Err(e) => {
                eprintln!("train fmt: skipped {rel}: {e}");
                failed += 1;
                continue;
            }
        };
        if formatted == text.replace("\r\n", "\n") {
            continue;
        }
        changed += 1;
        if o.check {
            eprintln!("would reformat {rel}");
        } else if let Err(e) = std::fs::write(path, formatted) {
            return tool_error(format!("cannot write `{rel}`: {e}"));
        } else if !o.quiet {
            eprintln!("formatted {rel}");
        }
    }
    if !o.quiet {
        let verb = if o.check { "need formatting" } else { "reformatted" };
        eprintln!("{} file(s) checked, {changed} {verb}.", files.len());
    }
    if failed > 0 || (o.check && changed > 0) {
        ExitCode::from(exit::COMPILE_FAILED)
    } else {
        ExitCode::SUCCESS
    }
}

fn cmd_doc(o: &Opts) -> ExitCode {
    let p = match find_project() {
        Ok(p) => p,
        Err(e) => return tool_error(e),
    };
    let quiet = Opts { quiet: true, ..clone_opts(o) };
    let progress = Progress { o: &quiet };
    let checked = match check_entry(&quiet, &p, &progress, &p.root.join(ENTRY)) {
        Ok(c) => c,
        Err(code) => return code,
    };
    let mut pages: Vec<doc::Page> = checked
        .modules()
        .iter()
        .filter(|m| checked.sources.get(m.file).path.starts_with(&p.root))
        .map(|m| doc::page(m, &checked.sources.get(m.file).text, m.name == locomotive::ENTRY_MODULE))
        .collect();
    pages.sort_by(|a, b| a.module.cmp(&b.module));
    let out = p.root.join(BUILD_DIR).join("doc");
    if let Err(e) = doc::write(&p.manifest.name, &pages, &out) {
        return tool_error(format!("cannot write `{}`: {e}", out.display()));
    }
    if !o.quiet {
        eprintln!("Documented {} module(s) in {}", pages.len(), out.join("index.html").display());
    }
    ExitCode::SUCCESS
}

/// Summary statistics of `samples`, which must be non-empty.
fn stats(samples: &mut [std::time::Duration]) -> [std::time::Duration; 4] {
    samples.sort();
    let n = samples.len();
    let median = if n % 2 == 1 { samples[n / 2] } else { (samples[n / 2 - 1] + samples[n / 2]) / 2 };
    let mean = samples.iter().sum::<std::time::Duration>() / n as u32;
    [samples[0], median, mean, samples[n - 1]]
}

fn ms(d: std::time::Duration) -> String {
    format!("{:.3}", d.as_secs_f64() * 1000.0)
}

fn cmd_speedtest(o: &Opts) -> ExitCode {
    use std::time::Instant;
    let p = match find_project() {
        Ok(p) => p,
        Err(e) => return tool_error(e),
    };
    let quiet = Opts { quiet: true, ..clone_opts(o) };
    let progress = Progress { o: &quiet };
    let t0 = Instant::now();
    let checked = match check_entry(&quiet, &p, &progress, &p.root.join(ENTRY)) {
        Ok(c) => c,
        Err(code) => return code,
    };
    let frontend = t0.elapsed();
    let out_dir = p.root.join(BUILD_DIR).join("speedtest");
    let exe = out_dir.join(locomotive::exe_name(&p.manifest.name));
    let t1 = Instant::now();
    if let Err(e) = locomotive::build_executable_configured(
        &checked,
        locomotive::BuildOptions {
            opt: OptLevel::Release,
            native_inputs: &p.native_inputs(None),
            ..Default::default()
        },
        &out_dir.join("obj"),
        &exe,
    ) {
        return tool_error(e);
    }
    let backend = t1.elapsed();
    let mut runs = Vec::with_capacity(o.runs as usize);
    for i in 0..o.runs {
        let t = Instant::now();
        let status =
            Command::new(&exe).stdout(std::process::Stdio::null()).stderr(std::process::Stdio::null()).status();
        let took = t.elapsed();
        match status {
            Ok(s) if s.success() => runs.push(took),
            Ok(s) => {
                let code = s.code().map_or("a signal".into(), |c| c.to_string());
                return tool_error(format!("run {} of the program exited with {code}", i + 1));
            }
            Err(e) => return tool_error(format!("could not start `{}`: {e}", exe.display())),
        }
    }
    let [min, median, mean, max] = stats(&mut runs);
    if o.report.format == MessageFormat::Json {
        println!(
            "{{\"frontend_ms\":{},\"build_ms\":{},\"runs\":{},\"min_ms\":{},\"median_ms\":{},\"mean_ms\":{},\"max_ms\":{}}}",
            ms(frontend),
            ms(backend),
            o.runs,
            ms(min),
            ms(median),
            ms(mean),
            ms(max)
        );
    } else {
        println!("Speedometer: {} [release]", p.manifest.name);
        println!("  check (parse, types, ownership)  {:>10} ms", ms(frontend));
        println!("  build (codegen, link)            {:>10} ms", ms(backend));
        println!(
            "  run x{:<4}  min {} ms, median {} ms, mean {} ms, max {} ms",
            o.runs,
            ms(min),
            ms(median),
            ms(mean),
            ms(max)
        );
        println!("Wall-clock times on this machine, including process start-up.");
    }
    ExitCode::SUCCESS
}

/// The first debugger found on `PATH`, with the arguments that precede the
/// program to debug.
fn find_debugger() -> Option<(PathBuf, Vec<String>)> {
    let candidates: &[(&str, &[&str])] = if cfg!(windows) {
        &[("cdb", &["-o"]), ("windbgx", &[]), ("lldb", &["--"]), ("gdb", &["--args"]), ("devenv", &["/DebugExe"])]
    } else {
        &[("lldb", &["--"]), ("gdb", &["--args"])]
    };
    let path = std::env::var_os("PATH")?;
    for (name, args) in candidates {
        for dir in std::env::split_paths(&path) {
            let file = dir.join(format!("{name}{}", std::env::consts::EXE_SUFFIX));
            if file.is_file() {
                return Some((file, args.iter().map(|s| s.to_string()).collect()));
            }
        }
    }
    None
}

/// Conductor: build with debug information and start a native debugger.
fn cmd_debug(o: &Opts) -> ExitCode {
    let quiet_build = Opts { release: false, quiet: o.quiet || !o.verbose, ..clone_opts(o) };
    let exe = match cmd_assemble(&quiet_build) {
        Ok(e) => e,
        Err(code) => return code,
    };
    let (program, mut args) = match &o.debugger {
        Some(cmd) => {
            let mut parts = cmd.split_whitespace().map(str::to_string);
            let Some(program) = parts.next() else { return tool_error("--debugger is empty") };
            (PathBuf::from(program), parts.collect())
        }
        None => match find_debugger() {
            Some(found) => found,
            None => {
                eprintln!(
                    "Built {} with debug information, but no debugger was found on PATH.\n\
                     Install {} or pass --debugger <command>.",
                    exe.display(),
                    if cfg!(windows) { "the Windows debuggers (cdb/WinDbg), LLDB or GDB" } else { "LLDB or GDB" }
                );
                return ExitCode::from(exit::TOOL_ERROR);
            }
        },
    };
    args.push(exe.display().to_string());
    args.extend(o.positional.iter().cloned());
    if !o.quiet {
        eprintln!("Conductor: {} {}", program.display(), args.join(" "));
    }
    match Command::new(&program).args(&args).status() {
        Ok(s) => ExitCode::from(s.code().unwrap_or(1).clamp(0, 255) as u8),
        Err(e) => tool_error(format!("could not start `{}`: {e}", program.display())),
    }
}

/// Depot: check the package, then copy it into the registry.
fn cmd_publish(o: &Opts) -> ExitCode {
    let p = match find_project() {
        Ok(p) => p,
        Err(e) => return tool_error(e),
    };
    // A library is checked by boarding it from a throwaway entry point.
    let lib = p.root.join("src/lib.carriage");
    let module = p.manifest.name.replace('-', "_");
    let mut entries = Vec::new();
    if lib.is_file() {
        entries.push((p.root.join("src/publish-check.train"), format!("board {module};\ndepart {{}}\n")));
    }
    if p.root.join(ENTRY).is_file() {
        entries.push((p.root.join(ENTRY), String::new()));
    }
    if entries.is_empty() {
        return tool_error("nothing to publish: add src/lib.carriage (a library) or src/main.train");
    }
    for (path, text) in entries {
        let text = if text.is_empty() { std::fs::read_to_string(&path).unwrap_or_default() } else { text };
        let checked = locomotive::check_program_with(&path, text, &[p.root.join("src")], &p.packages, &mut |f| {
            std::fs::read_to_string(f).ok()
        });
        if checked.error_count() > 0 {
            eprint!("{}", checked.render(o.report));
            eprintln!("train publish: fix the errors above first; nothing was published.");
            return ExitCode::from(exit::COMPILE_FAILED);
        }
    }
    if o.local {
        if o.registry.is_some() {
            return tool_error("train publish: --local and --registry cannot be combined");
        }
        return match freight::publish(&p.root, &p.manifest) {
            Ok(dir) => {
                eprintln!("Published {} {} to {}", p.manifest.name, p.manifest.version, dir.display());
                ExitCode::SUCCESS
            }
            Err(e) => tool_error(format!("train publish: {e}")),
        };
    }
    let base = match registry::registry_url(o.registry.as_deref()) {
        Ok(b) => b,
        Err(e) => return tool_error(format!("train publish: {e}")),
    };
    match registry::publish_package(&base, &p.root, &p.manifest) {
        Ok(sha) => {
            eprintln!("Published {} {} to {base} (sha256 {sha})", p.manifest.name, p.manifest.version);
            // The README is shown on the package's page. The version is
            // published either way, so a failure here is only reported.
            if let Ok(text) = std::fs::read(p.root.join("README.md")) {
                let sent = if text.len() > registry::README_LIMIT {
                    Err("it is larger than 256 KiB".to_string())
                } else if std::str::from_utf8(&text).is_err() {
                    Err("it is not UTF-8".to_string())
                } else {
                    registry::set_readme(&base, &p.manifest.name, &p.manifest.version, &text)
                };
                if let Err(e) = sent {
                    eprintln!("train publish: warning: README.md was not uploaded: {e}");
                }
            }
            ExitCode::SUCCESS
        }
        Err(e) => tool_error(format!("train publish: {e}")),
    }
}

/// `train login <token> [--registry <url>]`: store the token for a registry.
fn cmd_login(o: &Opts) -> ExitCode {
    let [token] = o.positional.as_slice() else {
        eprintln!("usage: train login <token> [--registry <url>]");
        return ExitCode::from(exit::USAGE);
    };
    let base = match registry::registry_url(o.registry.as_deref()) {
        Ok(b) => b,
        Err(e) => return tool_error(format!("train login: {e}")),
    };
    match registry::login(&base, token) {
        Ok(path) => {
            eprintln!("Token saved for {base} in {}", path.display());
            ExitCode::SUCCESS
        }
        Err(e) => tool_error(format!("train login: {e}")),
    }
}

/// `train logout [--registry <url>]`: forget the token of a registry.
fn cmd_logout(o: &Opts) -> ExitCode {
    if !o.positional.is_empty() {
        eprintln!("usage: train logout [--registry <url>]");
        return ExitCode::from(exit::USAGE);
    }
    let base = match registry::registry_url(o.registry.as_deref()) {
        Ok(b) => b,
        Err(e) => return tool_error(format!("train logout: {e}")),
    };
    match registry::logout(&base) {
        Ok((path, true)) => {
            eprintln!("Token for {base} removed from {}", path.display());
            ExitCode::SUCCESS
        }
        Ok((_, false)) => {
            eprintln!("No token is stored for {base}");
            ExitCode::SUCCESS
        }
        Err(e) => tool_error(format!("train logout: {e}")),
    }
}

/// `manifest` with the dependency `name: "req"` added: inside the
/// `dependencies` table when there is one, else in a new table before the
/// manifest's closing brace. Comments and strings are skipped while looking.
fn add_dependency(manifest: &str, name: &str, req: &str) -> Result<String, String> {
    let b = manifest.as_bytes();
    let (mut i, mut depth) = (0, 0usize);
    let mut table = None; // just after the `{` of `dependencies`
    let mut close = None; // the manifest's closing `}`
    while i < b.len() {
        match b[i] {
            b'/' if b.get(i + 1) == Some(&b'/') => {
                while i < b.len() && b[i] != b'\n' {
                    i += 1;
                }
                continue;
            }
            b'"' => {
                i += 1;
                while i < b.len() && b[i] != b'"' {
                    i += if b[i] == b'\\' { 2 } else { 1 };
                }
            }
            b'{' => {
                depth += 1;
                if depth == 2 && table.is_none() && manifest[..i].trim_end().ends_with("dependencies") {
                    let before = manifest[..i].trim_end();
                    let word = &before[..before.len() - "dependencies".len()];
                    if !word.ends_with(|c: char| c.is_ascii_alphanumeric() || c == '_' || c == '-') {
                        table = Some(i + 1);
                    }
                }
            }
            b'}' => {
                depth = depth.saturating_sub(1);
                if depth == 0 {
                    close = Some(i);
                }
            }
            _ => {}
        }
        i += 1;
    }
    let line = format!("{name}: \"{req}\",");
    let (at, text) = match (table, close) {
        // A table written on one line stays on one line.
        (Some(at), _) if !manifest[at..].trim_start_matches([' ', '\t', '\r']).starts_with(['\n', '/']) => {
            (at, format!(" {line}"))
        }
        (Some(at), _) => (at, format!("\n        {line}")),
        (None, Some(at)) => (at, format!("\n    dependencies {{\n        {line}\n    }}\n")),
        (None, None) => return Err(format!("{MANIFEST} has no closing `}}`")),
    };
    Ok(format!("{}{text}{}", &manifest[..at], &manifest[at..]))
}

/// `train add <name>[@<req>]`: add a registry package to the dependencies.
fn cmd_add(o: &Opts) -> ExitCode {
    let [spec] = o.positional.as_slice() else {
        eprintln!("usage: train add <name>[@<version>] [--registry <url>]");
        return ExitCode::from(exit::USAGE);
    };
    let (name, wanted) = match spec.split_once('@') {
        Some((n, r)) => (n, Some(r)),
        None => (spec.as_str(), None),
    };
    let fail = |e: String| tool_error(format!("train add: {e}"));
    if !registry::valid_name(name) {
        return fail(format!(
            "`{}` is not a package name: use 1 to 64 letters, digits, `-` or `_`, starting with a letter or digit",
            registry::clean(name)
        ));
    }
    if let Some(r) = wanted {
        if !registry::valid_version(r.strip_prefix('^').unwrap_or(r)) {
            return fail(format!("`{}` is not a version: write `{name}@1.2.3` or `{name}@^1.2.3`", registry::clean(r)));
        }
    }
    let (root, text, m) = match find_manifest() {
        Ok(found) => found,
        Err(e) => return tool_error(e),
    };
    if m.dependencies.contains_key(name) {
        return fail(format!("`{name}` is already a dependency; edit {MANIFEST} to change its version"));
    }
    if name == m.name {
        return fail(format!("a package cannot depend on itself (`{name}`)"));
    }
    let base = match registry::registry_url(o.registry.as_deref()) {
        Ok(b) => b,
        Err(e) => return fail(e),
    };
    let remote = match registry::index(&base, name) {
        Ok(r) => r,
        Err(e) => return fail(e),
    };
    if remote.is_empty() {
        return fail(format!("package `{name}` is not in the registry at {base}"));
    }
    // The newest version that is not yanked; an exact version may be yanked.
    let newest = |req: Option<&str>| {
        remote
            .iter()
            .filter(|r| !r.yanked && req.is_none_or(|q| freight::satisfies(&r.version, q).unwrap_or(false)))
            .filter_map(|r| freight::parse_version(&r.version).map(|p| (p, r.version.clone())))
            .max()
            .map(|(_, v)| v)
    };
    let (req, found) = match wanted {
        Some(r) => match newest(Some(r)) {
            Some(v) => (r.to_string(), v),
            None => return fail(format!("no published version of `{name}` matches `{r}` at {base}")),
        },
        None => match newest(None) {
            Some(v) => (format!("^{v}"), v),
            None => return fail(format!("every published version of `{name}` is yanked at {base}")),
        },
    };
    let edited = match add_dependency(&text, name, &req) {
        Ok(t) => t,
        Err(e) => return fail(e),
    };
    match manifest::parse(&edited) {
        Ok(new) if new.dependencies.get(name).and_then(|d| d.version.as_deref()) == Some(req.as_str()) => {}
        _ => return fail(format!("could not add the dependency to {MANIFEST}; add `{name}: \"{req}\"` by hand")),
    }
    if let Err(e) = std::fs::write(root.join(MANIFEST), edited) {
        return fail(format!("cannot write {MANIFEST}: {e}"));
    }
    eprintln!("Added {name} {req} to {MANIFEST} (newest matching version: {found})");
    ExitCode::SUCCESS
}

/// `train search <words...>`: list matching packages of the registry.
fn cmd_search(o: &Opts) -> ExitCode {
    if o.positional.is_empty() {
        eprintln!("usage: train search <words...> [--registry <url>]");
        return ExitCode::from(exit::USAGE);
    }
    let query = o.positional.join(" ");
    let base = match registry::registry_url(o.registry.as_deref()) {
        Ok(b) => b,
        Err(e) => return tool_error(format!("train search: {e}")),
    };
    match registry::search(&base, &query) {
        Ok((found, total)) => {
            if found.is_empty() {
                eprintln!("No package matches `{}` at {base}", registry::clean(&query));
            }
            for f in &found {
                if f.description.is_empty() {
                    println!("{} {}", f.name, f.latest);
                } else {
                    println!("{} {} - {}", f.name, f.latest, f.description);
                }
            }
            if total > found.len() as u64 {
                eprintln!(
                    "{} more at {base}/depot/search?q={}",
                    total - found.len() as u64,
                    registry::percent_encode(&query)
                );
            }
            ExitCode::SUCCESS
        }
        Err(e) => tool_error(format!("train search: {e}")),
    }
}

/// `train yank <version> [--undo]`: withdraw a version of this package.
fn cmd_yank(o: &Opts) -> ExitCode {
    let [version] = o.positional.as_slice() else {
        eprintln!("usage: train yank <version> [--undo] [--registry <url>]");
        return ExitCode::from(exit::USAGE);
    };
    if !registry::valid_version(version) {
        return tool_error(format!(
            "train yank: version `{}` must be exactly major.minor.patch",
            registry::clean(version)
        ));
    }
    let (_, _, m) = match find_manifest() {
        Ok(found) => found,
        Err(e) => return tool_error(e),
    };
    let base = match registry::registry_url(o.registry.as_deref()) {
        Ok(b) => b,
        Err(e) => return tool_error(format!("train yank: {e}")),
    };
    match registry::yank(&base, &m.name, version, o.undo) {
        Ok(()) => {
            eprintln!("{} {} {version} at {base}", if o.undo { "Restored" } else { "Yanked" }, m.name);
            ExitCode::SUCCESS
        }
        Err(e) => tool_error(format!("train yank: {e}")),
    }
}

/// `train owner`, `train owner add <account>`, `train owner remove <account>`.
fn cmd_owner(o: &Opts) -> ExitCode {
    let args: Vec<&str> = o.positional.iter().map(String::as_str).collect();
    let action = match args.as_slice() {
        [] | ["list"] => None,
        ["add", account] => Some((false, *account)),
        ["remove", account] => Some((true, *account)),
        _ => {
            eprintln!("usage: train owner [list | add <account> | remove <account>] [--registry <url>]");
            return ExitCode::from(exit::USAGE);
        }
    };
    let (_, _, m) = match find_manifest() {
        Ok(found) => found,
        Err(e) => return tool_error(e),
    };
    let base = match registry::registry_url(o.registry.as_deref()) {
        Ok(b) => b,
        Err(e) => return tool_error(format!("train owner: {e}")),
    };
    let owners = match action {
        None => registry::owners(&base, &m.name),
        Some((remove, account)) => registry::change_owner(&base, &m.name, account, remove),
    };
    match owners {
        Ok(list) => {
            println!("Owners of {}: {}", m.name, list.join(", "));
            ExitCode::SUCCESS
        }
        Err(e) => tool_error(format!("train owner: {e}")),
    }
}

fn cmd_repl() -> ExitCode {
    let work = match locomotive::private_temp_dir("train-platform") {
        Ok(w) => w,
        Err(e) => return tool_error(format!("cannot create a work directory: {e}")),
    };
    let result = repl::main_loop(&work);
    let _ = std::fs::remove_dir_all(&work);
    match result {
        Ok(()) => ExitCode::SUCCESS,
        Err(e) => tool_error(e.to_string()),
    }
}

fn cmd_clean() -> ExitCode {
    let p = match find_project() {
        Ok(p) => p,
        Err(e) => return tool_error(e),
    };
    let dir = p.root.join(BUILD_DIR);
    // The project root comes from current_dir(). Refuse reparse/symlink
    // ancestors rather than resolving a substituted path before cleanup.
    for ancestor in p.root.ancestors() {
        let meta = match std::fs::symlink_metadata(ancestor) {
            Ok(meta) => meta,
            Err(e) => return tool_error(format!("cannot inspect `{}`: {e}", ancestor.display())),
        };
        let is_link = meta.file_type().is_symlink();
        #[cfg(windows)]
        let is_link = is_link || std::os::windows::fs::MetadataExt::file_attributes(&meta) & 0x400 != 0;
        if is_link {
            return tool_error(format!("cannot clean through linked directory `{}`", ancestor.display()));
        }
    }
    // Unlike Path::exists, symlink_metadata also observes dangling symlinks.
    // std::fs::remove_dir_all does not follow symlinks within a directory
    // tree, or at its root.
    match std::fs::symlink_metadata(&dir) {
        Ok(_) => {
            if let Err(e) = std::fs::remove_dir_all(&dir) {
                return tool_error(format!("cannot remove `{}`: {e}", dir.display()));
            }
        }
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => {}
        Err(e) => return tool_error(format!("cannot inspect `{}`: {e}", dir.display())),
    }
    println!("Yard cleared.");
    ExitCode::SUCCESS
}
