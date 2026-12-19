//! `train`: the Train command-line interface.

mod manifest;

use std::io::IsTerminal;
use std::path::{Path, PathBuf};
use std::process::{Command, ExitCode};

use locomotive::{Checked, MessageFormat, OptLevel, ReportOptions};
use train_diagnostics::Style;

const MANIFEST: &str = "manifest.freight";
const ENTRY: &str = "src/main.train";
const BUILD_DIR: &str = "build";

/// Exit codes shared by every command.
mod exit {
    pub const COMPILE_FAILED: u8 = 1;
    pub const TOOL_ERROR: u8 = 2;
    pub const NOT_IMPLEMENTED: u8 = 3;
    pub const USAGE: u8 = 64;
}

const HELP: &str = "\
Train — Write safe code. Stay on track. Never derail.

USAGE:
    train <COMMAND> [OPTIONS]

COMMANDS:
    new <name>           Create a new project in a new directory
    init                 Create a project in the current directory
    depart  (run)        Build and run the project
    assemble (build)     Build a standalone executable
    inspect (check)      Check the project for errors without building
    test                 Compile and run every .ticket file under tests/
    clean                Remove build output
    version              Print version information
    help                 Print this message

NOT YET IMPLEMENTED (see ROADMAP.md):
    repair, fmt, lint, speedtest, doc, repl

OPTIONS:
    --release                  Build with optimisations (assemble, depart, test)
    --target <triple>          Target platform (only the host is supported)
    --verbose, -v              Show each compiler stage
    --quiet, -q                Hide progress output
    --professional             Plain diagnostic headings, no railway theme
    --message-format <fmt>     human (default) or json
    --color <when>             auto (default), always or never
    --strict                   Treat warnings as errors (inspect)

EXIT CODES:
    0 success, 1 compile errors or failed tests, 2 tool or environment error,
    3 command not implemented yet, 64 usage error. `depart` exits with the
    program's own exit code.";

struct Opts {
    release: bool,
    verbose: bool,
    quiet: bool,
    strict: bool,
    report: ReportOptions,
    target: Option<String>,
    positional: Vec<String>,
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
    let opts = match parse_opts(&args[1..]) {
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
        "clean" => cmd_clean(),
        "version" | "--version" | "-V" => {
            println!("train {v}\nLocomotive compiler {v}", v = locomotive::VERSION);
            ExitCode::SUCCESS
        }
        "help" | "--help" | "-h" => {
            println!("{HELP}");
            ExitCode::SUCCESS
        }
        "repair" | "fmt" | "lint" | "speedtest" | "doc" | "repl" => {
            eprintln!("train: `{cmd}` is not implemented yet. See ROADMAP.md for planned tooling.");
            ExitCode::from(exit::NOT_IMPLEMENTED)
        }
        other => {
            eprintln!("train: unknown command `{other}`\nRun `train help` for usage.");
            ExitCode::from(exit::USAGE)
        }
    }
}

fn parse_opts(args: &[String]) -> Result<Opts, String> {
    let mut o = Opts {
        release: false,
        verbose: false,
        quiet: false,
        strict: false,
        report: ReportOptions {
            format: MessageFormat::Human,
            style: Style::Themed,
            color: std::io::stderr().is_terminal() && std::env::var_os("NO_COLOR").is_none(),
        },
        target: None,
        positional: Vec::new(),
    };
    let mut it = args.iter();
    while let Some(a) = it.next() {
        match a.as_str() {
            "--release" => o.release = true,
            "--verbose" | "-v" => o.verbose = true,
            "--quiet" | "-q" => o.quiet = true,
            "--strict" => o.strict = true,
            "--all" => {} // `train test` already runs every ticket.
            "--professional" => o.report.style = Style::Professional,
            "--target" => o.target = Some(it.next().ok_or("--target needs a value")?.clone()),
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
            s if s.starts_with('-') => return Err(format!("unknown option `{s}`")),
            s => o.positional.push(s.to_string()),
        }
    }
    if o.report.format == MessageFormat::Json {
        o.quiet = true;
    }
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
    root: PathBuf,
    manifest: manifest::Manifest,
}

impl Project {
    fn native_inputs(&self) -> Vec<PathBuf> {
        self.manifest.native.values().map(|path| self.root.join(path)).collect()
    }
}

