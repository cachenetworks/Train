//! Freight: dependency resolution and `freight.lock`.
//!
//! Only local path dependencies exist until the Depot registry does. The
//! dependency graph must be acyclic, and each package name must resolve to a
//! single directory.
use std::collections::BTreeMap;
use std::path::{Component, Path, PathBuf};

use crate::manifest::{self, Manifest};

pub const LOCKFILE: &str = "freight.lock";

#[derive(Debug, Clone, PartialEq)]
pub struct Resolved {
    pub name: String,
    pub version: String,
    /// Canonical package directory.
    pub root: PathBuf,
    pub checksum: String,
}

/// `major.minor.patch`; missing parts are 0.
fn parse_version(s: &str) -> Option<(u64, u64, u64)> {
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
pub fn resolve(root: &Path, m: &Manifest) -> Result<Vec<Resolved>, String> {
    let root = root.canonicalize().map_err(|e| format!("{}: {e}", root.display()))?;
    let mut done: BTreeMap<String, Resolved> = BTreeMap::new();
    let mut chain = vec![m.name.clone()];
    visit(&root, m, &mut chain, &mut done)?;
    Ok(done.into_values().collect())
}

fn visit(
    dir: &Path,
    m: &Manifest,
    chain: &mut Vec<String>,
    done: &mut BTreeMap<String, Resolved>,
) -> Result<(), String> {
    for (name, dep) in &m.dependencies {
        let Some(path) = &dep.path else {
            return Err(format!(
                "dependency `{name}` of `{}` has no `path`; registry dependencies need Depot, which is not available yet. Write `{name} {{ path: \"...\" }}`",
                m.name
            ));
        };
        if chain.contains(name) {
            return Err(format!("dependency cycle: {} -> {name}", chain.join(" -> ")));
        }
        let pkg = dir.join(path);
        let pkg =
            pkg.canonicalize().map_err(|e| format!("dependency `{name}`: cannot open `{}`: {e}", pkg.display()))?;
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
        if !dm.native.is_empty() {
            return Err(format!("dependency `{name}`: native inputs in dependencies are not supported yet"));
        }
        if let Some(prev) = done.get(name) {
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
            Resolved { name: name.clone(), version: dm.version.clone(), root: pkg.clone(), checksum },
        );
        chain.push(name.clone());
        visit(&pkg, &dm, chain, done)?;
        chain.pop();
    }
    Ok(())
}

/// FNV-1a (64-bit) over the manifest and every source under `src/`, in
/// sorted order. Detects edits; it is not a cryptographic hash.
fn checksum(pkg: &Path) -> Result<String, String> {
    let mut files = vec![pkg.join(crate::MANIFEST)];
    collect(&pkg.join("src"), &mut files);
    let mut h: u64 = 0xcbf2_9ce4_8422_2325;
    for f in &files {
        let rel = f.strip_prefix(pkg).unwrap_or(f).to_string_lossy().replace('\\', "/");
        let body = std::fs::read(f).map_err(|e| format!("cannot read `{}`: {e}", f.display()))?;
        for b in rel.bytes().chain([0]).chain(body.iter().copied().filter(|&b| b != b'\r')).chain([0]) {
            h ^= b as u64;
            h = h.wrapping_mul(0x0100_0000_01b3);
        }
    }
    Ok(format!("fnv1a64:{h:016x}"))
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
    let mut s = String::from("# Generated by `train`. Do not edit by hand.\nlock-version = 1\n");
    for p in pkgs {
        s.push_str(&format!(
            "\n[[package]]\nname = \"{}\"\nversion = \"{}\"\npath = \"{}\"\nchecksum = \"{}\"\n",
            p.name,
            p.version,
            relative(&root, &p.root),
            p.checksum
        ));
    }
    s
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
    fn relative_paths() {
        assert_eq!(relative(Path::new("/a/b"), Path::new("/a/c/d")), "../c/d");
        assert_eq!(relative(Path::new("/a"), Path::new("/a/b")), "b");
    }
}
