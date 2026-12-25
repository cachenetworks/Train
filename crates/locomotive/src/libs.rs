//! External library discovery: the core library (prelude) and Railway.
//!
//! Neither library is embedded in the compiler. Each is a directory holding a
//! manifest (`railway.toml` / `core.toml`) and `.carriage` sources, found at
//! run time in this order:
//!
//! 1. the `--railway <dir>` / `--core <dir>` flag,
//! 2. the `TRAIN_RAILWAY` / `TRAIN_CORE` environment variable,
//! 3. `railway/` (`core/`) next to the executable, then
//!    `../lib/train/railway` (`../lib/train/core`) relative to it,
//! 4. the repository copy of the directory, located relative to the compiler's
//!    source tree, but only if it exists on disk when the compiler runs.

use std::path::{Path, PathBuf};
use std::sync::Mutex;

/// Which library a directory holds.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Library {
    Core,
    Railway,
}

impl Library {
    fn dir_name(self) -> &'static str {
        match self {
            Library::Core => "core",
            Library::Railway => "railway",
        }
    }
    fn title(self) -> &'static str {
        match self {
            Library::Core => "core library",
            Library::Railway => "Railway",
        }
    }
    fn flag(self) -> &'static str {
        match self {
            Library::Core => "--core",
            Library::Railway => "--railway",
        }
    }
    fn env(self) -> &'static str {
        match self {
            Library::Core => "TRAIN_CORE",
            Library::Railway => "TRAIN_RAILWAY",
        }
    }
    fn manifest(self) -> &'static str {
        match self {
            Library::Core => "core.toml",
            Library::Railway => "railway.toml",
        }
    }
}

/// Where the compiler should look for its libraries.
#[derive(Clone, Debug, Default)]
pub struct LibraryOptions {
    /// `--railway <dir>`.
    pub railway: Option<PathBuf>,
    /// `--core <dir>`.
    pub core: Option<PathBuf>,
    /// `--no-railway`: reject every `board railway.*`.
    pub no_railway: bool,
    /// `--no-core`: do not load the core prelude (RFC 0004).
    pub no_core: bool,
    /// `--unstable-raw`: allow the raw storage primitives outside the core
    /// library (RFC 0004).
    pub unstable_raw: bool,
    /// The program is a library: it needs no `depart` block (D-113).
    pub library: bool,
    /// The platform whose carriage variants are loaded (`windows`, `macos`
    /// or `linux`; D-101). `None` is the platform the compiler runs on.
    pub platform: Option<String>,
}

/// The name carriage variants use for the platform the compiler runs on.
pub fn host_platform() -> &'static str {
    if cfg!(windows) {
        "windows"
    } else if cfg!(target_os = "macos") {
        "macos"
    } else {
        "linux"
    }
}

/// The platform name of a target triple, as carriage variants spell it.
pub fn platform_of_target(triple: &str) -> &'static str {
    if triple.contains("windows") {
        "windows"
    } else if triple.contains("apple") || triple.contains("darwin") {
        "macos"
    } else {
        "linux"
    }
}

/// `dir/name.carriage` is replaced by `dir/name.<platform>.carriage` when
/// that file exists (D-101).
pub fn platform_variant(path: PathBuf, platform: &str) -> PathBuf {
    if let (Some(stem), Some("carriage")) =
        (path.file_stem().and_then(|s| s.to_str()), path.extension().and_then(|e| e.to_str()))
    {
        let variant = path.with_file_name(format!("{stem}.{platform}.carriage"));
        if variant.is_file() {
            return variant;
        }
    }
    path
}

static OPTIONS: Mutex<Option<LibraryOptions>> = Mutex::new(None);

/// Set the process-wide library options (used by the command-line front ends).
pub fn set_library_options(options: LibraryOptions) {
    *OPTIONS.lock().unwrap_or_else(|e| e.into_inner()) = Some(options);
}

/// The process-wide library options (default: discovery, Railway enabled).
pub fn library_options() -> LibraryOptions {
    OPTIONS.lock().unwrap_or_else(|e| e.into_inner()).clone().unwrap_or_default()
}

/// Inputs to discovery, separated out so every rule can be tested.
#[derive(Clone, Debug, Default)]
pub struct SearchPlaces {
    pub flag: Option<PathBuf>,
    pub env: Option<PathBuf>,
    pub exe_dir: Option<PathBuf>,
    pub dev_root: Option<PathBuf>,
}

