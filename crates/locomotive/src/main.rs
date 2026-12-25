//! `trainc`: compile a single Train source file to a native executable.
//!
//! Usage: trainc <file.train> [-o <output>] [--release] [--check]
//!               [--message-format human|json] [--style themed|professional]
//!               [--color auto|always|never] [--railway <dir>] [--core <dir>] [--no-railway] [--no-core] [--unstable-raw]
#![forbid(unsafe_code)]

use std::io::IsTerminal;
use std::path::PathBuf;
use std::process::ExitCode;

use locomotive::{MessageFormat, OptLevel, ReportOptions};
use train_diagnostics::Style;

const USAGE: &str = "usage: trainc <file.train> [-o <output>] [--release] [--check] \
[--target <triple>] [--emit exe|lib|obj|tir] [--header <file>] [-g] [--link <object-or-library>]... [--link-lib <name>]... [--backend ast|tir] [--message-format human|json] [--style themed|professional] \
[--color auto|always|never] [--railway <dir>] [--core <dir>] [--no-railway] [--no-core] [--unstable-raw]";

fn main() -> ExitCode {
    locomotive::with_compiler_stack(run)
}

fn run() -> ExitCode {
    let mut input = None;
    let mut output = None;
    let mut opt = OptLevel::Debug;
    let mut check_only = false;
    let mut target: Option<String> = None;
    let mut emit_obj = false;
    let mut emit_tir = false;
    let mut header: Option<PathBuf> = None;
    let mut debug_info = false;
    let mut backend = train_codegen::Backend::default();
    let mut native_inputs = Vec::new();
    let mut format = MessageFormat::Human;
    let mut style = Style::Themed;
    let mut color = std::io::stderr().is_terminal() && std::env::var_os("NO_COLOR").is_none();
    let mut libs = locomotive::LibraryOptions::default();
    let mut args = std::env::args().skip(1);
    while let Some(a) = args.next() {
        match a.as_str() {
            "--railway" => match args.next() {
                Some(d) if !d.is_empty() => libs.railway = Some(PathBuf::from(d)),
                _ => return usage(),
            },
            "--core" => match args.next() {
                Some(d) if !d.is_empty() => libs.core = Some(PathBuf::from(d)),
                _ => return usage(),
            },
            "--no-railway" => libs.no_railway = true,
            "--no-core" => libs.no_core = true,
            "--unstable-raw" => libs.unstable_raw = true,
            "-o" => output = args.next().map(PathBuf::from),
            "--release" => opt = OptLevel::Release,
            "--check" => check_only = true,
            "-g" => debug_info = true,
            "--link-lib" => match args.next() {
                Some(name) if !name.is_empty() => native_inputs.push(PathBuf::from(format!("lib:{name}"))),
                _ => return usage(),
            },
            "--link" => match args.next() {
                Some(path) if !path.is_empty() => native_inputs.push(PathBuf::from(path)),
                _ => return usage(),
            },
            "--backend" => match args.next().as_deref() {
                Some("ast") => backend = train_codegen::Backend::Ast,
                Some("tir") => backend = train_codegen::Backend::Tir,
                _ => return usage(),
            },
            "--target" => match args.next() {
                Some(t) => target = Some(t),
                None => return usage(),
            },
            "--emit" => match args.next().as_deref() {
                Some("obj") => emit_obj = true,
                Some("tir") => emit_tir = true,
                Some("lib") => libs.library = true,
                Some("exe") => emit_obj = false,
                _ => return usage(),
            },
            "--header" => match args.next() {
                Some(path) if !path.is_empty() => header = Some(PathBuf::from(path)),
                _ => return usage(),
            },
            "--message-format" => match args.next().as_deref() {
                Some("json") => format = MessageFormat::Json,
                Some("human") => format = MessageFormat::Human,
                _ => return usage(),
            },
            "--style" => match args.next().as_deref() {
                Some("themed") => style = Style::Themed,
                Some("professional") => style = Style::Professional,
                _ => return usage(),
            },
            "--color" => match args.next().as_deref() {
                Some("always") => color = true,
                Some("never") => color = false,
                Some("auto") => {}
                _ => return usage(),
            },
            "--version" | "-V" => {
                println!("trainc (Locomotive) {}", locomotive::VERSION);
                return ExitCode::SUCCESS;
            }
            "--help" | "-h" => {
                println!("{USAGE}");
                return ExitCode::SUCCESS;
            }
            _ if input.is_none() && !a.starts_with('-') => input = Some(PathBuf::from(a)),
            _ => return usage(),
        }
    }
    let Some(input) = input else { return usage() };
    if !native_inputs.is_empty() && (check_only || emit_obj || emit_tir) {
        eprintln!("trainc: --link requires executable output");
        return ExitCode::from(64);
    }

    let library = libs.library;
    if library && (emit_obj || emit_tir) {
        eprintln!("trainc: --emit takes one kind of output");
        return ExitCode::from(64);
    }
    if header.is_some() && (!library || check_only) {
        eprintln!("trainc: --header requires --emit lib");
        return ExitCode::from(64);
    }

    // Carriage variants follow the target (D-101).
    libs.platform = target.as_deref().map(|t| locomotive::platform_of_target(t).to_string());
    locomotive::set_library_options(libs);
    let checked = match locomotive::check_file(&input) {
        Ok(c) => c,
        Err(e) => {
            eprintln!("trainc: {e}");
            return ExitCode::from(2);
        }
    };
    eprint!("{}", checked.render(ReportOptions { format, style, color }));
    if checked.error_count() > 0 {
        return ExitCode::FAILURE;
    }
    if check_only {
        return ExitCode::SUCCESS;
    }
    let stem = input.file_stem().unwrap_or_default().to_string_lossy().into_owned();
    let output = output.unwrap_or_else(|| {
        PathBuf::from(if library {
            locomotive::library_name(&stem, target.as_deref())
        } else {
            locomotive::exe_name(&stem)
        })
    });
    if emit_tir {
        return match locomotive::build_tir(&checked) {
            Ok(tir) => {
                print!("{}", train_tir::print(&tir));
                ExitCode::SUCCESS
            }
            Err(e) => {
                eprintln!("trainc: {e}");
                ExitCode::from(2)
            }
        };
    }
    if emit_obj {
        return match locomotive::emit_object_backend(&checked, opt, target.as_deref(), debug_info, backend) {
            Ok(bytes) => match std::fs::write(&output, bytes) {
                Ok(()) => ExitCode::SUCCESS,
                Err(e) => {
                    eprintln!("trainc: cannot write {}: {e}", output.display());
                    ExitCode::from(2)
                }
            },
            Err(e) => {
                eprintln!("trainc: {e}");
                ExitCode::from(2)
            }
        };
    }
    let work = match locomotive::private_temp_dir("trainc") {
        Ok(w) => w,
        Err(e) => {
            eprintln!("trainc: cannot create a work directory: {e}");
            return ExitCode::from(2);
        }
    };
    let result = locomotive::build_executable_configured(
        &checked,
        locomotive::BuildOptions {
            opt,
            target: target.as_deref(),
            debug_info,
            backend,
            native_inputs: &native_inputs,
            library,
        },
        &work,
        &output,
    );
    let _ = std::fs::remove_dir_all(&work);
    let result = result.map_err(|e| e.to_string()).and_then(|()| match &header {
        Some(path) => std::fs::write(path, locomotive::c_header(&checked, &stem))
            .map_err(|e| format!("cannot write {}: {e}", path.display())),
        None => Ok(()),
    });
    match result {
        Ok(()) => ExitCode::SUCCESS,
        Err(e) => {
            eprintln!("trainc: {e}");
            ExitCode::from(2)
        }
    }
}

fn usage() -> ExitCode {
    eprintln!("{USAGE}");
    ExitCode::from(64)
}