fn find_project() -> Result<Project, String> {
    let cwd = std::env::current_dir().map_err(|e| e.to_string())?;
    let root = cwd
        .ancestors()
        .find(|d| d.join(MANIFEST).is_file())
        .ok_or_else(|| {
            format!("no `{MANIFEST}` found in this directory or any parent. Create a project with `train new <name>`.")
        })?
        .to_path_buf();
    let text = std::fs::read_to_string(root.join(MANIFEST)).map_err(|e| format!("cannot read {MANIFEST}: {e}"))?;
    let manifest = manifest::parse(&text).map_err(|e| format!("{MANIFEST}: {e}"))?;
    if let Some(dep) = manifest.dependencies.keys().next() {
        return Err(format!(
            "{MANIFEST}: dependency `{dep}` cannot be loaded: dependencies are not supported yet (Freight arrives in v0.5.0)"
        ));
    }
    Ok(Project { root, manifest })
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
    let checked = match locomotive::check_file_with(path, &[p.root.join("src")]) {
        Ok(c) => c,
        Err(e) => return Err(tool_error(e)),
    };
    let rendered = checked.render(o.report);
    let rendered = rendered.replace(&p.root.to_string_lossy().replace('\\', "/"), ".");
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

/// Build the project; returns the executable path.
fn cmd_assemble(o: &Opts) -> Result<PathBuf, ExitCode> {
    check_target(o)?;
    let p = find_project().map_err(tool_error)?;
    let progress = Progress { o };
    progress.header();
    let checked = check_entry(o, &p, &progress, &p.root.join(ENTRY))?;
    let (opt, prof) = profile(o);
    let out_dir = p.root.join(BUILD_DIR).join(prof);
    let exe = out_dir.join(locomotive::exe_name(&p.manifest.name));
    locomotive::build_executable_configured(
        &checked,
        locomotive::BuildOptions { opt, native_inputs: &p.native_inputs(), ..Default::default() },
        &out_dir.join("obj"),
        &exe,
    )
    .map_err(tool_error)?;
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
    let exe = match cmd_assemble(&quiet_build) {
        Ok(e) => e,
        Err(code) => return code,
    };
    match Command::new(&exe).status() {
        Ok(s) => match s.code() {
            Some(c) => ExitCode::from(c.clamp(0, 255) as u8),
            None => tool_error("the program was terminated by a signal"),
        },
        Err(e) => tool_error(format!("could not start `{}`: {e}", exe.display())),
    }
}

fn clone_opts(o: &Opts) -> Opts {
    Opts { positional: o.positional.clone(), target: o.target.clone(), ..*o }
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
    if !json {
        eprintln!("Checking {} ticket(s)\n", tickets.len());
    }
    for t in &tickets {
        let rel = t.strip_prefix(&p.root).unwrap_or(t).to_string_lossy().replace('\\', "/");
        let stem = rel.trim_end_matches(".ticket").replace(['/', '\\'], "_");
        let result: Result<(), String> = (|| {
            let checked = check_entry(&quiet, &p, &progress, t).map_err(|_| "did not compile".to_string())?;
            let exe = work.join(locomotive::exe_name(&stem));
            locomotive::build_executable_configured(
                &checked,
                locomotive::BuildOptions { opt, native_inputs: &p.native_inputs(), ..Default::default() },
                &work.join("obj"),
                &exe,
            )
            .map_err(|e| e.to_string())?;
            let out = Command::new(&exe).output().map_err(|e| format!("could not run: {e}"))?;
            if out.status.success() {
                Ok(())
            } else {
                Err(format!(
                    "exited with {}\n{}",
                    out.status.code().map_or("a signal".into(), |c| c.to_string()),
                    String::from_utf8_lossy(&out.stderr).trim_end()
                ))
            }
        })();
        if json {
            println!("{}", serde_like_json(&rel, &result));
        }
        match result {
            Ok(()) => {
                passed += 1;
                if !json {
                    eprintln!("ticket {rel} ... punched");
                }
            }
            Err(e) => {
                failed += 1;
                if !json {
                    eprintln!("ticket {rel} ... REJECTED: {e}");
                }
            }
        }
    }
    if !json {
        eprintln!("\nresult: {passed} passed, {failed} failed");
    }
    if failed > 0 {
        ExitCode::from(exit::COMPILE_FAILED)
    } else {
        ExitCode::SUCCESS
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

fn cmd_clean() -> ExitCode {
    let p = match find_project() {
        Ok(p) => p,
        Err(e) => return tool_error(e),
    };
    let dir = p.root.join(BUILD_DIR);
    if dir.exists() {
        if let Err(e) = std::fs::remove_dir_all(&dir) {
            return tool_error(format!("cannot remove `{}`: {e}", dir.display()));
        }
    }
    println!("Yard cleared.");
    ExitCode::SUCCESS
}
