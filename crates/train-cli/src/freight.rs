//! Freight: dependency resolution, `freight.lock` and the Depot registry.
//!
//! A dependency is a local directory (`path`) or a version requirement
//! resolved against a Depot: a directory registry holding immutable published
//! packages at `<depot>/<name>/<version>/`. The dependency graph must be
//! acyclic, and each package name must resolve to a single directory.
use std::collections::BTreeMap;
use std::path::{Component, Path, PathBuf};

use crate::manifest::{self, Manifest};
use crate::registry;

pub const LOCKFILE: &str = "freight.lock";

#[derive(Debug, Clone, PartialEq)]
pub struct Resolved {
    pub name: String,
    pub version: String,
    /// Canonical package directory.
    pub root: PathBuf,
    pub checksum: String,
    pub source: Source,
    /// The system libraries its manifest asks for, as written (`lib:NAME`).
    pub native: Vec<String>,
}

/// A native input that names a system library: `lib:NAME`, or for one
/// platform only `lib.windows:NAME`, `lib.macos:NAME` or `lib.linux:NAME`
/// (the platform names of carriage variants, D-101). Returns the platform it
/// is for, if only one, and the name; `None` for anything else, such as a file.
pub fn system_library(value: &str) -> Option<(Option<&str>, &str)> {
    let (kind, name) = value.split_once(':')?;
    match kind.strip_prefix("lib")? {
        "" => Some((None, name)),
        ".windows" => Some((Some("windows"), name)),
        ".macos" => Some((Some("macos"), name)),
        ".linux" => Some((Some("linux"), name)),
        _ => None,
    }
}

/// A dependency may only name system libraries (D-110): a file would be
/// machine code nobody can read, and a path could lead anywhere.
fn only_system_libraries(m: &Manifest, whose: &str) -> Result<(), String> {
    for value in m.native.values() {
        let valid = |n: &str| {
            !n.is_empty()
                && !n.starts_with('-')
                && n.chars().all(|c| c.is_ascii_alphanumeric() || matches!(c, '_' | '-' | '.' | '+'))
        };
        if !system_library(value).is_some_and(|(_, name)| valid(name)) {
            return Err(format!(
                "{whose}: native input `{value}` is not a system library (`lib:NAME`), the only kind a package may have"
            ));
        }
    }
    Ok(())
}

#[derive(Debug, Clone, Copy, PartialEq)]
pub enum Source {
    Path,
    Depot,
}

/// File in a published package holding the checksum recorded at publish time.
pub const CHECKSUM_FILE: &str = ".checksum";

/// The Depot directory: `$TRAIN_DEPOT`, else `$TRAIN_HOME/depot`, else
/// `~/.train/depot`.
pub fn depot() -> Result<PathBuf, String> {
    if let Some(d) = std::env::var_os("TRAIN_DEPOT") {
        return Ok(PathBuf::from(d));
    }
    if let Some(h) = std::env::var_os("TRAIN_HOME") {
        return Ok(PathBuf::from(h).join("depot"));
    }
    let user = std::env::var_os(if cfg!(windows) { "USERPROFILE" } else { "HOME" })
        .ok_or("cannot find the home directory; set TRAIN_DEPOT")?;
    Ok(PathBuf::from(user).join(".train").join("depot"))
}

/// A Depot package recorded in an existing lockfile: version and checksum.
pub type Locked = BTreeMap<String, (String, String)>;

/// Depot packages recorded in an existing lockfile.
pub fn locked_versions(lock: &str) -> Locked {
    let mut out = BTreeMap::new();
    let (mut name, mut version, mut source, mut sum) = (None, None, None, None);
    let field = |line: &str, key: &str| {
        line.strip_prefix(key).and_then(|r| r.trim().strip_prefix('=')).map(|v| v.trim().trim_matches('"').to_string())
    };
    for line in lock.lines().chain(["[[package]]"]) {
        if line.trim() == "[[package]]" {
            if let (Some(n), Some(v), Some("depot")) = (name.take(), version.take(), source.take().as_deref()) {
                out.insert(n, (v, sum.take().unwrap_or_default()));
            }
            sum = None;
        } else if let Some(v) = field(line, "name") {
            name = Some(v);
        } else if let Some(v) = field(line, "version") {
            version = Some(v);
        } else if let Some(v) = field(line, "source") {
            source = Some(v);
        } else if let Some(v) = field(line, "checksum") {
            sum = Some(v);
        }
    }
    out
}

