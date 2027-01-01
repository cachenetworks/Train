//! Minimal ustar archives for Depot packages.
//!
//! Packages travel as uncompressed ustar files. `write` produces the same
//! bytes for the same input (sorted names, zero mtimes, fixed modes and
//! owners), so a package archive has one checksum. `read` accepts only what
//! the registry accepts: regular files whose paths pass `safe_member_path`.
//! Links, devices, directories and absolute or `..` paths are errors.

/// Largest package archive, and largest total file content, the Depot accepts.
pub const MAX_ARCHIVE_BYTES: usize = 10 * 1024 * 1024;

/// Most files a package may hold; every path is compared with the others.
const MAX_FILES: usize = 4096;

const BLOCK: usize = 512;
const MAX_PATH: usize = 255;

/// Paths a package may contain: `manifest.freight` and `src/**/*.carriage|*.train`.
/// The rules match `scripts/depot_server.py`.
pub fn safe_member_path(path: &str) -> Result<(), String> {
    let unsafe_path = || format!("archive member `{path}` has an unsafe path");
    if path.len() > MAX_PATH {
        return Err(unsafe_path());
    }
    let parts: Vec<&str> = path.split('/').collect();
    let component_ok = |c: &str| {
        let mut chars = c.chars();
        chars.next().is_some_and(|f| f.is_ascii_alphanumeric() || f == '_')
            && chars.all(|ch| ch.is_ascii_alphanumeric() || ch == '_' || ch == '-' || ch == '.')
    };
    if !parts.iter().all(|c| component_ok(c) && !windows_device(c)) {
        return Err(unsafe_path());
    }
    match parts.as_slice() {
        ["manifest.freight"] => Ok(()),
        ["src", .., last] if last.ends_with(".carriage") || last.ends_with(".train") => Ok(()),
        _ => Err(format!(
            "archive member `{path}` is not allowed; packages hold manifest.freight and src/**/*.carriage|*.train"
        )),
    }
}

/// Names Windows reserves for devices (`CON`, `NUL`, `COM1`, ...), in any
/// letter case and with or without an extension (`nul.train`).
fn windows_device(component: &str) -> bool {
    let stem = component.split('.').next().unwrap_or_default().to_ascii_uppercase();
    matches!(stem.as_str(), "CON" | "PRN" | "AUX" | "NUL")
        || (stem.len() == 4
            && (stem.starts_with("COM") || stem.starts_with("LPT"))
            && matches!(stem.as_bytes()[3], b'1'..=b'9'))
}

/// Reject `path` when it is unsafe or when an earlier member in `seen` has
/// the same path, or one differing only in letter case (the two would
/// overwrite each other on a case-insensitive file system).
fn check_member(path: &str, seen: &[&str]) -> Result<(), String> {
    safe_member_path(path)?;
    if seen.len() >= MAX_FILES {
        return Err(format!("archive has more than {MAX_FILES} files"));
    }
    for other in seen {
        if *other == path {
            return Err(format!("archive member `{path}` appears twice"));
        }
        if other.eq_ignore_ascii_case(path) {
            return Err(format!("archive members `{other}` and `{path}` differ only in letter case"));
        }
    }
    Ok(())
}

/// Serialise `files` (path, contents) as a deterministic ustar archive.
pub fn write(files: &[(String, Vec<u8>)]) -> Result<Vec<u8>, String> {
    let mut sorted: Vec<&(String, Vec<u8>)> = files.iter().collect();
    sorted.sort_by(|a, b| a.0.cmp(&b.0));
    let mut seen: Vec<&str> = Vec::new();
    for (path, _) in &sorted {
        check_member(path, &seen)?;
        seen.push(path);
    }
    let mut out = Vec::new();
    for (path, data) in sorted {
        let (prefix, name) = split_name(path)?;
        let mut h = [0u8; BLOCK];
        put(&mut h[0..100], name.as_bytes());
        put(&mut h[100..108], b"0000644\0");
        put(&mut h[108..116], b"0000000\0");
        put(&mut h[116..124], b"0000000\0");
        put(&mut h[124..136], format!("{:011o}\0", data.len()).as_bytes());
        put(&mut h[136..148], b"00000000000\0");
        h[148..156].copy_from_slice(b"        ");
        h[156] = b'0';
        put(&mut h[257..263], b"ustar\0");
        put(&mut h[263..265], b"00");
        put(&mut h[345..500], prefix.as_bytes());
        let sum: u32 = h.iter().map(|&b| u32::from(b)).sum();
        put(&mut h[148..156], format!("{sum:06o}\0 ").as_bytes());
        out.extend_from_slice(&h);
        out.extend_from_slice(data);
        out.resize(out.len() + padding(data.len()), 0);
    }
    out.resize(out.len() + 2 * BLOCK, 0);
    Ok(out)
}

