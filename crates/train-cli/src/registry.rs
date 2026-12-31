//! Remote Depot client: publishing to and installing from a registry.
//!
//! The protocol is documented in docs/FREIGHT.md ("Remote registry"). Every
//! request goes through `ureq` with rustls. Redirects are not followed, so
//! a publish token is never sent to a host the user did not name. Plain
//! `http://` is accepted only for localhost, for local testing.
use std::collections::BTreeMap;
use std::io::{ErrorKind, Write};
use std::path::{Path, PathBuf};
use std::sync::{Arc, OnceLock};
use std::time::Duration;

use crate::freight;
use crate::manifest::{self, Manifest};
use crate::sha256::Sha256;
use crate::tar::{self, MAX_ARCHIVE_BYTES};

/// Registry used when neither `--registry` nor `TRAIN_REGISTRY` is given.
pub const DEFAULT_REGISTRY: &str = "https://trainlang.xyz";
/// Environment variable naming the registry (overridden by `--registry`).
pub const REGISTRY_ENV: &str = "TRAIN_REGISTRY";
const API: &str = "/depot/api/v1";
const INDEX_LIMIT: u64 = 1024 * 1024;
const ERROR_LIMIT: u64 = 64 * 1024;
/// Largest README `train publish` sends.
pub const README_LIMIT: usize = 256 * 1024;

/// One published version listed by the registry index.
#[derive(Debug, Clone, PartialEq)]
pub struct RemoteVersion {
    pub version: String,
    /// Lowercase hex SHA-256 of the archive bytes.
    pub sha256: String,
    /// Withdrawn by its publisher: only a build that already pins it uses it.
    pub yanked: bool,
}

/// The registry base URL: `explicit` (from `--registry`), else `$TRAIN_REGISTRY`,
/// else `DEFAULT_REGISTRY`. The result has no trailing slash.
pub fn registry_url(explicit: Option<&str>) -> Result<String, String> {
    let url = match explicit {
        Some(u) => u.to_string(),
        None => std::env::var(REGISTRY_ENV)
            .ok()
            .filter(|s| !s.trim().is_empty())
            .unwrap_or_else(|| DEFAULT_REGISTRY.to_string()),
    };
    let url = url.trim().trim_end_matches('/').to_string();
    check_url(&url)?;
    Ok(url)
}

/// A registry URL is `https://host[:port][/path]`, or `http://` with the host
/// `localhost` or `127.0.0.1`. Only printable ASCII without spaces; no user
/// information, query, fragment or backslash. A port is 1 to 5 digits.
fn check_url(url: &str) -> Result<(), String> {
    let bad = || format!("registry `{url}` must be an https:// URL (plain http is allowed only for localhost)");
    if url.bytes().any(|b| b <= b' ' || b >= 0x7f) {
        return Err(bad());
    }
    let (https, rest) = if let Some(r) = url.strip_prefix("https://") {
        (true, r)
    } else if let Some(r) = url.strip_prefix("http://") {
        (false, r)
    } else {
        return Err(bad());
    };
    let authority = &rest[..rest.find('/').unwrap_or(rest.len())];
    if authority.contains('@') || url.contains(['?', '#', '\\']) {
        return Err(format!(
            "registry `{url}` must not contain user information (`@`), a query (`?`), a fragment (`#`) or a backslash"
        ));
    }
    let h = if authority.starts_with('[') {
        authority.find(']').ok_or_else(bad)? + 1
    } else {
        authority.find(':').unwrap_or(authority.len())
    };
    let (host, port) = authority.split_at(h);
    if !port.is_empty() {
        let digits = port.strip_prefix(':').ok_or_else(bad)?;
        if digits.is_empty() || digits.len() > 5 || !digits.bytes().all(|b| b.is_ascii_digit()) {
            return Err(bad());
        }
    }
    let host_ok = if https { !host.is_empty() } else { host == "localhost" || host == "127.0.0.1" };
    if !host_ok {
        return Err(bad());
    }
    Ok(())
}

