//! Remote Depot end to end: `scripts/depot_server.py` on a random localhost
//! port, driven by the `train` binary and by raw HTTP requests.
//!
//! The tests need a Python 3 interpreter (`python3`, `python` or `py -3`).
//! Without one each test prints a skip notice and passes.
use std::fs;
use std::io::{BufRead, BufReader, Read, Write};
use std::net::TcpStream;
use std::path::{Path, PathBuf};
use std::process::{Child, Command, Stdio};

fn write(path: &Path, text: &str) {
    fs::create_dir_all(path.parent().unwrap()).unwrap();
    fs::write(path, text).unwrap();
}

fn temp(tag: &str) -> PathBuf {
    let dir = std::env::temp_dir().join(format!("train registry {tag} {}", std::process::id()));
    let _ = fs::remove_dir_all(&dir);
    fs::create_dir_all(&dir).unwrap();
    dir
}

/// A Python 3 interpreter, as (program, leading arguments).
fn python() -> Option<(String, Vec<String>)> {
    let candidates: [(&str, Vec<String>); 3] =
        [("python3", vec![]), ("python", vec![]), ("py", vec!["-3".to_string()])];
    for (program, lead) in candidates {
        let Ok(out) = Command::new(program).args(&lead).arg("--version").output() else { continue };
        let text = format!("{}{}", String::from_utf8_lossy(&out.stdout), String::from_utf8_lossy(&out.stderr));
        if out.status.success() && text.starts_with("Python 3") {
            return Some((program.to_string(), lead));
        }
    }
    None
}

/// A running `depot_server.py`, stopped when dropped.
struct Server {
    child: Child,
    url: String,
    data: PathBuf,
    port: u16,
}

impl Drop for Server {
    fn drop(&mut self) {
        let _ = self.child.kill();
        let _ = self.child.wait();
    }
}

impl Server {
    /// Start the server, or return None (after saying so) without Python.
    fn start(tag: &str, env: &[(&str, &str)]) -> Option<Server> {
        let Some((program, lead)) = python() else {
            eprintln!("skipping registry test `{tag}`: no Python 3 interpreter found");
            return None;
        };
        let data = temp(&format!("{tag}-server")).join("data");
        let script = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../scripts/depot_server.py");
        let mut command = Command::new(program);
        command
            .args(lead)
            .arg(script)
            .args(["--host", "127.0.0.1", "--port", "0", "--data-dir"])
            .arg(&data)
            .env("DEPOT_RATE_TOKENS_PER_MINUTE", "1000")
            .env("DEPOT_RATE_PUBLISH_PER_MINUTE", "1000")
            .stdout(Stdio::piped())
            .stderr(Stdio::inherit());
        for (k, v) in env {
            command.env(k, v);
        }
        let mut child = command.spawn().expect("start python");
        let mut line = String::new();
        BufReader::new(child.stdout.take().unwrap()).read_line(&mut line).unwrap();
        let url = line
            .trim()
            .strip_prefix("Depot listening on ")
            .unwrap_or_else(|| panic!("unexpected server output: {line:?}"))
            .to_string();
        let port = url.rsplit(':').next().unwrap().parse().unwrap();
        Some(Server { child, url, data, port })
    }
}

/// The CLI with the registry, depot cache and credentials home set.
struct Env {
    home: PathBuf,
    depot: PathBuf,
    registry: String,
}

impl Env {
    fn run(&self, dir: &Path, args: &[&str]) -> (bool, String, String) {
        let out = Command::new(env!("CARGO_BIN_EXE_train"))
            .current_dir(dir)
            .env("TRAIN_HOME", &self.home)
            .env("TRAIN_DEPOT", &self.depot)
            .env("TRAIN_REGISTRY", &self.registry)
            .args(args)
            .output()
            .unwrap();
        let text = |b: &[u8]| String::from_utf8_lossy(b).replace("\r\n", "\n");
        (out.status.success(), text(&out.stdout), text(&out.stderr))
    }
}

fn env_for(tag: &str, registry: &str) -> Env {
    Env {
        home: temp(&format!("{tag}-home")),
        depot: temp(&format!("{tag}-cache")).join("depot"),
        registry: registry.into(),
    }
}

/// HTTP client that returns error statuses instead of failing.
fn agent() -> ureq::Agent {
    ureq::Agent::new_with_config(ureq::Agent::config_builder().http_status_as_error(false).build())
}

