use std::{fs, path::Path, process::Command};

fn write(path: &Path, text: &str) {
    fs::create_dir_all(path.parent().unwrap()).unwrap();
    fs::write(path, text).unwrap();
}

fn train(dir: &Path, args: &[&str]) -> (bool, String, String) {
    // Never reach the public registry from tests: an unreachable local port.
    let out = Command::new(env!("CARGO_BIN_EXE_train"))
        .current_dir(dir)
        .env("TRAIN_REGISTRY", "http://127.0.0.1:1")
        .args(args)
        .output()
        .unwrap();
    let text = |b: &[u8]| String::from_utf8_lossy(b).replace("\r\n", "\n");
    (out.status.success(), text(&out.stdout), text(&out.stderr))
}

/// `app` depends on `geo` (path), which depends on `units`.
fn workspace(name: &str) -> std::path::PathBuf {
    let ws = std::env::temp_dir().join(format!("train freight {name} {}", std::process::id()));
    let _ = fs::remove_dir_all(&ws);
    write(
        &ws.join("app/manifest.freight"),
        "freight { name: \"app\", version: \"0.1.0\", dependencies { geo { path: \"../geo\", version: \"^1.2\" } } }",
    );
    write(
        &ws.join("app/src/main.train"),
        "board geo;\nboard geo.shapes;\n\ndepart {\n    say(shapes.square(geo.double(3)));\n}\n",
    );
    write(
        &ws.join("geo/manifest.freight"),
        "freight { name: \"geo\", version: \"1.4.0\", dependencies { units { path: \"../units\" } } }",
    );
    write(
        &ws.join("geo/src/lib.carriage"),
        "carriage geo;\n\nboard units;\n\npub fn double(x: i64) -> i64 {\n    units.scale(x, 2)\n}\n",
    );
    write(
        &ws.join("geo/src/shapes.carriage"),
        "carriage geo.shapes;\n\npub fn square(x: i64) -> i64 {\n    x * x\n}\n",
    );
    write(&ws.join("units/manifest.freight"), "freight { name: \"units\", version: \"0.3.1\" }");
    write(
        &ws.join("units/src/lib.carriage"),
        "carriage units;\n\npub fn scale(x: i64, k: i64) -> i64 {\n    x * k\n}\n",
    );
    ws
}

#[test]
fn path_dependencies_resolve_and_lock() {
    let ws = workspace("resolve");
    let app = ws.join("app");
    let (ok, out, err) = train(&app, &["depart", "-q"]);
    assert!(ok, "{err}");
    assert_eq!(out, "36\n");
    let lock = fs::read_to_string(app.join("freight.lock")).unwrap();
    assert!(lock.contains("name = \"geo\"\nversion = \"1.4.0\"\npath = \"../geo\""), "{lock}");
    assert!(lock.contains("name = \"units\"\nversion = \"0.3.1\"\npath = \"../units\""), "{lock}");
    assert!(lock.contains("checksum = \"sha256:"), "{lock}");

    // Unchanged sources keep the lockfile valid under --locked.
    let (ok, _, err) = train(&app, &["inspect", "--locked", "-q"]);
    assert!(ok, "{err}");
    // Editing a dependency changes its checksum.
    write(
        &ws.join("units/src/lib.carriage"),
        "carriage units;\n\npub fn scale(x: i64, k: i64) -> i64 {\n    k * x\n}\n",
    );
    let (ok, _, err) = train(&app, &["inspect", "--locked", "-q"]);
    assert!(!ok && err.contains("freight.lock is out of date"), "{err}");
    let (ok, _, err) = train(&app, &["inspect", "-q"]);
    assert!(ok, "{err}");
    assert_ne!(fs::read_to_string(app.join("freight.lock")).unwrap(), lock);
    fs::remove_dir_all(ws).unwrap();
}