/// `major.minor.patch`; missing parts are 0.
pub fn parse_version(s: &str) -> Option<(u64, u64, u64)> {
    let mut parts = s.split('.').map(|p| p.parse::<u64>().ok());
    let v = (parts.next()??, parts.next().unwrap_or(Some(0))?, parts.next().unwrap_or(Some(0))?);
    parts.next().is_none().then_some(v)
}

/// `^1.2` accepts compatible versions (same leftmost non-zero part, not
/// older); anything else must match exactly.
pub fn satisfies(version: &str, req: &str) -> Result<bool, String> {
    let bad = |s: &str| format!("invalid version `{s}`: expected `major.minor.patch`");
    let v = parse_version(version).ok_or_else(|| bad(version))?;
    match req.strip_prefix('^') {
        Some(r) => {
            let r = parse_version(r).ok_or_else(|| bad(req))?;
            let same_line = if r.0 > 0 {
                v.0 == r.0
            } else if r.1 > 0 {
                v.0 == 0 && v.1 == r.1
            } else {
                v.0 == 0 && v.1 == 0 && v.2 == r.2
            };
            Ok(same_line && v >= r)
        }
        None => Ok(v == parse_version(req.trim_start_matches('=')).ok_or_else(|| bad(req))?),
    }
}

/// Resolve every dependency of the project at `root`, in name order.
/// `locked` holds Depot versions from the existing lockfile, which are kept
/// while they still satisfy the requirements.
pub fn resolve(root: &Path, m: &Manifest, locked: &Locked) -> Result<Vec<Resolved>, String> {
    let root = root.canonicalize().map_err(|e| format!("{}: {e}", root.display()))?;
    let mut done: BTreeMap<String, Resolved> = BTreeMap::new();
    let mut chain = vec![m.name.clone()];
    visit(&root, m, locked, &mut chain, &mut done)?;
    Ok(done.into_values().collect())
}

/// A parsed version number and the directory name it came from.
type Versions = Vec<((u64, u64, u64), String)>;

/// Depot versions of `name` that satisfy `req`, with their parsed numbers.
/// A missing package directory gives an empty list.
fn local_versions(name: &str, req: &str) -> Result<Versions, String> {
    let dir = depot()?.join(name);
    let Ok(entries) = std::fs::read_dir(&dir) else { return Ok(Vec::new()) };
    let mut versions = Vec::new();
    for e in entries.flatten() {
        let v = e.file_name().to_string_lossy().into_owned();
        if let Some(parsed) = parse_version(&v) {
            if satisfies(&v, req)? {
                versions.push((parsed, v));
            }
        }
    }
    Ok(versions)
}

/// Make sure the Depot holds a version of `name` that satisfies `req`,
/// fetching it from the registry when it does not. A version pinned in
/// `freight.lock` is fetched exactly; otherwise the newest matching version
/// is fetched. Nothing is fetched when a matching local copy exists.
fn ensure_cached(name: &str, req: &str, locked: &Locked) -> Result<(), String> {
    let local = local_versions(name, req).unwrap_or_default();
    let pinned = locked.get(name).map(|(v, _)| v.clone()).filter(|v| satisfies(v, req).unwrap_or(false));
    match &pinned {
        Some(v) if local.iter().any(|(_, l)| l == v) => return Ok(()),
        None if !local.is_empty() => return Ok(()),
        _ => {}
    }
    if !registry::valid_name(name) {
        return Ok(()); // `pick` reports the missing package
    }
    let dir = depot()?.join(name);
    let base = registry::registry_url(None)?;
    let remote = registry::index(&base, name).map_err(|e| {
        format!(
            "package `{name}` is not in the Depot at {} and the registry {base} could not be used: {e}",
            dir.display()
        )
    })?;
    let wanted = match &pinned {
        Some(v) => match remote.iter().find(|r| &r.version == v) {
            Some(r) => r.clone(),
            None => return Err(format!("`{name}` {v}, pinned in freight.lock, is not published at {base}")),
        },
        None => {
            // A yanked version is never chosen for a build that does not pin it.
            let best = remote
                .iter()
                .filter(|r| !r.yanked && satisfies(&r.version, req).unwrap_or(false))
                .filter_map(|r| parse_version(&r.version).map(|p| (p, r)))
                .max_by_key(|(p, _)| *p);
            match best {
                Some((_, r)) => r.clone(),
                None => return Ok(()), // `pick` reports the unmatched requirement
            }
        }
    };
    registry::install(&base, name, &wanted, &depot()?)
}