/// Parse an archive produced by `write` or by the registry, enforcing the
/// safety rules above. Returns (path, contents) in archive order.
pub fn read(data: &[u8]) -> Result<Vec<(String, Vec<u8>)>, String> {
    let mut out: Vec<(String, Vec<u8>)> = Vec::new();
    let mut pos = 0usize;
    let mut total = 0usize;
    loop {
        if pos > data.len() {
            return Err("archive is truncated".into());
        }
        let remaining = data.len() - pos;
        if remaining == 0 {
            break;
        }
        if remaining < BLOCK {
            return Err("archive is truncated".into());
        }
        let h = &data[pos..pos + BLOCK];
        if h.iter().all(|&b| b == 0) {
            break;
        }
        verify_checksum(h)?;
        let typeflag = h[156];
        if typeflag != b'0' && typeflag != 0 {
            return Err("archive member is not a regular file; links, devices and directories are rejected".into());
        }
        let name = text_field(&h[0..100])?;
        let prefix = text_field(&h[345..500])?;
        let path = if prefix.is_empty() { name } else { format!("{prefix}/{name}") };
        check_member(&path, &out.iter().map(|(p, _)| p.as_str()).collect::<Vec<_>>())?;
        let size = octal(&h[124..136])? as usize;
        if size > MAX_ARCHIVE_BYTES || total + size > MAX_ARCHIVE_BYTES {
            return Err("archive contents are larger than 10 MiB".into());
        }
        total += size;
        let start = pos + BLOCK;
        let end = start.checked_add(size).filter(|&e| e <= data.len()).ok_or("archive is truncated")?;
        out.push((path, data[start..end].to_vec()));
        pos = end + padding(size);
    }
    Ok(out)
}

fn split_name(path: &str) -> Result<(String, String), String> {
    if path.len() <= 100 {
        return Ok((String::new(), path.to_string()));
    }
    for (i, _) in path.match_indices('/').rev() {
        let (prefix, name) = (&path[..i], &path[i + 1..]);
        if prefix.len() <= 155 && name.len() <= 100 {
            return Ok((prefix.to_string(), name.to_string()));
        }
    }
    Err(format!("path `{path}` is too long for an archive entry"))
}

fn padding(len: usize) -> usize {
    (BLOCK - len % BLOCK) % BLOCK
}

fn put(field: &mut [u8], bytes: &[u8]) {
    field[..bytes.len()].copy_from_slice(bytes);
}

fn text_field(field: &[u8]) -> Result<String, String> {
    let end = field.iter().position(|&b| b == 0).unwrap_or(field.len());
    String::from_utf8(field[..end].to_vec()).map_err(|_| "archive header is not UTF-8".into())
}

fn octal(field: &[u8]) -> Result<u64, String> {
    let text: String = field.iter().take_while(|&&b| b != 0 && b != b' ').map(|&b| b as char).collect();
    if text.is_empty() {
        return Ok(0);
    }
    u64::from_str_radix(&text, 8).map_err(|_| "archive header has an invalid size".into())
}