#[test]
fn resolution_errors_are_reported() {
    let ws = workspace("errors");
    let app = ws.join("app");
    let manifest = |deps: &str| format!("freight {{ name: \"app\", version: \"0.1.0\", dependencies {{ {deps} }} }}");

    write(&app.join("manifest.freight"), &manifest("geo { path: \"../geo\", version: \"^2\" }"));
    let (ok, _, err) = train(&app, &["inspect"]);
    assert!(!ok && err.contains("requires version `^2`"), "{err}");

    write(&app.join("manifest.freight"), &manifest("geo: \"1.0\""));
    let (ok, _, err) = train(&app, &["inspect"]);
    assert!(!ok && err.contains("is not in the Depot"), "{err}");

    write(&app.join("manifest.freight"), &manifest("shapes { path: \"../geo\" }"));
    let (ok, _, err) = train(&app, &["inspect"]);
    assert!(!ok && err.contains("dependency `shapes` points at package `geo`"), "{err}");

    write(
        &ws.join("units/manifest.freight"),
        "freight { name: \"units\", version: \"0.3.1\", dependencies { geo { path: \"../geo\" } } }",
    );
    write(&app.join("manifest.freight"), &manifest("geo { path: \"../geo\" }"));
    let (ok, _, err) = train(&app, &["inspect"]);
    assert!(!ok && err.contains("dependency cycle: app -> geo -> units -> geo"), "{err}");
    fs::remove_dir_all(ws).unwrap();
}

#[test]
fn missing_package_carriage_is_t0032() {
    let ws = workspace("missing");
    let app = ws.join("app");
    write(&app.join("src/main.train"), "board geo.nothing;\n\ndepart {}\n");
    let (ok, _, err) = train(&app, &["inspect", "--color", "never"]);
    assert!(!ok && err.contains("T0032") && err.contains("package `geo` has no carriage `geo.nothing`"), "{err}");
    fs::remove_dir_all(ws).unwrap();
}

#[test]
fn depot_publish_resolve_and_lock() {
    let ws = workspace("depot");
    let depot = ws.join("depot");
    let run = |dir: &Path, args: &[&str]| {
        let out = Command::new(env!("CARGO_BIN_EXE_train"))
            .current_dir(dir)
            .env("TRAIN_DEPOT", &depot)
            .env("TRAIN_REGISTRY", "http://127.0.0.1:1")
            .args(args)
            .output()
            .unwrap();
        (
            out.status.success(),
            String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"),
            String::from_utf8_lossy(&out.stderr).into_owned(),
        )
    };
    // units has no dependencies: publish 0.3.1, then 0.3.2.
    let (ok, _, err) = run(&ws.join("units"), &["publish", "--local"]);
    assert!(ok, "{err}");
    let (ok, _, err) = run(&ws.join("units"), &["publish", "--local"]);
    assert!(!ok && err.contains("already published"), "{err}");
    // geo depends on units by path, so it cannot be published as is.
    let (ok, _, err) = run(&ws.join("geo"), &["publish", "--local"]);
    assert!(!ok && err.contains("path dependency"), "{err}");

    let app = ws.join("app");
    write(
        &app.join("manifest.freight"),
        "freight { name: \"app\", version: \"0.1.0\", dependencies { units: \"^0.3.0\" } }",
    );
    write(&app.join("src/main.train"), "board units;\n\ndepart {\n    say(units.scale(5, 3));\n}\n");
    let (ok, out, err) = run(&app, &["depart", "-q"]);
    assert!(ok, "{err}");
    assert_eq!(out, "15\n");
    let lock = fs::read_to_string(app.join("freight.lock")).unwrap();
    assert!(lock.contains("name = \"units\"\nversion = \"0.3.1\"\nsource = \"depot\""), "{lock}");

    // A newer release does not move a locked build.
    write(&ws.join("units/manifest.freight"), "freight { name: \"units\", version: \"0.3.2\" }");
    let (ok, _, err) = run(&ws.join("units"), &["publish", "--local"]);
    assert!(ok, "{err}");
    let (ok, _, err) = run(&app, &["inspect", "--locked", "-q"]);
    assert!(ok, "{err}");
    // Tampering with a published package is detected.
    write(&depot.join("units/0.3.1/src/lib.carriage"), "carriage units;\npub fn scale(x: i64, k: i64) -> i64 { 0 }\n");
    let (ok, _, err) = run(&app, &["inspect", "-q"]);
    assert!(!ok && err.contains("differs from the version recorded in freight.lock"), "{err}");
    // Rewriting the Depot's own checksum file does not hide it from the lock.
    fs::remove_file(depot.join("units/0.3.1/.checksum")).unwrap();
    let (ok, _, err) = run(&app, &["inspect", "-q"]);
    assert!(!ok && err.contains("differs from the version recorded in freight.lock"), "{err}");
    fs::remove_dir_all(ws).unwrap();
}