/// The published version of `name` to use for requirement `req`.
fn pick(name: &str, req: &str, locked: &Locked) -> Result<PathBuf, String> {
    ensure_cached(name, req, locked)?;
    let dir = depot()?.join(name);
    if !dir.is_dir() {
        return Err(format!("package `{name}` is not in the Depot at {}", dir.display()));
    }
    let mut versions = local_versions(name, req)?;
    let pinned = locked.get(name).filter(|(l, _)| versions.iter().any(|v| &v.1 == l));
    let chosen = match pinned {
        Some((l, _)) => l.clone(),
        None => {
            versions.drain(..).max().map(|v| v.1).ok_or(format!("no published version of `{name}` matches `{req}`"))?
        }
    };
    let pkg = dir.join(&chosen);
    let actual = checksum(&pkg)?;
    // Published versions are immutable: a locked version whose contents
    // changed was tampered with, whatever its `.checksum` file now says.
    if let Some((_, sum)) = pinned.filter(|(_, sum)| !sum.is_empty()) {
        if *sum != actual {
            return Err(format!(
                "Depot package `{name}` {chosen} differs from the version recorded in freight.lock; \
                 published versions cannot change, so the Depot copy was modified"
            ));
        }
    }
    let recorded = std::fs::read_to_string(pkg.join(CHECKSUM_FILE)).unwrap_or_default();
    if recorded.trim() != actual {
        return Err(format!(
            "Depot package `{name}` {chosen} does not match its published checksum; it was modified or corrupted"
        ));
    }
    Ok(pkg)
}

fn visit(
    dir: &Path,
    m: &Manifest,
    locked: &Locked,
    chain: &mut Vec<String>,
    done: &mut BTreeMap<String, Resolved>,
) -> Result<(), String> {
    for (name, dep) in &m.dependencies {
        if chain.contains(name) {
            return Err(format!("dependency cycle: {} -> {name}", chain.join(" -> ")));
        }
        let (pkg, source) = match (&dep.path, &dep.version) {
            (Some(path), _) => {
                let pkg = dir.join(path);
                let pkg = pkg
                    .canonicalize()
                    .map_err(|e| format!("dependency `{name}`: cannot open `{}`: {e}", pkg.display()))?;
                (pkg, Source::Path)
            }
            (None, Some(req)) => (pick(name, req, locked)?, Source::Depot),
            (None, None) => return Err(format!("dependency `{name}` needs a `path` or a version")),
        };
        let text = std::fs::read_to_string(pkg.join(crate::MANIFEST))
            .map_err(|e| format!("dependency `{name}`: cannot read `{}`: {e}", pkg.join(crate::MANIFEST).display()))?;
        let dm = manifest::parse(&text).map_err(|e| format!("dependency `{name}`: {e}"))?;
        if dm.name != *name {
            return Err(format!("dependency `{name}` points at package `{}`", dm.name));
        }
        if let Some(req) = &dep.version {
            if !satisfies(&dm.version, req)? {
                return Err(format!(
                    "dependency `{name}` requires version `{req}`, but `{}` is {}",
                    pkg.display(),
                    dm.version
                ));
            }
        }
        only_system_libraries(&dm, &format!("dependency `{name}`"))?;
        if let Some(prev) = done.get(name) {
            if prev.source != source {
                return Err(format!("package `{name}` is used both from the Depot and from a path"));
            }
            if prev.root != pkg {
                return Err(format!(
                    "package `{name}` resolves to two directories: `{}` and `{}`",
                    prev.root.display(),
                    pkg.display()
                ));
            }
            continue;
        }
        let checksum = checksum(&pkg)?;
        done.insert(
            name.clone(),
            Resolved {
                name: name.clone(),
                version: dm.version.clone(),
                root: pkg.clone(),
                checksum,
                source,
                native: dm.native.values().cloned().collect(),
            },
        );
        chain.push(name.clone());
        visit(&pkg, &dm, locked, chain, done)?;
        chain.pop();
    }
    Ok(())
}

/// SHA-256 over the manifest and every source under `src/`, in sorted order.
/// Each file contributes its length-prefixed relative path and contents
/// (carriage returns removed), so the encoding is unambiguous.
pub(crate) fn checksum(pkg: &Path) -> Result<String, String> {
    let mut files = vec![pkg.join(crate::MANIFEST)];
    collect(&pkg.join("src"), &mut files);
    let mut h = crate::sha256::Sha256::new();
    for f in &files {
        let rel = f.strip_prefix(pkg).unwrap_or(f).to_string_lossy().replace('\\', "/");
        let body: Vec<u8> = std::fs::read(f)
            .map_err(|e| format!("cannot read `{}`: {e}", f.display()))?
            .into_iter()
            .filter(|&b| b != b'\r')
            .collect();
        h.update(&(rel.len() as u64).to_le_bytes());
        h.update(rel.as_bytes());
        h.update(&(body.len() as u64).to_le_bytes());
        h.update(&body);
    }
    Ok(format!("sha256:{}", h.hex()))
}

