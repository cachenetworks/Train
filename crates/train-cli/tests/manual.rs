use std::{fs, process::Command};

#[test]
fn doc_writes_pages_for_public_items() {
    let root = std::env::temp_dir().join(format!("train manual {}", std::process::id()));
    let _ = fs::remove_dir_all(&root);
    fs::create_dir_all(root.join("src")).unwrap();
    fs::write(root.join("manifest.freight"), "freight { name: \"depot-docs\", version: \"0.1.0\" }").unwrap();
    fs::write(
        root.join("src/main.train"),
        "board shapes;\n\n/// Entry helper.\nfn helper() {}\n\ndepart { helper(); say(shapes.area(2)); }\n",
    )
    .unwrap();
    fs::write(
        root.join("src/shapes.carriage"),
        "//! Geometry for <squares>.\ncarriage shapes;\n\n/// Area of a square\n/// with side `s`.\npub fn area(s: i64) -> i64 {\n    s * s\n}\n\nfn secret() {}\n\npub struct Square {\n    side: i64, // in metres\n}\n",
    )
    .unwrap();
    let out = Command::new(env!("CARGO_BIN_EXE_train")).current_dir(&root).arg("doc").output().unwrap();
    assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stderr));
    let index = fs::read_to_string(root.join("build/doc/index.html")).unwrap();
    assert!(index.contains("<a href=\"shapes.html\">shapes</a>") && index.contains("main.html"), "{index}");
    let page = fs::read_to_string(root.join("build/doc/shapes.html")).unwrap();
    assert!(page.contains("Geometry for &lt;squares&gt;."), "{page}");
    assert!(page.contains("<code>pub fn area(s: i64) -&gt; i64</code>"), "{page}");
    assert!(page.contains("Area of a square\nwith side `s`."), "{page}");
    assert!(page.contains("pub struct Square {\n    side: i64,\n}"), "{page}");
    assert!(!page.contains("secret"), "{page}");
    let main = fs::read_to_string(root.join("build/doc/main.html")).unwrap();
    assert!(main.contains("Entry helper."), "{main}");
    fs::remove_dir_all(root).unwrap();
}