/// `text` with every character outside printable ASCII (control characters
/// and every non-ASCII character) replaced by one `?`, so text from a
/// registry or from the HTTP client cannot drive the terminal. The rule is
/// the self-hosted client's (selfhost/src/registry.carriage), whose messages
/// are printable ASCII.
pub fn clean(text: &str) -> String {
    text.chars().map(|c| if c == ' ' || c.is_ascii_graphic() { c } else { '?' }).collect()
}

/// Package names the registry accepts: 1 to 64 ASCII letters, digits, `-`
/// or `_`, starting with a letter or digit.
pub fn valid_name(name: &str) -> bool {
    let mut chars = name.chars();
    name.len() <= 64
        && chars.next().is_some_and(|c| c.is_ascii_alphanumeric())
        && chars.all(|c| c.is_ascii_alphanumeric() || c == '-' || c == '_')
}

/// Exactly `major.minor.patch`, numeric, without leading zeros.
pub fn valid_version(version: &str) -> bool {
    let parts: Vec<&str> = version.split('.').collect();
    parts.len() == 3
        && parts.iter().all(|p| {
            !p.is_empty() && p.len() <= 9 && p.bytes().all(|b| b.is_ascii_digit()) && (*p == "0" || !p.starts_with('0'))
        })
}

fn agent() -> &'static ureq::Agent {
    static AGENT: OnceLock<ureq::Agent> = OnceLock::new();
    AGENT.get_or_init(|| {
        // Set the provider and the certificate source explicitly: ureq does not
        // pick a default on its own, and would panic on the first https request.
        let tls = ureq::tls::TlsConfig::builder()
            .root_certs(ureq::tls::RootCerts::PlatformVerifier)
            .unversioned_rustls_crypto_provider(Arc::new(rustls::crypto::aws_lc_rs::default_provider()))
            .build();
        ureq::Agent::new_with_config(
            ureq::Agent::config_builder()
                .tls_config(tls)
                .http_status_as_error(false)
                .max_redirects(0)
                .timeout_connect(Some(Duration::from_secs(15)))
                .timeout_global(Some(Duration::from_secs(120)))
                .build(),
        )
    })
}

struct Reply {
    status: u16,
    body: Vec<u8>,
}

fn finish(
    result: Result<ureq::http::Response<ureq::Body>, ureq::Error>,
    url: &str,
    limit: u64,
) -> Result<Reply, String> {
    let mut resp = result.map_err(|e| format!("cannot reach the registry at {url}: {}", clean(&e.to_string())))?;
    let status = resp.status().as_u16();
    let body = resp
        .body_mut()
        .with_config()
        .limit(limit)
        .read_to_vec()
        .map_err(|e| format!("reading the registry response from {url} failed: {}", clean(&e.to_string())))?;
    Ok(Reply { status, body })
}

/// The `error` text of a registry JSON reply, or the bare status.
fn server_message(reply: &Reply) -> String {
    serde_json::from_slice::<serde_json::Value>(&reply.body)
        .ok()
        .and_then(|v| v.get("error").and_then(|e| e.as_str()).map(clean))
        .unwrap_or_else(|| format!("registry answered HTTP {}", reply.status))
}

fn sha256_hex(data: &[u8]) -> String {
    let mut h = Sha256::new();
    h.update(data);
    h.hex()
}

/// Versions of `name` listed by the registry. An unknown package gives an
/// empty list.
pub fn index(base: &str, name: &str) -> Result<Vec<RemoteVersion>, String> {
    let url = format!("{base}{API}/{name}/index");
    let reply = finish(agent().get(&url).call(), &url, INDEX_LIMIT)?;
    match reply.status {
        200 => parse_index(&reply.body, name),
        404 => Ok(Vec::new()),
        _ => Err(server_message(&reply)),
    }
}