impl SearchPlaces {
    /// The places for this process.
    pub fn for_process(lib: Library, flag: Option<&Path>) -> SearchPlaces {
        SearchPlaces {
            flag: flag.map(Path::to_path_buf),
            env: std::env::var_os(lib.env()).filter(|v| !v.is_empty()).map(PathBuf::from),
            exe_dir: std::env::current_exe().ok().and_then(|e| e.parent().map(Path::to_path_buf)),
            // `crates/locomotive` -> repository root.
            dev_root: Path::new(env!("CARGO_MANIFEST_DIR")).parent().and_then(Path::parent).map(Path::to_path_buf),
        }
    }
}

/// Why a library directory could not be used.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct LibraryError {
    pub message: String,
    pub help: String,
}

fn not_found(lib: Library) -> LibraryError {
    LibraryError {
        message: format!("the {} was not found", lib.title()),
        help: format!(
            "Pass `{} <dir>`, set `{}`, or install `{}/` next to the trainc executable (or in `../lib/train/{}`).",
            lib.flag(),
            lib.env(),
            lib.dir_name(),
            lib.dir_name()
        ),
    }
}

/// Find the directory for `lib`, applying the discovery order.
pub fn locate(lib: Library, places: &SearchPlaces) -> Result<PathBuf, LibraryError> {
    let explicit = |dir: &Path, origin: String| {
        if dir.is_dir() {
            Ok(dir.to_path_buf())
        } else {
            Err(LibraryError {
                message: format!("the {} directory `{}` ({origin}) does not exist", lib.title(), dir.display()),
                help: format!("Point {} at a directory containing `{}`.", origin_name(lib, &origin), lib.manifest()),
            })
        }
    };
    if let Some(dir) = &places.flag {
        return explicit(dir, format!("from `{}`", lib.flag()));
    }
    if let Some(dir) = &places.env {
        return explicit(dir, format!("from `{}`", lib.env()));
    }
    let mut candidates = Vec::new();
    if let Some(exe) = &places.exe_dir {
        candidates.push(exe.join(lib.dir_name()));
        candidates.push(exe.join("..").join("lib").join("train").join(lib.dir_name()));
    }
    if let Some(root) = &places.dev_root {
        candidates.push(root.join(lib.dir_name()));
    }
    candidates.into_iter().find(|c| c.join(lib.manifest()).is_file()).ok_or_else(|| not_found(lib))
}

fn origin_name(lib: Library, origin: &str) -> String {
    if origin.contains(lib.flag()) {
        format!("`{}`", lib.flag())
    } else {
        format!("`{}`", lib.env())
    }
}

/// A parsed library manifest.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Manifest {
    pub name: String,
    pub version: String,
    /// Compiler version prefixes this library supports.
    pub compiler: Vec<String>,
}

/// Parse the flat `key = "value"` manifest format (`#` starts a comment).
pub fn parse_manifest(text: &str) -> Result<Manifest, String> {
    let (mut name, mut version, mut compiler) = (None, None, None);
    for (n, line) in text.lines().enumerate() {
        let line = line.trim();
        if line.is_empty() || line.starts_with('#') {
            continue;
        }
        let (key, value) = line.split_once('=').ok_or(format!("line {}: expected `key = \"value\"`", n + 1))?;
        let value = value.trim();
        let value = value
            .strip_prefix('"')
            .and_then(|v| v.strip_suffix('"'))
            .ok_or(format!("line {}: the value must be a quoted string", n + 1))?;
        match key.trim() {
            "name" => name = Some(value.to_string()),
            "version" => version = Some(value.to_string()),
            "compiler" => compiler = Some(value.to_string()),
            other => return Err(format!("line {}: unknown key `{other}`", n + 1)),
        }
    }
    let name = name.ok_or("missing `name`")?;
    let version = version.ok_or("missing `version`")?;
    let compiler: Vec<String> = compiler
        .ok_or("missing `compiler`")?
        .split(',')
        .map(|s| s.trim().to_string())
        .filter(|s| !s.is_empty())
        .collect();
    if compiler.is_empty() {
        return Err("`compiler` lists no versions".into());
    }
    Ok(Manifest { name, version, compiler })
}

/// Whether `compiler` (like `1.2.3`) matches the prefix `want` (`1`, `1.2`, `1.2.3`).
pub fn version_matches(want: &str, compiler: &str) -> bool {
    let want: Vec<&str> = want.split('.').collect();
    let have: Vec<&str> = compiler.split('.').collect();
    want.len() <= have.len() && want.iter().zip(&have).all(|(w, h)| w == h)
}