/// Create the account `label` and issue a token for it through
/// `POST /depot/api/v1/accounts` and `POST /depot/api/v1/tokens`.
fn issue_token(base: &str, label: &str) -> String {
    let post = |path: &str, body: String| {
        let mut resp = agent()
            .post(&format!("{base}/depot/api/v1/{path}"))
            .header("Content-Type", "application/json")
            .send(body.as_bytes())
            .unwrap();
        assert_eq!(resp.status().as_u16(), 201, "{path}");
        resp.body_mut().read_to_string().unwrap()
    };
    post("accounts", format!("{{\"name\": \"{label}\", \"password\": \"a long test password\"}}"));
    let text = post(
        "tokens",
        format!("{{\"account\": \"{label}\", \"password\": \"a long test password\", \"name\": \"{label}\"}}"),
    );
    let value: serde_json::Value = serde_json::from_str(&text).unwrap();
    value["token"].as_str().unwrap().to_string()
}

fn put(base: &str, path: &str, token: Option<&str>, body: &[u8]) -> (u16, String) {
    let mut req = agent().put(&format!("{base}{path}")).header("Content-Type", "application/x-tar");
    if let Some(t) = token {
        req = req.header("Authorization", format!("Bearer {t}"));
    }
    let mut resp = req.send(body).unwrap();
    (resp.status().as_u16(), resp.body_mut().read_to_string().unwrap_or_default())
}

/// A ustar archive with arbitrary names and type flags, for hostile-input tests.
fn raw_tar(entries: &[(&str, u8, &[u8])]) -> Vec<u8> {
    let mut out = Vec::new();
    for (name, kind, data) in entries {
        let mut h = [0u8; 512];
        h[..name.len()].copy_from_slice(name.as_bytes());
        h[100..108].copy_from_slice(b"0000644\0");
        h[124..136].copy_from_slice(format!("{:011o}\0", data.len()).as_bytes());
        h[148..156].copy_from_slice(b"        ");
        h[156] = *kind;
        h[257..263].copy_from_slice(b"ustar\0");
        let sum: u32 = h.iter().map(|&b| u32::from(b)).sum();
        h[148..156].copy_from_slice(format!("{sum:06o}\0 ").as_bytes());
        out.extend_from_slice(&h);
        out.extend_from_slice(data);
        out.resize(out.len() + (512 - data.len() % 512) % 512, 0);
    }
    out.extend_from_slice(&[0u8; 1024]);
    out
}

fn units_project(ws: &Path, version: &str) {
    write(&ws.join("units/manifest.freight"), &format!("freight {{ name: \"units\", version: \"{version}\" }}"));
    write(
        &ws.join("units/src/lib.carriage"),
        "carriage units;\n\npub fn scale(x: i64, k: i64) -> i64 {\n    x * k\n}\n",
    );
}

fn app_project(ws: &Path, dependency: &str) {
    write(
        &ws.join("app/manifest.freight"),
        &format!("freight {{ name: \"app\", version: \"0.1.0\", dependencies {{ {dependency} }} }}"),
    );
    write(&ws.join("app/src/main.train"), "board units;\n\ndepart {\n    say(units.scale(5, 3));\n}\n");
}