fn collect(dir: &Path, out: &mut Vec<PathBuf>) {
    let Ok(entries) = std::fs::read_dir(dir) else { return };
    let mut entries: Vec<_> = entries.flatten().map(|e| e.path()).collect();
    entries.sort();
    for p in entries {
        if p.is_dir() {
            collect(&p, out);
        } else if p.extension().is_some_and(|e| e == "carriage" || e == "train") {
            out.push(p);
        }
    }
}

/// `to` relative to `from`, with `/` separators.
fn relative(from: &Path, to: &Path) -> String {
    let a: Vec<Component> = from.components().collect();
    let b: Vec<Component> = to.components().collect();
    let common = a.iter().zip(&b).take_while(|(x, y)| x == y).count();
    let mut parts: Vec<String> = vec!["..".into(); a.len() - common];
    parts.extend(b[common..].iter().map(|c| c.as_os_str().to_string_lossy().into_owned()));
    if parts.is_empty() {
        ".".into()
    } else {
        parts.join("/")
    }
}

/// The lockfile text for `pkgs`, with paths relative to the project root.
pub fn lockfile(root: &Path, pkgs: &[Resolved]) -> String {
    let root = root.canonicalize().unwrap_or_else(|_| root.to_path_buf());
    let mut s = String::from("# Generated by `train`. Do not edit by hand.\nlock-version = 2\n");
    for p in pkgs {
        let location = match p.source {
            Source::Path => format!("path = \"{}\"", relative(&root, &p.root)),
            Source::Depot => "source = \"depot\"".to_string(),
        };
        s.push_str(&format!(
            "\n[[package]]\nname = \"{}\"\nversion = \"{}\"\n{location}\nchecksum = \"{}\"\n",
            p.name, p.version, p.checksum
        ));
    }
    s
}

/// Whether `m` may be published: a `major.minor.patch` version, no path
/// dependencies (a published package depends only on published versions),
/// and no native inputs but system libraries.
pub fn check_publishable(m: &Manifest) -> Result<(), String> {
    if parse_version(&m.version).is_none() {
        return Err(format!("version `{}` is not `major.minor.patch`", m.version));
    }
    if let Some((name, _)) = m.dependencies.iter().find(|(_, d)| d.path.is_some()) {
        return Err(format!("cannot publish with path dependency `{name}`; depend on a published version instead"));
    }
    only_system_libraries(m, "cannot publish")
}

/// The files of a package: its manifest and every source under `src/`, as
/// `/`-separated relative paths with their contents.
pub fn package_files(root: &Path) -> Result<Vec<(String, Vec<u8>)>, String> {
    let mut files = vec![root.join(crate::MANIFEST)];
    collect(&root.join("src"), &mut files);
    files
        .iter()
        .map(|f| {
            let rel = f.strip_prefix(root).map_err(|e| e.to_string())?.to_string_lossy().replace('\\', "/");
            let data = std::fs::read(f).map_err(|e| format!("reading {}: {e}", f.display()))?;
            Ok((rel, data))
        })
        .collect()
}

/// Resolve the configured Depot but refuse a redirected package-name directory.
pub(crate) fn package_parent(base: &Path, name: &str) -> Result<PathBuf, String> {
    std::fs::create_dir_all(base).map_err(|e| format!("cannot create {}: {e}", base.display()))?;
    let dir = base.canonicalize().map_err(|e| e.to_string())?.join(name);
    std::fs::create_dir_all(&dir).map_err(|e| format!("cannot create {}: {e}", dir.display()))?;
    let meta = std::fs::symlink_metadata(&dir).map_err(|e| e.to_string())?;
    let is_link = meta.file_type().is_symlink();
    #[cfg(windows)]
    let is_link = is_link || std::os::windows::fs::MetadataExt::file_attributes(&meta) & 0x400 != 0;
    if is_link || !meta.is_dir() {
        return Err(format!("cannot stage in linked package directory {}", dir.display()));
    }
    Ok(dir)
}