fn verify_checksum(h: &[u8]) -> Result<(), String> {
    let stored = octal(&h[148..156]).map_err(|_| "archive header checksum is corrupt".to_string())?;
    let sum: u64 =
        h.iter().enumerate().map(|(i, &b)| if (148..156).contains(&i) { u64::from(b' ') } else { u64::from(b) }).sum();
    if stored == sum {
        Ok(())
    } else {
        Err("archive header checksum is corrupt".into())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn sample() -> Vec<(String, Vec<u8>)> {
        vec![
            ("src/lib.carriage".to_string(), b"carriage units;\n".to_vec()),
            ("manifest.freight".to_string(), b"freight { name: \"units\", version: \"0.3.1\" }".to_vec()),
            ("src/a/shapes.train".to_string(), vec![b'x'; 600]),
        ]
    }

    #[test]
    fn round_trip_and_determinism() {
        let a = write(&sample()).unwrap();
        let mut reversed = sample();
        reversed.reverse();
        let b = write(&reversed).unwrap();
        assert_eq!(a, b, "archives must not depend on input order");
        assert_eq!(a.len() % BLOCK, 0);
        let back = read(&a).unwrap();
        let names: Vec<&str> = back.iter().map(|(p, _)| p.as_str()).collect();
        assert_eq!(names, ["manifest.freight", "src/a/shapes.train", "src/lib.carriage"]);
        assert_eq!(back[1].1, vec![b'x'; 600]);
    }

    #[test]
    fn long_paths_use_the_prefix_field() {
        let long = format!("src/{}/deep.train", "d".repeat(120));
        let archive = write(&[(long.clone(), b"x".to_vec())]).unwrap();
        assert_eq!(read(&archive).unwrap()[0].0, long);
    }

    #[test]
    fn unsafe_paths_are_rejected() {
        for bad in
            ["../evil.train", "/abs.train", "src/../../x.train", "src\\x.train", "C:x.train", "src/.hidden.train"]
        {
            assert!(safe_member_path(bad).is_err(), "{bad} should be rejected");
        }
        assert!(safe_member_path("src/ok/fine.carriage").is_ok());
        assert!(safe_member_path("manifest.freight").is_ok());
        assert!(safe_member_path("readme.md").is_err());
    }

    #[test]
    fn traversal_archives_are_rejected_on_read() {
        let mut archive = write(&[("src/ok.train".to_string(), b"x".to_vec())]).unwrap();
        // Rewrite the name in place (same length) and fix the checksum.
        archive[0..BLOCK].iter_mut().take(100).for_each(|b| *b = 0);
        archive[..9].copy_from_slice(b"../ok.tra");
        let sum: u32 = archive[..BLOCK]
            .iter()
            .enumerate()
            .map(|(i, &b)| if (148..156).contains(&i) { 32 } else { u32::from(b) })
            .sum();
        archive[148..156].copy_from_slice(format!("{sum:06o}\0 ").as_bytes());
        assert!(read(&archive).unwrap_err().contains("unsafe path"));
    }

    #[test]
    fn symlinks_and_truncation_are_rejected() {
        let mut archive = write(&[("src/ok.train".to_string(), b"x".to_vec())]).unwrap();
        archive[156] = b'2';
        let sum: u32 = archive[..BLOCK]
            .iter()
            .enumerate()
            .map(|(i, &b)| if (148..156).contains(&i) { 32 } else { u32::from(b) })
            .sum();
        archive[148..156].copy_from_slice(format!("{sum:06o}\0 ").as_bytes());
        assert!(read(&archive).unwrap_err().contains("not a regular file"));
        // Cut the last entry's data block (and the end marker) off: truncated.
        let good = write(&sample()).unwrap();
        assert!(read(&good[..good.len() - 1024 - BLOCK]).unwrap_err().contains("truncated"));
    }

    #[test]
    fn too_many_files_are_rejected() {
        let many = |n: usize| (0..n).map(|k| (format!("src/m{k}.train"), Vec::new())).collect::<Vec<_>>();
        let mut archive = write(&many(MAX_FILES)).unwrap();
        assert_eq!(read(&archive).unwrap().len(), MAX_FILES);
        assert!(write(&many(MAX_FILES + 1)).unwrap_err().contains("more than 4096 files"));
        archive.truncate(archive.len() - 2 * BLOCK);
        archive.extend(write(&[("src/last.train".to_string(), Vec::new())]).unwrap());
        assert!(read(&archive).unwrap_err().contains("more than 4096 files"));
    }

    #[test]
    fn windows_device_names_are_rejected() {
        for bad in ["src/con.train", "src/NUL.carriage", "src/Aux/x.train", "src/com1.train", "src/lpt9.x.train"] {
            assert!(safe_member_path(bad).is_err(), "{bad}");
            assert!(write(&[(bad.to_string(), Vec::new())]).is_err(), "{bad}");
        }
        for good in ["src/cons.train", "src/com0.train", "src/com10.train", "src/nullable.train", "src/lpt.train"] {
            assert!(safe_member_path(good).is_ok(), "{good}");
        }
    }

    #[test]
    fn case_insensitive_duplicates_are_rejected() {
        let files = vec![("src/A.train".to_string(), b"a".to_vec()), ("src/a.train".to_string(), b"b".to_vec())];
        let e = write(&files).unwrap_err();
        assert!(e.contains("differ only in letter case"), "{e}");
        let first = write(&files[..1]).unwrap();
        let second = write(&files[1..]).unwrap();
        let mut joined = first[..first.len() - 2 * BLOCK].to_vec();
        joined.extend_from_slice(&second);
        let e = read(&joined).unwrap_err();
        assert_eq!(e, "archive members `src/A.train` and `src/a.train` differ only in letter case");
    }
}