fn parse_index(body: &[u8], name: &str) -> Result<Vec<RemoteVersion>, String> {
    let value: serde_json::Value =
        serde_json::from_slice(body).map_err(|e| format!("registry index for `{name}` is not valid JSON: {e}"))?;
    let entries = value.get("versions").and_then(|v| v.as_array()).ok_or("registry index has no `versions` list")?;
    let mut out = Vec::new();
    for entry in entries {
        let version = entry.get("version").and_then(|v| v.as_str()).unwrap_or_default();
        let sha = entry.get("sha256").and_then(|v| v.as_str()).unwrap_or_default();
        let sha_ok = sha.len() == 64 && sha.bytes().all(|b| b.is_ascii_hexdigit());
        if valid_version(version) && sha_ok {
            let yanked = entry.get("yanked").and_then(|v| v.as_bool()).unwrap_or(false);
            out.push(RemoteVersion { version: version.to_string(), sha256: sha.to_ascii_lowercase(), yanked });
        }
    }
    Ok(out)
}

/// Download the archive of `name` `version` and check it against `sha256`
/// from the registry index before anything is unpacked.
pub fn download(base: &str, name: &str, version: &str, sha256: &str) -> Result<Vec<u8>, String> {
    let url = format!("{base}{API}/{name}/{version}.tar");
    let reply = finish(agent().get(&url).call(), &url, MAX_ARCHIVE_BYTES as u64)?;
    if reply.status != 200 {
        return Err(format!("downloading `{name}` {version}: {}", server_message(&reply)));
    }
    let actual = sha256_hex(&reply.body);
    if actual != sha256 {
        return Err(format!(
            "checksum mismatch for `{name}` {version}: the archive does not match the sha256 in the registry index \
             (index {sha256}, archive {actual}); refusing to install"
        ));
    }
    Ok(reply.body)
}

/// Fetch `remote` into the local Depot at `<depot>/<name>/<version>`. The
/// archive is verified, its manifest is checked, and the local checksum
/// file is written, so the cached copy behaves like a locally published one.
pub fn install(base: &str, name: &str, remote: &RemoteVersion, depot: &Path) -> Result<(), String> {
    let bytes = download(base, name, &remote.version, &remote.sha256)?;
    let files = tar::read(&bytes).map_err(|e| format!("`{name}` {}: {e}", remote.version))?;
    let dir = freight::package_parent(depot, name)?;
    let target = dir.join(&remote.version);
    if let Ok(meta) = std::fs::symlink_metadata(&target) {
        let is_link = meta.file_type().is_symlink();
        #[cfg(windows)]
        let is_link = is_link || std::os::windows::fs::MetadataExt::file_attributes(&meta) & 0x400 != 0;
        if is_link {
            return Err(format!("cannot use linked package target {}", target.display()));
        }
        return Ok(());
    }
    let staging = freight::staging_dir(&dir, &remote.version)?;
    if let Err(e) = write_package(&staging, name, &remote.version, &files) {
        let _ = std::fs::remove_dir_all(&staging);
        return Err(e);
    }
    if std::fs::symlink_metadata(&target).is_ok() {
        let _ = std::fs::remove_dir_all(&staging);
        return Err(format!("package target {} appeared during staging; retry resolution", target.display()));
    }
    let result = std::fs::rename(&staging, &target).map_err(|e| format!("cannot cache {}: {e}", target.display()));
    if result.is_err() {
        let _ = std::fs::remove_dir_all(&staging);
    }
    result
}

fn write_package(dir: &Path, name: &str, version: &str, files: &[(String, Vec<u8>)]) -> Result<(), String> {
    for (path, data) in files {
        let to = dir.join(path);
        let parent = to.parent().unwrap_or(dir);
        std::fs::create_dir_all(parent).map_err(|e| format!("cannot create {}: {e}", parent.display()))?;
        std::fs::write(&to, data).map_err(|e| format!("cannot write {}: {e}", to.display()))?;
    }
    let text = std::fs::read_to_string(dir.join(crate::MANIFEST))
        .map_err(|_| format!("`{name}` {version} has no {}", crate::MANIFEST))?;
    let m = manifest::parse(&text).map_err(|e| format!("`{name}` {version}: {e}"))?;
    if m.name != name || m.version != version {
        return Err(format!("registry package `{name}` {version} declares `{}` {}", m.name, m.version));
    }
    freight::check_publishable(&m).map_err(|e| format!("`{name}` {version}: {e}"))?;
    let sum = freight::checksum(dir)?;
    std::fs::write(dir.join(freight::CHECKSUM_FILE), sum).map_err(|e| format!("cannot write checksum: {e}"))
}