#[test]
fn publish_install_and_ownership() {
    let Some(srv) = Server::start("flow", &[]) else { return };
    let ws = temp("flow-ws");
    units_project(&ws, "0.3.1");
    app_project(&ws, "units: \"^0.3.0\"");
    let a = env_for("flow-a", &srv.url);

    // Publishing needs a login first; nothing is sent without one.
    let (ok, _, err) = a.run(&ws.join("units"), &["publish"]);
    assert!(!ok && err.contains("no token for"), "{err}");
    let token_a = issue_token(&srv.url, "publisher-a");
    let (ok, _, err) = a.run(&ws.join("units"), &["login", "trn_not-a-real-token-at-all-but-long-enough"]);
    assert!(ok, "{err}");
    let (ok, _, err) = a.run(&ws.join("units"), &["login", "not a token"]);
    assert!(!ok && err.contains("starts with `trn_`"), "{err}");
    let (ok, _, err) = a.run(&ws.join("units"), &["login", &token_a]);
    assert!(ok, "{err}");
    let creds = fs::read_to_string(a.home.join("credentials")).unwrap();
    assert!(creds.contains(&token_a) && creds.contains(&srv.url), "{creds}");

    // First publish, duplicate publish (409).
    let (ok, _, err) = a.run(&ws.join("units"), &["publish"]);
    assert!(ok, "{err}");
    assert!(err.contains("Published units 0.3.1"), "{err}");
    let (ok, _, err) = a.run(&ws.join("units"), &["publish"]);
    assert!(!ok && err.contains("already published"), "{err}");

    // The index lists the version with its archive checksum.
    let mut resp = agent().get(&format!("{}/depot/api/v1/units/index", srv.url)).call().unwrap();
    assert_eq!(resp.status().as_u16(), 200);
    let index: serde_json::Value = serde_json::from_str(&resp.body_mut().read_to_string().unwrap()).unwrap();
    assert_eq!(index["versions"][0]["version"], "0.3.1");
    assert_eq!(index["versions"][0]["sha256"].as_str().unwrap().len(), 64);
    assert!(index.get("owner").is_none(), "owner ids are not public");

    // A different publisher may not add versions to the package (403).
    let token_b = issue_token(&srv.url, "publisher-b");
    let b = env_for("flow-b", &srv.url);
    assert!(b.run(&ws.join("units"), &["login", &token_b]).0);
    write(&ws.join("units/manifest.freight"), "freight { name: \"units\", version: \"0.3.2\" }");
    let (ok, _, err) = b.run(&ws.join("units"), &["publish"]);
    assert!(!ok && err.contains("belongs to another publisher"), "{err}");
    // The owner may.
    let (ok, _, err) = a.run(&ws.join("units"), &["publish"]);
    assert!(ok, "{err}");

    // A project depending on units installs the newest matching version
    // from the registry into an empty local Depot, verified.
    let app = ws.join("app");
    let (ok, out, err) = a.run(&app, &["depart", "-q"]);
    assert!(ok, "{err}");
    assert_eq!(out, "15\n");
    let lock = fs::read_to_string(app.join("freight.lock")).unwrap();
    assert!(lock.contains("name = \"units\"\nversion = \"0.3.2\"\nsource = \"depot\""), "{lock}");
    assert!(a.depot.join("units/0.3.2/.checksum").is_file());
    let (ok, _, err) = a.run(&app, &["inspect", "--locked", "-q"]);
    assert!(ok, "{err}");

    // A package the registry does not have is reported as such.
    write(
        &app.join("manifest.freight"),
        "freight { name: \"app\", version: \"0.1.0\", dependencies { nothere: \"1.0.0\" } }",
    );
    let (ok, _, err) = a.run(&app, &["inspect"]);
    assert!(!ok && err.contains("is not in the Depot"), "{err}");
}

#[test]
fn checksum_mismatch_is_rejected() {
    let Some(srv) = Server::start("checksum", &[]) else { return };
    let ws = temp("checksum-ws");
    units_project(&ws, "0.3.1");
    app_project(&ws, "units: \"^0.3.0\"");
    let publisher = env_for("checksum-pub", &srv.url);
    let token = issue_token(&srv.url, "publisher");
    assert!(publisher.run(&ws.join("units"), &["login", &token]).0);
    let (ok, _, err) = publisher.run(&ws.join("units"), &["publish"]);
    assert!(ok, "{err}");

    // Corrupt the stored archive: the index still lists the original sha256.
    let archive = srv.data.join("packages/units/0.3.1.tar");
    let mut bytes = fs::read(&archive).unwrap();
    let last = bytes.len() - 1;
    bytes[last] ^= 0x01;
    fs::write(&archive, bytes).unwrap();

    let consumer = env_for("checksum-consumer", &srv.url);
    let (ok, _, err) = consumer.run(&ws.join("app"), &["inspect"]);
    assert!(!ok && err.contains("checksum mismatch"), "{err}");
    assert!(!consumer.depot.join("units").exists(), "nothing may be cached from a bad archive");
}

