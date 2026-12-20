//! Junction: install and switch between Train toolchains.
//!
//! Toolchains live in `$TRAIN_HOME/toolchains/<name>/bin` (default
//! `~/.train`). The active toolchain is, in order: `$TRAIN_TOOLCHAIN`, the
//! nearest `train-toolchain` file in the current directory or its parents,
//! then the default set with `junction default`.
#![forbid(unsafe_code)]
use std::path::{Path, PathBuf};
use std::process::{Command, ExitCode};

const TOOLS: &[&str] = &["train", "trainc", "signal"];
const PIN_FILE: &str = "train-toolchain";

const HELP: &str = "\
junction: manage Train toolchains

USAGE:
    junction install <dir> [--name <name>]   Copy train, trainc and signal from <dir>
    junction list                            Installed toolchains (* default, > active)
    junction default <name>                  Set the default toolchain
    junction pin <name>                      Write train-toolchain in this directory
    junction which [tool]                    Path of a tool in the active toolchain
    junction run <tool> [args...]            Run a tool from the active toolchain
    junction remove <name>                   Delete an installed toolchain

ENVIRONMENT:
    TRAIN_HOME         Junction's directory (default: ~/.train)
    TRAIN_TOOLCHAIN    Override the active toolchain";

fn main() -> ExitCode {
    let args: Vec<String> = std::env::args().skip(1).collect();
    match run(&args) {
        Ok(code) => code,
        Err(e) => {
            eprintln!("junction: {e}");
            ExitCode::from(2)
        }
    }
}

fn home() -> Result<PathBuf, String> {
    if let Some(h) = std::env::var_os("TRAIN_HOME") {
        return Ok(PathBuf::from(h));
    }
    let user = std::env::var_os(if cfg!(windows) { "USERPROFILE" } else { "HOME" })
        .ok_or("cannot find the home directory; set TRAIN_HOME")?;
    Ok(PathBuf::from(user).join(".train"))
}

fn toolchains() -> Result<PathBuf, String> {
    Ok(home()?.join("toolchains"))
}

fn exe(tool: &str) -> String {
    format!("{tool}{}", std::env::consts::EXE_SUFFIX)
}

fn valid_name(name: &str) -> bool {
    !name.is_empty()
        && !name.starts_with('.')
        && name.chars().all(|c| c.is_ascii_alphanumeric() || matches!(c, '.' | '-' | '_'))
}

fn installed() -> Result<Vec<String>, String> {
    let Ok(entries) = std::fs::read_dir(toolchains()?) else { return Ok(Vec::new()) };
    let mut names: Vec<String> =
        entries.flatten().filter(|e| e.path().is_dir()).map(|e| e.file_name().to_string_lossy().into_owned()).collect();
    names.sort();
    Ok(names)
}

fn default_name() -> Result<Option<String>, String> {
    Ok(std::fs::read_to_string(home()?.join("default")).ok().map(|s| s.trim().to_string()).filter(|s| !s.is_empty()))
}

/// The active toolchain and why it was chosen.
fn active() -> Result<(String, String), String> {
    if let Ok(name) = std::env::var("TRAIN_TOOLCHAIN") {
        return Ok((name, "TRAIN_TOOLCHAIN".into()));
    }
    let cwd = std::env::current_dir().map_err(|e| e.to_string())?;
    for dir in cwd.ancestors() {
        let pin = dir.join(PIN_FILE);
        if let Ok(text) = std::fs::read_to_string(&pin) {
            let name = text.trim().to_string();
            if name.is_empty() {
                return Err(format!("{} is empty", pin.display()));
            }
            return Ok((name, pin.display().to_string()));
        }
    }
    match default_name()? {
        Some(name) => Ok((name, "default".into())),
        None => Err("no toolchain is active: run `junction install <dir>` and `junction default <name>`".into()),
    }
}

fn tool_path(tool: &str) -> Result<PathBuf, String> {
    if !TOOLS.contains(&tool) {
        return Err(format!("unknown tool `{tool}`; Junction manages {}", TOOLS.join(", ")));
    }
    let (name, why) = active()?;
    let path = toolchains()?.join(&name).join("bin").join(exe(tool));
    if !path.is_file() {
        return Err(format!("toolchain `{name}` (from {why}) has no `{tool}`; is it installed?"));
    }
    Ok(path)
}

fn require_installed(name: &str) -> Result<(), String> {
    if installed()?.iter().any(|n| n == name) {
        Ok(())
    } else {
        Err(format!("toolchain `{name}` is not installed; see `junction list`"))
    }
}

/// `train X.Y.Z` from `train version`.
fn version_of(train: &Path) -> Option<String> {
    let out = Command::new(train).arg("version").output().ok()?;
    let text = String::from_utf8(out.stdout).ok()?;
    text.lines().next()?.strip_prefix("train ").map(|v| v.trim().to_string())
}

/// Directories installed beside `bin/`: the standard library and the core library.
const LIBRARIES: &[&str] = &["railway", "core"];

fn copy_tree(from: &Path, to: &Path) -> std::io::Result<()> {
    std::fs::create_dir_all(to)?;
    for entry in std::fs::read_dir(from)? {
        let entry = entry?;
        let target = to.join(entry.file_name());
        if entry.file_type()?.is_dir() {
            copy_tree(&entry.path(), &target)?;
        } else {
            std::fs::copy(entry.path(), target)?;
        }
    }
    Ok(())
}