/// Upload the package at `root` to the registry at `base`, using the token
/// stored for that registry by `train login`. Returns the archive sha256.
pub fn publish_package(base: &str, root: &Path, m: &Manifest) -> Result<String, String> {
    if !valid_name(&m.name) {
        return Err(format!(
            "package name `{}` is not valid for the registry: use 1 to 64 letters, digits, `-` or `_`, starting with a letter or digit",
            m.name
        ));
    }
    if !valid_version(&m.version) {
        return Err(format!("version `{}` must be exactly major.minor.patch", m.version));
    }
    freight::check_publishable(m)?;
    let archive = tar::write(&freight::package_files(root)?)?;
    if archive.len() > MAX_ARCHIVE_BYTES {
        return Err("the package archive is larger than 10 MiB".into());
    }
    let token = token_for(base)?;
    let url = format!("{base}{API}/{}/{}", m.name, m.version);
    let reply = finish(
        agent()
            .put(&url)
            .header("Authorization", format!("Bearer {token}"))
            .header("Content-Type", "application/x-tar")
            .send(&archive[..]),
        &url,
        ERROR_LIMIT,
    )?;
    if reply.status == 201 {
        let value: serde_json::Value =
            serde_json::from_slice(&reply.body).map_err(|e| format!("registry reply is not JSON: {e}"))?;
        let reported = value.get("sha256").and_then(|v| v.as_str()).unwrap_or_default().to_ascii_lowercase();
        let local = sha256_hex(&archive);
        if reported != local {
            return Err(format!(
                "the registry reported sha256 `{}` for the upload, but the archive's sha256 is {local}",
                clean(&reported)
            ));
        }
        return Ok(local);
    }
    if reply.status == 401 {
        return Err(format!("{}; create a new token and run `train login <token>`", server_message(&reply)));
    }
    Err(server_message(&reply))
}

/// A request that changes something: `method` on `url` with the stored
/// token and an optional body. Replies other than `200` become the
/// registry's message.
fn change(base: &str, method: &str, tail: &str, body: Option<(&str, &[u8])>) -> Result<serde_json::Value, String> {
    let token = token_for(base)?;
    let url = format!("{base}{API}{tail}");
    let auth = format!("Bearer {token}");
    let result = match (method, body) {
        ("PUT", Some((kind, data))) => {
            agent().put(&url).header("Authorization", &auth).header("Content-Type", kind).send(data)
        }
        ("PUT", None) => agent().put(&url).header("Authorization", &auth).send_empty(),
        ("POST", _) => agent().post(&url).header("Authorization", &auth).send_empty(),
        _ => agent().delete(&url).header("Authorization", &auth).call(),
    };
    let reply = finish(result, &url, ERROR_LIMIT)?;
    if reply.status == 200 {
        return serde_json::from_slice(&reply.body).map_err(|e| format!("registry reply is not JSON: {e}"));
    }
    if reply.status == 401 {
        return Err(format!("{}; create a new token and run `train login <token>`", server_message(&reply)));
    }
    Err(server_message(&reply))
}

/// Send `text` as the README of a published version.
pub fn set_readme(base: &str, name: &str, version: &str, text: &[u8]) -> Result<(), String> {
    change(base, "PUT", &format!("/{name}/{version}/readme"), Some(("text/markdown; charset=utf-8", text))).map(|_| ())
}

/// Yank `version` of `name`, or undo the yank.
pub fn yank(base: &str, name: &str, version: &str, undo: bool) -> Result<(), String> {
    change(base, if undo { "DELETE" } else { "POST" }, &format!("/{name}/{version}/yank"), None).map(|_| ())
}

fn owner_list(value: &serde_json::Value) -> Vec<String> {
    value
        .get("owners")
        .and_then(|v| v.as_array())
        .map(|list| list.iter().filter_map(|o| o.as_str()).map(clean).collect())
        .unwrap_or_default()
}