/// Read and validate `<dir>/<manifest>` against `compiler_version`.
pub fn check_manifest(lib: Library, dir: &Path, compiler_version: &str) -> Result<Manifest, LibraryError> {
    let path = dir.join(lib.manifest());
    let text = std::fs::read_to_string(&path).map_err(|e| LibraryError {
        message: format!("cannot read the {} manifest `{}`: {e}", lib.title(), path.display()),
        help: format!("A {} directory must contain `{}`.", lib.title(), lib.manifest()),
    })?;
    let bad = |why: String| LibraryError {
        message: format!("invalid {} manifest `{}`: {why}", lib.title(), path.display()),
        help: format!("See `{}` in the repository for the format.", lib.manifest()),
    };
    let manifest = parse_manifest(&text).map_err(bad)?;
    if manifest.name != lib.dir_name() {
        return Err(bad(format!("`name` is \"{}\", expected \"{}\"", manifest.name, lib.dir_name())));
    }
    if !manifest.compiler.iter().any(|w| version_matches(w, compiler_version)) {
        return Err(LibraryError {
            message: format!(
                "{} {} supports trainc {}, but this is trainc {compiler_version}",
                lib.title(),
                manifest.version,
                manifest.compiler.join(" or ")
            ),
            help: format!(
                "Use a {} release built for this compiler, or a trainc that matches `{}`.",
                lib.title(),
                path.display()
            ),
        });
    }
    Ok(manifest)
}

/// Every module name under a Railway directory, for diagnostics.
pub fn list_modules(dir: &Path) -> Vec<String> {
    fn walk(dir: &Path, prefix: &str, out: &mut Vec<String>, depth: usize) {
        let Ok(entries) = std::fs::read_dir(dir) else { return };
        for e in entries.flatten() {
            let path = e.path();
            let name = e.file_name().to_string_lossy().to_string();
            if path.is_dir() && depth < 8 {
                walk(&path, &format!("{prefix}{name}."), out, depth + 1);
            } else if let Some(stem) = name.strip_suffix(".carriage") {
                out.push(format!("railway.{prefix}{stem}"));
            }
        }
    }
    let mut out = Vec::new();
    walk(dir, "", &mut out, 0);
    out.sort();
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn manifest_round_trip() {
        let m = parse_manifest("# c\nname = \"railway\"\nversion = \"2.0.1\"\ncompiler = \"1, 2.0\"\n").unwrap();
        assert_eq!(m.compiler, vec!["1", "2.0"]);
        assert!(parse_manifest("name = railway").is_err());
        assert!(parse_manifest("name = \"x\"\nversion = \"1\"").is_err());
        assert!(parse_manifest("name = \"x\"\nbogus = \"1\"").is_err());
    }

    #[test]
    fn version_prefixes() {
        assert!(version_matches("1", "1.0.0"));
        assert!(version_matches("1.2", "1.2.9"));
        assert!(!version_matches("1.2", "1.3.0"));
        assert!(!version_matches("1.0.0.1", "1.0.0"));
        assert!(!version_matches("10", "1.0.0"));
    }

    #[test]
    fn discovery_order_and_missing() {
        let nothing = SearchPlaces::default();
        let err = locate(Library::Railway, &nothing).unwrap_err();
        assert!(err.message.contains("not found") && err.help.contains("--railway"), "{err:?}");
        let tmp = crate::private_temp_dir("train-libs-unit").unwrap();
        let exe = tmp.join("bin");
        std::fs::create_dir_all(exe.join("railway")).unwrap();
        std::fs::write(exe.join("railway/railway.toml"), "x").unwrap();
        let places = SearchPlaces { exe_dir: Some(exe.clone()), ..Default::default() };
        assert_eq!(locate(Library::Railway, &places).unwrap(), exe.join("railway"));
        // `../lib/train/railway` is the second exe-relative place.
        let lib = tmp.join("lib/train/railway");
        std::fs::create_dir_all(&lib).unwrap();
        std::fs::write(lib.join("railway.toml"), "x").unwrap();
        std::fs::remove_dir_all(exe.join("railway")).unwrap();
        assert!(locate(Library::Railway, &places).unwrap().ends_with("lib/train/railway"));
        // Flag beats environment beats exe-relative; a bad explicit path is an error.
        let flag = SearchPlaces { flag: Some(tmp.clone()), env: Some(lib.clone()), ..places.clone() };
        assert_eq!(locate(Library::Railway, &flag).unwrap(), tmp);
        let env = SearchPlaces { env: Some(lib.clone()), ..places.clone() };
        assert_eq!(locate(Library::Railway, &env).unwrap(), lib);
        let bad = SearchPlaces { env: Some(tmp.join("nope")), ..places };
        assert!(locate(Library::Railway, &bad).unwrap_err().message.contains("TRAIN_RAILWAY"));
        std::fs::remove_dir_all(&tmp).unwrap();
    }
}