fn install(dir: &Path, name: Option<&str>) -> Result<String, String> {
    let train = dir.join(exe("train"));
    if !train.is_file() {
        return Err(format!("`{}` not found; point at a directory containing the built tools", train.display()));
    }
    let name = match name {
        Some(n) => n.to_string(),
        None => version_of(&train).ok_or("could not read `train version`; pass --name")?,
    };
    if !valid_name(&name) {
        return Err(format!("invalid toolchain name `{name}`: use letters, digits, `.`, `-` and `_`"));
    }
    let target = toolchains()?.join(&name);
    let staging = toolchains()?.join(format!(".{name}.partial"));
    let _ = std::fs::remove_dir_all(&staging);
    std::fs::create_dir_all(staging.join("bin")).map_err(|e| e.to_string())?;
    let mut copied = Vec::new();
    for tool in TOOLS {
        let from = dir.join(exe(tool));
        if from.is_file() {
            std::fs::copy(&from, staging.join("bin").join(exe(tool)))
                .map_err(|e| format!("copying {}: {e}", from.display()))?;
            copied.push(*tool);
        }
    }
    // Railway and the core library live next to `bin/` as `lib/train/<name>`, where
    // trainc finds them (`../lib/train/<name>` from its own directory).
    for lib in LIBRARIES {
        // An unpacked release (`bin/` beside `lib/train/`), tools with the library
        // beside them, or `target/release` of a source checkout.
        let found =
            [dir.join("..").join("lib").join("train").join(lib), dir.join(lib), dir.join("..").join("..").join(lib)]
                .into_iter()
                .find(|c| c.join(format!("{lib}.toml")).is_file());
        if let Some(from) = found {
            copy_tree(&from, &staging.join("lib").join("train").join(lib))
                .map_err(|e| format!("copying {}: {e}", from.display()))?;
            copied.push(lib);
        }
    }
    // Replace atomically enough: an interrupted install leaves only `.partial`.
    let _ = std::fs::remove_dir_all(&target);
    std::fs::rename(&staging, &target).map_err(|e| e.to_string())?;
    if default_name()?.is_none() {
        std::fs::write(home()?.join("default"), &name).map_err(|e| e.to_string())?;
    }
    Ok(format!("installed `{name}` ({})", copied.join(", ")))
}

fn run(args: &[String]) -> Result<ExitCode, String> {
    let arg = |i: usize, what: &str| args.get(i).map(String::as_str).ok_or(format!("missing {what}\n\n{HELP}"));
    match args.first().map(String::as_str) {
        None | Some("help" | "--help" | "-h") => println!("{HELP}"),
        Some("install") => {
            let dir = arg(1, "<dir>")?;
            let name = match args.get(2).map(String::as_str) {
                Some("--name") => Some(arg(3, "<name>")?),
                Some(other) => return Err(format!("unexpected argument `{other}`")),
                None => None,
            };
            println!("{}", install(Path::new(dir), name)?);
        }
        Some("list") => {
            let default = default_name()?;
            let active = active().ok().map(|a| a.0);
            let names = installed()?;
            if names.is_empty() {
                println!("no toolchains installed");
            }
            for n in names.iter().filter(|n| !n.starts_with('.')) {
                let d = if default.as_deref() == Some(n) { "*" } else { " " };
                let a = if active.as_deref() == Some(n) { ">" } else { " " };
                println!("{a}{d} {n}");
            }
        }
        Some("default") => {
            let name = arg(1, "<name>")?;
            require_installed(name)?;
            std::fs::write(home()?.join("default"), name).map_err(|e| e.to_string())?;
            println!("default toolchain is now `{name}`");
        }
        Some("pin") => {
            let name = arg(1, "<name>")?;
            require_installed(name)?;
            std::fs::write(PIN_FILE, format!("{name}\n")).map_err(|e| e.to_string())?;
            println!("pinned `{name}` in {PIN_FILE}");
        }
        Some("which") => println!("{}", tool_path(args.get(1).map_or("train", String::as_str))?.display()),
        Some("run") => {
            let path = tool_path(arg(1, "<tool>")?)?;
            let status =
                Command::new(&path).args(&args[2..]).status().map_err(|e| format!("{}: {e}", path.display()))?;
            return Ok(ExitCode::from(status.code().unwrap_or(1).clamp(0, 255) as u8));
        }
        Some("remove") => {
            let name = arg(1, "<name>")?;
            require_installed(name)?;
            std::fs::remove_dir_all(toolchains()?.join(name)).map_err(|e| e.to_string())?;
            if default_name()?.as_deref() == Some(name) {
                let _ = std::fs::remove_file(home()?.join("default"));
            }
            println!("removed `{name}`");
        }
        Some(other) => return Err(format!("unknown command `{other}`\n\n{HELP}")),
    }
    Ok(ExitCode::SUCCESS)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn toolchain_names() {
        assert!(valid_name("0.1.12"));
        assert!(valid_name("nightly-2026_12"));
        assert!(!valid_name(""));
        assert!(!valid_name(".hidden"));
        assert!(!valid_name("../escape"));
        assert!(!valid_name("a/b"));
    }
}