/// The accounts that own `name`.
pub fn owners(base: &str, name: &str) -> Result<Vec<String>, String> {
    let url = format!("{base}{API}/{name}/owners");
    let reply = finish(agent().get(&url).call(), &url, INDEX_LIMIT)?;
    if reply.status != 200 {
        return Err(server_message(&reply));
    }
    let value = serde_json::from_slice(&reply.body).map_err(|e| format!("registry reply is not JSON: {e}"))?;
    Ok(owner_list(&value))
}

/// Add `account` to the owners of `name`, or remove it. The owners afterwards.
pub fn change_owner(base: &str, name: &str, account: &str, remove: bool) -> Result<Vec<String>, String> {
    if !valid_account(account) {
        return Err(format!(
            "`{}` is not an account name: 3 to 32 lowercase letters, digits or `-`, starting with a letter",
            clean(account)
        ));
    }
    change(base, if remove { "DELETE" } else { "PUT" }, &format!("/{name}/owners/{account}"), None)
        .map(|v| owner_list(&v))
}

/// Account names of the registry: 3 to 32 lowercase letters, digits or `-`,
/// starting with a letter.
pub fn valid_account(name: &str) -> bool {
    (3..=32).contains(&name.len())
        && name.as_bytes()[0].is_ascii_lowercase()
        && name.bytes().all(|b| b.is_ascii_lowercase() || b.is_ascii_digit() || b == b'-')
}

/// One search result.
#[derive(Debug, PartialEq)]
pub struct Found {
    pub name: String,
    pub latest: String,
    pub description: String,
}

/// `text` percent-encoded for a query string: everything but ASCII letters,
/// digits, `-`, `.`, `_` and `~`.
pub fn percent_encode(text: &str) -> String {
    let mut out = String::new();
    for b in text.bytes() {
        if b.is_ascii_alphanumeric() || matches!(b, b'-' | b'.' | b'_' | b'~') {
            out.push(b as char);
        } else {
            out.push_str(&format!("%{b:02X}"));
        }
    }
    out
}

/// Packages matching `query`: the first page of results and the total.
pub fn search(base: &str, query: &str) -> Result<(Vec<Found>, u64), String> {
    let url = format!("{base}{API}/search?q={}&per_page=20", percent_encode(query));
    let reply = finish(agent().get(&url).call(), &url, INDEX_LIMIT)?;
    if reply.status != 200 {
        return Err(server_message(&reply));
    }
    parse_search(&reply.body)
}

fn parse_search(body: &[u8]) -> Result<(Vec<Found>, u64), String> {
    let value: serde_json::Value =
        serde_json::from_slice(body).map_err(|e| format!("registry reply is not JSON: {e}"))?;
    let list = value.get("packages").and_then(|v| v.as_array()).ok_or("registry reply has no `packages` list")?;
    let mut out = Vec::new();
    for item in list {
        let text = |key: &str| item.get(key).and_then(|v| v.as_str()).unwrap_or_default();
        if valid_name(text("name")) && valid_version(text("latest")) {
            out.push(Found {
                name: text("name").to_string(),
                latest: text("latest").to_string(),
                description: clean(text("description")),
            });
        }
    }
    let shown = out.len() as u64;
    let total = value.get("total").and_then(|v| v.as_u64()).unwrap_or(shown).max(shown);
    Ok((out, total))
}

/// `$TRAIN_HOME` (the `.train` directory), else `~/.train`.
fn train_home() -> Result<PathBuf, String> {
    if let Some(h) = std::env::var_os("TRAIN_HOME") {
        return Ok(PathBuf::from(h));
    }
    let user = std::env::var_os(if cfg!(windows) { "USERPROFILE" } else { "HOME" })
        .ok_or("cannot find the home directory; set TRAIN_HOME")?;
    Ok(PathBuf::from(user).join(".train"))
}

/// Where `train login` keeps tokens: `~/.train/credentials`.
pub fn credentials_path() -> Result<PathBuf, String> {
    Ok(train_home()?.join("credentials"))
}