#[test]
fn hostile_uploads_are_rejected() {
    let Some(srv) = Server::start("hostile", &[]) else { return };
    let token = issue_token(&srv.url, "attacker");
    let good_manifest: &[u8] = b"freight { name: \"units\", version: \"0.4.0\" }";
    let lib: &[u8] = b"carriage units;\n";
    let cases: Vec<(&str, Vec<u8>, u16)> = vec![
        ("parent traversal", raw_tar(&[("manifest.freight", b'0', good_manifest), ("../evil.train", b'0', b"x")]), 400),
        ("absolute path", raw_tar(&[("manifest.freight", b'0', good_manifest), ("/tmp/evil.train", b'0', b"x")]), 400),
        ("backslash path", raw_tar(&[("manifest.freight", b'0', good_manifest), ("src\\evil.train", b'0', b"x")]), 400),
        (
            "symlink",
            raw_tar(&[("manifest.freight", b'0', good_manifest), ("src/link.train", b'2', b"/etc/passwd")]),
            400,
        ),
        ("directory entry", raw_tar(&[("manifest.freight", b'0', good_manifest), ("src/", b'5', b"")]), 400),
        ("file outside src", raw_tar(&[("manifest.freight", b'0', good_manifest), ("README.md", b'0', b"x")]), 400),
        (
            "manifest mismatch",
            raw_tar(&[("manifest.freight", b'0', b"freight { name: \"other\", version: \"0.4.0\" }")]),
            400,
        ),
        ("missing manifest", raw_tar(&[("src/lib.carriage", b'0', lib)]), 400),
        ("not a tar", b"hello world".to_vec(), 400),
    ];
    for (what, archive, expected) in cases {
        let (status, body) = put(&srv.url, "/depot/api/v1/units/0.4.0", Some(&token), &archive);
        assert_eq!(status, expected, "{what}: {body}");
    }
    // A good archive still goes through after all those rejections.
    let good = raw_tar(&[("manifest.freight", b'0', good_manifest), ("src/lib.carriage", b'0', lib)]);
    assert_eq!(put(&srv.url, "/depot/api/v1/units/0.4.0", Some(&token), &good).0, 201);

    // Authentication, route and version validation.
    assert_eq!(put(&srv.url, "/depot/api/v1/units/0.4.1", None, &good).0, 401);
    assert_eq!(put(&srv.url, "/depot/api/v1/units/0.4.1", Some("trn_forged-token-value-0123"), &good).0, 401);
    assert_eq!(put(&srv.url, "/depot/api/v1/units/0.4", Some(&token), &good).0, 400);
    assert_eq!(put(&srv.url, "/depot/api/v1/-units/0.4.1", Some(&token), &good).0, 400);
    assert_eq!(put(&srv.url, "/depot/api/v1/..%2Fx/0.4.1", Some(&token), &good).0, 400);

    // Oversized uploads are refused from the declared length, before the body is sent.
    let mut stream = TcpStream::connect(("127.0.0.1", srv.port)).unwrap();
    let head = format!(
        "PUT /depot/api/v1/units/0.4.1 HTTP/1.1\r\nHost: localhost\r\nAuthorization: Bearer {token}\r\n\
         Content-Length: {}\r\nConnection: close\r\n\r\n",
        10 * 1024 * 1024 + 1
    );
    stream.write_all(head.as_bytes()).unwrap();
    let mut reply = String::new();
    stream.read_to_string(&mut reply).unwrap();
    assert!(reply.starts_with("HTTP/1.0 413") || reply.starts_with("HTTP/1.1 413"), "{reply}");

    // Nothing rejected was stored.
    let mut resp = agent().get(&format!("{}/depot/api/v1/units/index", srv.url)).call().unwrap();
    let index: serde_json::Value = serde_json::from_str(&resp.body_mut().read_to_string().unwrap()).unwrap();
    assert_eq!(index["versions"].as_array().unwrap().len(), 1);
    assert!(!srv.data.join("packages/units/0.4.1.tar").exists());
}

#[test]
fn https_registry_reaches_the_tls_layer_without_panicking() {
    // A listener that accepts and drops every connection: the TLS handshake
    // fails, which must surface as an ordinary error.
    let listener = std::net::TcpListener::bind("127.0.0.1:0").unwrap();
    let port = listener.local_addr().unwrap().port();
    std::thread::spawn(move || {
        for stream in listener.incoming() {
            drop(stream);
        }
    });
    let ws = temp("tls-ws");
    units_project(&ws, "0.3.1");
    app_project(&ws, "units: \"^0.3.0\"");
    let env = env_for("tls", &format!("https://127.0.0.1:{port}"));
    let (ok, _, err) = env.run(&ws.join("app"), &["inspect"]);
    assert!(!ok && err.contains("cannot reach the registry"), "{err}");
    assert!(!err.contains("panicked"), "{err}");
}