/// Never reuse a predictable staging path: atomically create a fresh leaf,
/// with owner-only mode on Unix, then write only inside that leaf.
pub(crate) fn staging_dir(dir: &Path, version: &str) -> Result<PathBuf, String> {
    let clock =
        std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).map_err(|e| e.to_string())?.as_nanos();
    let mut builder = std::fs::DirBuilder::new();
    builder.recursive(false);
    #[cfg(unix)]
    std::os::unix::fs::DirBuilderExt::mode(&mut builder, 0o700);
    for attempt in 0..10 {
        let path = dir.join(format!(".{version}.partial-{}-{clock}-{attempt}", std::process::id()));
        match builder.create(&path) {
            Ok(()) => return Ok(path),
            Err(e) if e.kind() == std::io::ErrorKind::AlreadyExists => continue,
            Err(e) => return Err(format!("cannot create {}: {e}", path.display())),
        }
    }
    Err(format!("cannot create a unique staging directory in {}", dir.display()))
}

/// Copy the package at `root` into the local Depot. Published versions are
/// immutable, and a published package may only depend on Depot packages.
pub fn publish(root: &Path, m: &Manifest) -> Result<PathBuf, String> {
    check_publishable(m)?;
    let dir = package_parent(&depot()?, &m.name)?;
    let target = dir.join(&m.version);
    if std::fs::symlink_metadata(&target).is_ok() {
        return Err(format!("`{}` {} is already published; published versions cannot change", m.name, m.version));
    }
    let staging = staging_dir(&dir, &m.version)?;
    let result = (|| {
        let mut files = vec![root.join(crate::MANIFEST)];
        collect(&root.join("src"), &mut files);
        for f in &files {
            let rel = f.strip_prefix(root).map_err(|e| e.to_string())?;
            let to = staging.join(rel);
            std::fs::create_dir_all(to.parent().expect("file has a parent")).map_err(|e| e.to_string())?;
            std::fs::copy(f, &to).map_err(|e| format!("copying {}: {e}", f.display()))?;
        }
        std::fs::write(staging.join(CHECKSUM_FILE), checksum(&staging)?).map_err(|e| e.to_string())?;
        if std::fs::symlink_metadata(&target).is_ok() {
            return Err(format!("`{}` {} is already published", m.name, m.version));
        }
        std::fs::rename(&staging, &target).map_err(|e| e.to_string())?;
        Ok(target)
    })();
    if result.is_err() {
        let _ = std::fs::remove_dir_all(&staging);
    }
    result
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn version_requirements() {
        assert!(satisfies("1.2.3", "1.2.3").unwrap());
        assert!(satisfies("1.2.3", "=1.2.3").unwrap());
        assert!(!satisfies("1.2.4", "1.2.3").unwrap());
        assert!(satisfies("1.4.0", "^1.2").unwrap());
        assert!(!satisfies("2.0.0", "^1.2").unwrap());
        assert!(!satisfies("1.1.9", "^1.2").unwrap());
        assert!(satisfies("0.2.5", "^0.2.1").unwrap());
        assert!(!satisfies("0.3.0", "^0.2.1").unwrap());
        assert!(!satisfies("0.0.4", "^0.0.3").unwrap());
        assert!(satisfies("1", "1.0.0").unwrap());
        assert!(satisfies("x", "1").is_err());
    }

    #[test]
    fn packages_may_only_name_system_libraries() {
        assert_eq!(system_library("lib:m"), Some((None, "m")));
        assert_eq!(system_library("lib.windows:ws2_32"), Some((Some("windows"), "ws2_32")));
        for file in ["lib.solaris:m", "libm:m", "libs/a.o", "C:/a.lib"] {
            assert_eq!(system_library(file), None, "{file}");
        }
        let publishable = |value: &str| {
            let text = format!("freight {{ name: \"a\", version: \"1.0.0\", native {{ x: \"{value}\" }} }}");
            check_publishable(&manifest::parse(&text).unwrap())
        };
        assert_eq!(publishable("lib:m"), Ok(()));
        assert_eq!(publishable("lib.linux:stdc++"), Ok(()));
        for bad in ["a.o", "../a.a", "lib:", "lib:-Wl,-x", "lib:a/b", "lib:a b", "lib.other:m"] {
            assert!(publishable(bad).unwrap_err().contains("is not a system library"), "{bad}");
        }
    }

    #[test]
    fn reads_locked_depot_versions() {
        let lock = "lock-version = 1\n\n[[package]]\nname = \"a\"\nversion = \"1.0.0\"\npath = \"../a\"\n\n[[package]]\nname = \"b\"\nversion = \"2.1.0\"\nsource = \"depot\"\n";
        let v = locked_versions(lock);
        assert_eq!(v.len(), 1);
        assert_eq!(v["b"].0, "2.1.0");
    }

    #[test]
    fn relative_paths() {
        assert_eq!(relative(Path::new("/a/b"), Path::new("/a/c/d")), "../c/d");
        assert_eq!(relative(Path::new("/a"), Path::new("/a/b")), "b");
    }
}