/// Tokens keyed by registry URL. The file is a list of `[url]` sections, each
/// with `token = "..."`.
fn read_credentials(path: &Path) -> Result<BTreeMap<String, String>, String> {
    let text = match std::fs::read_to_string(path) {
        Ok(t) => t,
        Err(e) if e.kind() == ErrorKind::NotFound => return Ok(BTreeMap::new()),
        Err(e) => return Err(format!("cannot read {}: {e}", path.display())),
    };
    let mut map = BTreeMap::new();
    let mut section: Option<String> = None;
    for line in text.lines().map(str::trim) {
        if line.is_empty() || line.starts_with('#') {
            continue;
        }
        if let Some(url) = line.strip_prefix('[').and_then(|l| l.strip_suffix(']')) {
            section = Some(url.trim().to_string());
            continue;
        }
        let token = line
            .strip_prefix("token")
            .and_then(|r| r.trim_start().strip_prefix('='))
            .map(|v| v.trim().trim_matches('"'));
        if let (Some(url), Some(token)) = (&section, token) {
            map.insert(url.clone(), token.to_string());
        }
    }
    Ok(map)
}

fn write_credentials(path: &Path, map: &BTreeMap<String, String>) -> Result<(), String> {
    let mut text = String::from("# Written by `train login`. Keep this file private.\n");
    for (url, token) in map {
        text.push_str(&format!("\n[{url}]\ntoken = \"{token}\"\n"));
    }
    if let Some(dir) = path.parent() {
        std::fs::create_dir_all(dir).map_err(|e| format!("cannot create {}: {e}", dir.display()))?;
    }
    let mut options = std::fs::OpenOptions::new();
    options.write(true).create(true).truncate(true);
    #[cfg(unix)]
    {
        use std::os::unix::fs::OpenOptionsExt;
        options.mode(0o600);
    }
    let mut file = options.open(path).map_err(|e| format!("cannot write {}: {e}", path.display()))?;
    #[cfg(unix)]
    {
        use std::os::unix::fs::PermissionsExt;
        file.set_permissions(std::fs::Permissions::from_mode(0o600))
            .map_err(|e| format!("cannot restrict {}: {e}", path.display()))?;
    }
    file.write_all(text.as_bytes()).map_err(|e| format!("cannot write {}: {e}", path.display()))
}

fn valid_token(token: &str) -> bool {
    token.len() >= 20
        && token.len() <= 256
        && token.starts_with("trn_")
        && token[4..].bytes().all(|b| b.is_ascii_alphanumeric() || b == b'-' || b == b'_')
}

/// Store `token` for the registry at `base`. Returns the credentials file.
pub fn login(base: &str, token: &str) -> Result<PathBuf, String> {
    if !valid_token(token) {
        return Err("a Depot token starts with `trn_` and contains only letters, digits, `-` and `_`".into());
    }
    let path = credentials_path()?;
    let mut map = read_credentials(&path)?;
    map.insert(base.to_string(), token.to_string());
    write_credentials(&path, &map)?;
    Ok(path)
}

/// Forget the token stored for the registry at `base`. Returns the
/// credentials file and whether a token was there.
pub fn logout(base: &str) -> Result<(PathBuf, bool), String> {
    let path = credentials_path()?;
    let mut map = read_credentials(&path)?;
    let had = map.remove(base).is_some();
    if had {
        write_credentials(&path, &map)?;
    }
    Ok((path, had))
}