#[test]
fn token_requests_are_validated_and_rate_limited() {
    let Some(srv) = Server::start("ratelimit", &[("DEPOT_RATE_TOKENS_PER_MINUTE", "4")]) else { return };
    let send = |path: &str, body: &str| {
        let mut resp = agent()
            .post(&format!("{}/depot/api/v1/{path}", srv.url))
            .header("Content-Type", "application/json")
            .send(body.as_bytes())
            .unwrap();
        (resp.status().as_u16(), resp.body_mut().read_to_string().unwrap_or_default())
    };
    let post = |body: &str| send("tokens", body);
    assert_eq!(send("accounts", "{\"name\": \"one\", \"password\": \"a long test password\"}").0, 201);
    assert_eq!(send("accounts", "{\"name\": \"one\", \"password\": \"a long test password\"}").0, 409);
    assert_eq!(send("accounts", "{\"name\": \"two\", \"password\": \"short\"}").0, 400);
    // A token belongs to an account, so a bare label is refused.
    assert_eq!(post("{\"name\": \"one\"}").0, 400);
    assert_eq!(post("not json").0, 400);
    assert_eq!(post("{\"account\": \"one\", \"password\": \"the wrong password\", \"name\": \"one\"}").0, 401);
    let good = "{\"account\": \"one\", \"password\": \"a long test password\", \"name\": \"one\"}";
    assert_eq!(post(good).0, 201);
    // Rejected requests still count: the fifth request in the minute is refused.
    let (status, body) = post(good);
    assert_eq!(status, 429, "{body}");
    // Only the issued tokens are stored, hashed.
    let stored = fs::read_to_string(srv.data.join("tokens.json")).unwrap();
    assert!(!stored.contains("trn_"), "tokens must not be stored in plain text");
}

#[test]
fn publish_attempts_are_rate_limited_per_client() {
    let Some(srv) = Server::start("publish-rate", &[("DEPOT_RATE_PUBLISH_PER_MINUTE", "2")]) else { return };
    // Attempts count before authentication, so anonymous floods are limited too.
    assert_eq!(put(&srv.url, "/depot/api/v1/units/0.4.0", None, b"x").0, 401);
    assert_eq!(put(&srv.url, "/depot/api/v1/units/0.4.0", None, b"x").0, 401);
    let (status, body) = put(&srv.url, "/depot/api/v1/units/0.4.0", None, b"x");
    assert_eq!(status, 429, "{body}");
}

/// A registry on a random localhost port that answers every request with
/// `reply(request head)`, a complete raw HTTP response, and records the
/// request heads it saw.
fn scripted_registry(reply: fn(&str) -> Vec<u8>) -> (u16, std::sync::Arc<std::sync::Mutex<Vec<String>>>) {
    let listener = std::net::TcpListener::bind("127.0.0.1:0").unwrap();
    let port = listener.local_addr().unwrap().port();
    let seen = std::sync::Arc::new(std::sync::Mutex::new(Vec::new()));
    let log = seen.clone();
    std::thread::spawn(move || {
        for stream in listener.incoming() {
            let Ok(mut stream) = stream else { continue };
            let mut data = Vec::new();
            let mut buf = [0u8; 8192];
            // The head, then as much body as Content-Length says.
            let head = loop {
                let n = stream.read(&mut buf).unwrap_or(0);
                if n == 0 {
                    break String::from_utf8_lossy(&data).into_owned();
                }
                data.extend_from_slice(&buf[..n]);
                if let Some(end) = data.windows(4).position(|w| w == b"\r\n\r\n") {
                    let head = String::from_utf8_lossy(&data[..end]).into_owned();
                    let length: usize = head
                        .lines()
                        .find_map(|l| {
                            l.to_ascii_lowercase().strip_prefix("content-length:").map(|v| v.trim().to_string())
                        })
                        .and_then(|v| v.parse().ok())
                        .unwrap_or(0);
                    while data.len() < end + 4 + length {
                        let n = stream.read(&mut buf).unwrap_or(0);
                        if n == 0 {
                            break;
                        }
                        data.extend_from_slice(&buf[..n]);
                    }
                    break head;
                }
            };
            log.lock().unwrap().push(head.clone());
            let _ = stream.write_all(&reply(&head));
        }
    });
    (port, seen)
}