fn token_for(base: &str) -> Result<String, String> {
    read_credentials(&credentials_path()?)?
        .remove(base)
        .ok_or_else(|| format!("no token for {base}; run `train login <token> --registry {base}` first"))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn registry_urls_must_be_https_or_localhost() {
        assert_eq!(registry_url(Some("https://trainlang.xyz/")).unwrap(), "https://trainlang.xyz");
        assert!(registry_url(Some("http://127.0.0.1:8080")).is_ok());
        assert!(registry_url(Some("http://localhost")).is_ok());
        assert!(registry_url(Some("http://example.com")).is_err());
        assert!(registry_url(Some("ftp://trainlang.xyz")).is_err());
        assert!(registry_url(Some("https://")).is_err());
        assert!(registry_url(Some("https://a b.xyz")).is_err());
        for good in
            ["https://trainlang.xyz:8443/depot", "https://[::1]:443", "http://localhost:8080/x", "http://127.0.0.1/"]
        {
            assert!(registry_url(Some(good)).is_ok(), "{good}");
        }
        for bad in [
            "http://localhost:@evil.example/",
            "http://127.0.0.1:@evil.example",
            "http://localhost@evil.example",
            "https://user:pw@trainlang.xyz",
            "https://trainlang.xyz/?a=b",
            "https://trainlang.xyz/#x",
            "https://trainlang.xyz\\@evil",
            "http://localhost.evil.example",
            "http://localhost:80x",
            "http://localhost:123456",
            "http://localhost:",
            "http://[::1]:8080",
            "HTTPS://trainlang.xyz",
            "https://:443",
            "https://train\u{e9}.xyz",
            "https://trainlang.xyz\u{7}",
        ] {
            assert!(registry_url(Some(bad)).is_err(), "{bad}");
        }
    }

    #[test]
    fn control_characters_are_cleaned() {
        assert_eq!(clean("bad\u{1b}[31mred\n\u{9b}x \u{e9}t\u{e9}"), "bad?[31mred??x ?t?");
    }

    #[test]
    fn names_and_versions() {
        assert!(valid_name("geo-2_x"));
        assert!(!valid_name("-geo"));
        assert!(!valid_name("../geo"));
        assert!(!valid_name(""));
        assert!(valid_version("1.0.0"));
        assert!(!valid_version("1.0"));
        assert!(!valid_version("01.0.0"));
        assert!(!valid_version("1.0.0-beta"));
    }

    #[test]
    fn index_entries_are_filtered() {
        let body = br#"{"name":"geo","versions":[
            {"version":"1.0.0","sha256":"AB00000000000000000000000000000000000000000000000000000000000000"},
            {"version":"x","sha256":"00"},
            {"version":"1.0.1","sha256":"nothex"}]}"#;
        let v = parse_index(body, "geo").unwrap();
        assert_eq!(v.len(), 1);
        assert_eq!(v[0].version, "1.0.0");
        assert_eq!(v[0].sha256, "ab00000000000000000000000000000000000000000000000000000000000000");
    }

    #[test]
    fn yanked_flags_and_search_results_are_read() {
        let body = br#"{"versions":[
            {"version":"1.0.0","sha256":"ab00000000000000000000000000000000000000000000000000000000000000","yanked":true},
            {"version":"1.0.1","sha256":"ab00000000000000000000000000000000000000000000000000000000000000"}]}"#;
        let v = parse_index(body, "geo").unwrap();
        assert_eq!((v[0].yanked, v[1].yanked), (true, false));
        let body = br#"{"total":7,"packages":[
            {"name":"geo","latest":"1.2.0","description":"Shapes \u001b[31m"},
            {"name":"../x","latest":"1.0.0"},{"name":"units","latest":"0.3.1"}]}"#;
        let (found, total) = parse_search(body).unwrap();
        assert_eq!(total, 7);
        assert_eq!(found.len(), 2);
        assert_eq!(found[0].description, "Shapes ?[31m");
        assert_eq!(percent_encode("a b&c=d/~e.f"), "a%20b%26c%3Dd%2F~e.f");
        assert!(valid_account("al-ice9") && !valid_account("Al") && !valid_account("9lives") && !valid_account("ab"));
    }

    #[test]
    fn credentials_round_trip() {
        let dir = std::env::temp_dir().join(format!("train-creds-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        let path = dir.join("credentials");
        let mut map = BTreeMap::new();
        map.insert("https://trainlang.xyz".to_string(), "trn_abcdefghijklmnopqrstu".to_string());
        map.insert("http://127.0.0.1:9".to_string(), "trn_ABCDEFGHIJKLMNOPQRSTU".to_string());
        write_credentials(&path, &map).unwrap();
        assert_eq!(read_credentials(&path).unwrap(), map);
        assert!(!valid_token("trn_bad token"));
        assert!(!valid_token("nope"));
        let _ = std::fs::remove_dir_all(dir);
    }
}