fn json_reply(status: &str, body: &str) -> Vec<u8> {
    format!(
        "HTTP/1.1 {status}\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
        body.len()
    )
    .into_bytes()
}

#[test]
fn registry_urls_with_user_information_are_refused() {
    let ws = temp("urls-ws");
    units_project(&ws, "0.3.1");
    let token = "trn_secret-token-value-0123456";
    for bad in [
        "http://localhost:@evil.example/",
        "http://127.0.0.1:@evil.example",
        "https://user@trainlang.xyz",
        "https://trainlang.xyz/?x=1",
        "https://trainlang.xyz/#top",
        "https://trainlang.xyz\\x",
        "http://localhost:99999x",
        "http://localhost.evil.example",
        "http://[::1]:8080",
        "HTTPS://trainlang.xyz",
    ] {
        let env = env_for("urls", bad);
        let (ok, _, err) = env.run(&ws.join("units"), &["login", token]);
        assert!(!ok && err.contains(&format!("registry `{}` must", bad.trim_end_matches('/'))), "{bad}: {err}");
        assert!(!env.home.join("credentials").exists(), "{bad}");
    }
    for good in ["http://localhost:8080/x", "http://127.0.0.1", "https://[::1]:443"] {
        let env = env_for("urls", good);
        let (ok, _, err) = env.run(&ws.join("units"), &["login", token]);
        assert!(ok, "{good}: {err}");
    }
    // A token stored (by hand) for such a URL is never sent anywhere.
    let (port, seen) = scripted_registry(|_| json_reply("201 Created", "{}"));
    for prefix in ["http://localhost:@", "http://127.0.0.1:@"] {
        let url = format!("{prefix}127.0.0.1:{port}");
        let env = env_for("urls-token", &url);
        write(&env.home.join("credentials"), &format!("[{url}]\ntoken = \"{token}\"\n"));
        let (ok, _, err) = env.run(&ws.join("units"), &["publish"]);
        assert!(!ok && err.contains("must not contain user information"), "{err}");
    }
    assert!(seen.lock().unwrap().is_empty(), "no request may reach the server");
}

#[test]
fn hostile_replies_are_cleaned_and_checked() {
    let ws = temp("replies-ws");
    units_project(&ws, "0.3.1");
    app_project(&ws, "units: \"^0.3.0\"");
    // Control characters in the server's error text are replaced.
    let (port, _) = scripted_registry(|_| {
        json_reply("500 Internal Server Error", r#"{"error":"no\u001b]0;pwned\u0007 way \u00e9"}"#)
    });
    let env = env_for("replies-esc", &format!("http://127.0.0.1:{port}"));
    let (ok, _, err) = env.run(&ws.join("app"), &["inspect"]);
    assert!(!ok && err.contains("no?]0;pwned? way ?") && !err.contains('\u{1b}'), "{err:?}");
    // An upload whose reported sha256 is not the archive's.
    let (port, _) = scripted_registry(|_| json_reply("201 Created", &format!(r#"{{"sha256":"{}"}}"#, "0".repeat(64))));
    let url = format!("http://127.0.0.1:{port}");
    let env = env_for("replies-sha", &url);
    assert!(env.run(&ws.join("units"), &["login", "trn_secret-token-value-0123456"]).0);
    let (ok, _, err) = env.run(&ws.join("units"), &["publish"]);
    assert!(!ok && err.contains("the registry reported sha256 `0000"), "{err}");
    // A chunked index (no Content-Length) larger than the 1 MiB limit.
    let (port, _) = scripted_registry(|_| {
        let mut out = b"HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\nConnection: close\r\n\r\n".to_vec();
        let chunk = vec![b' '; 65536];
        for _ in 0..40 {
            out.extend_from_slice(format!("{:x}\r\n", chunk.len()).as_bytes());
            out.extend_from_slice(&chunk);
            out.extend_from_slice(b"\r\n");
        }
        out.extend_from_slice(b"0\r\n\r\n");
        out
    });
    let env = env_for("replies-big", &format!("http://127.0.0.1:{port}"));
    let (ok, _, err) = env.run(&ws.join("app"), &["inspect"]);
    assert!(!ok && err.contains("reading the registry response from"), "{err}");
}
