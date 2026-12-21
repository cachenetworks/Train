//! Debug information from the Train-written compiler: `trainself -g`.
//!
//! `trainself` is linked from the IR seeds (as in `selfhost_trainself.rs`).
//! With `-g` its LLVM backend attaches debug metadata (a compile unit, a
//! DIFile per module, a DISubprogram per function, `!dbg` locations on
//! instructions and `llvm.dbg.declare` for primitive scalar locals and
//! parameters), and clang turns it into DWARF here. Checked:
//!
//! - without `-g` the IR carries no debug metadata;
//! - every `tests/run-pass` program builds with `-g` (so LLVM's verifier
//!   accepts every emission path the corpus reaches: generics, closures,
//!   tasks, methods, modules, Railway) and prints the expected output;
//! - a multi-module program with a generic function, a closure and a task:
//!   `llvm-dwarfdump` shows the line table mapping to both source files and
//!   the right lines, the functions by name, and the scalar locals and
//!   parameters with their types;
//! - when `gdb` is installed, a batch session stops on a source line and
//!   prints locals;
//! - functions are named the way trainc names them (`main.total`,
//!   `shapes.Box.get`, `main.ident<i64>`, `main.Pair.first<bool>`,
//!   `railway.math.gcd`, `main.@closureN`, `depart`) with their IR symbols as
//!   linkage names, and trainc's own `-g` output names the same functions;
//! - there is one compile unit (as in trainc), and each function's
//!   DISubprogram and line rows name its own file: line tables and gdb
//!   `break file:line` resolve to the entry file, a carriage and Railway.
//!
//! Tools that are missing (clang, llvm-dwarfdump, gdb) skip their part with a
//! notice. Only ELF/DWARF on Linux is exercised; CodeView (Windows) and
//! Mach-O are emitted by the same code but not verified here.
use std::collections::BTreeSet;
use std::ffi::OsStr;
use std::path::{Path, PathBuf};
use std::process::{Command, Output};

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

fn tool_works(name: &str, arg: &str) -> bool {
    Command::new(name).arg(arg).output().is_ok_and(|o| o.status.success())
}

fn clang() -> Option<PathBuf> {
    if let Some(named) = std::env::var_os("TRAIN_CLANG") {
        return Some(PathBuf::from(named));
    }
    if tool_works("clang", "--version") {
        return Some(PathBuf::from("clang"));
    }
    let installed = Path::new(r"C:\Program Files\LLVM\bin\clang.exe");
    installed.is_file().then(|| installed.to_path_buf())
}

struct Trainself {
    home: PathBuf,
    exe: PathBuf,
    clang: PathBuf,
}

impl Trainself {
    /// Link `trainself` from the seeds into a fresh install layout.
    fn new(clang: PathBuf, tag: &str) -> Trainself {
        let root = repo();
        let rt = root.join("selfhost/rt");
        let seed = root.join("selfhost/seed");
        let home = std::env::temp_dir().join(format!("trainself-debuginfo-{tag}-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&home);
        std::fs::create_dir_all(home.join("rt")).unwrap();
        let platform = if cfg!(windows) { "platform_windows.ll" } else { "platform_unix.ll" };
        let fs_platform = if cfg!(windows) { "fs_windows.ll" } else { "fs_unix.ll" };
        for name in ["arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", fs_platform, platform] {
            std::fs::copy(rt.join(name), home.join("rt").join(name)).unwrap();
        }
        std::fs::copy(seed.join("rt.ll"), home.join("rt/rt.ll")).unwrap();
        let exe = home.join(locomotive::exe_name("trainself"));
        let mut link = Command::new(&clang);
        link.args(["-O1", "-Wno-override-module"]).arg(seed.join("trainself.ll"));
        for name in ["rt.ll", "arith.ll", "mem.ll", "exit.ll", "io.ll", "cli.ll", "fs.ll", fs_platform, platform] {
            link.arg(home.join("rt").join(name));
        }
        link.arg("-o").arg(&exe);
        if cfg!(windows) {
            link.arg("-Wl,/STACK:268435456");
        }
        let linked = link.output().unwrap();
        assert!(linked.status.success(), "clang rejected the seed: {}", String::from_utf8_lossy(&linked.stderr));
        Trainself { home, exe, clang }
    }

    fn run(&self, args: &[&OsStr], cwd: &Path) -> Output {
        let mut command = if cfg!(unix) {
            let mut c = Command::new("sh");
            c.arg("-c").arg("ulimit -s unlimited 2>/dev/null; exec \"$0\" \"$@\"").arg(&self.exe);
            c
        } else {
            Command::new(&self.exe)
        };
        let root = repo();
        command
            .args(args)
            .arg("--core")
            .arg(root.join("core"))
            .arg("--railway")
            .arg(root.join("railway"))
            .env_remove("TRAIN_RT")
            .env("TRAIN_CLANG", &self.clang)
            .current_dir(cwd);
        command.output().unwrap()
    }

    /// Build `entry` into `exe` with the extra flags; panics on failure.
    fn build(&self, entry: &Path, exe: &Path, flags: &[&str]) {
        let mut args: Vec<&OsStr> = vec![entry.as_os_str(), OsStr::new("-o"), exe.as_os_str()];
        args.extend(flags.iter().map(OsStr::new));
        let out = self.run(&args, &self.home);
        assert!(
            out.status.success(),
            "{} {flags:?}: {}{}",
            entry.display(),
            String::from_utf8_lossy(&out.stdout),
            String::from_utf8_lossy(&out.stderr)
        );
    }
}

impl Drop for Trainself {
    fn drop(&mut self) {
        let _ = std::fs::remove_dir_all(&self.home);
    }
}

fn run_in(exe: &Path, cwd: &Path) -> Output {
    Command::new(exe).current_dir(cwd).output().unwrap()
}

const MAIN: &str = "board shapes;

fn double<T>(x: T, f: fn(T) -> T) -> T {
    let once = f(x);
    f(once)
}

async fn worker(n: i64) -> i64 {
    let squared = n * n;
    squared + 1
}

fn total(limit: i64) -> i64 {
    let mut acc: i64 = 0;
    let ratio: f64 = 0.5;
    let flag: bool = limit > 2;
    for i in 0..limit { acc += i; }
    if flag { acc += 100; }
    acc + shapes.area(2, 3) + (ratio * 2.0) as i64
}

depart {
    let step: i64 = 3;
    let add: fn(i64) -> i64 = |v| v + step;
    say(double(4, add));
    let h = spawn worker(6);
    say(await h);
    say(total(5));
}
";

const SHAPES: &str = "carriage shapes;

pub fn area(w: i64, h: i64) -> i64 {
    let product = w * h;
    product
}
";

const EXPECTED: &str = "10\n37\n117\n";

/// `(file name, line)` pairs of the line table, as llvm-dwarfdump prints it.
fn line_rows(exe: &Path) -> BTreeSet<(String, u64)> {
    let out = Command::new("llvm-dwarfdump").arg("--debug-line").arg(exe).output().unwrap();
    assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stderr));
    let text = String::from_utf8_lossy(&out.stdout);
    let mut rows = BTreeSet::new();
    let mut files: Vec<(u64, String)> = Vec::new();
    let mut pending: Option<u64> = None;
    for line in text.lines() {
        let t = line.trim();
        if t.starts_with("include_directories[") || t.starts_with("debug_line[") {
            if t.starts_with("debug_line[") {
                files.clear();
            }
            pending = None;
        } else if let Some(rest) = t.strip_prefix("file_names[") {
            pending = rest.split(']').next().and_then(|n| n.trim().parse().ok());
        } else if let (Some(n), Some(rest)) = (pending, t.strip_prefix("name: ")) {
            files.push((n, rest.trim_matches('"').to_string()));
            pending = None;
        } else if t.starts_with("0x") {
            let cols: Vec<&str> = t.split_whitespace().collect();
            if cols.len() >= 4 && !t.contains("end_sequence") {
                let line: u64 = cols[1].parse().unwrap_or(0);
                let file: u64 = cols[3].parse().unwrap_or(0);
                if let Some((_, name)) = files.iter().find(|(n, _)| *n == file) {
                    rows.insert((name.clone(), line));
                }
            }
        }
    }
    rows
}

fn debug_info(exe: &Path) -> String {
    let out = Command::new("llvm-dwarfdump").arg("--debug-info").arg(exe).output().unwrap();
    assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stderr));
    String::from_utf8_lossy(&out.stdout).into_owned()
}

/// The `DW_AT_name`s of the entries with tag `tag`.
fn names_of(info: &str, tag: &str) -> BTreeSet<String> {
    let mut out = BTreeSet::new();
    let mut inside = false;
    for line in info.lines() {
        let t = line.trim();
        if t.contains("DW_TAG_") {
            inside = t.ends_with(tag);
        } else if inside {
            if let Some(rest) = t.strip_prefix("DW_AT_name") {
                out.insert(rest.trim().trim_start_matches('(').trim_end_matches(')').trim_matches('"').to_string());
                inside = false;
            }
        }
    }
    out
}

#[test]
fn trainself_g_emits_debug_information() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let ts = Trainself::new(clang, "main");
    let work = ts.home.join("prog");
    std::fs::create_dir_all(&work).unwrap();
    let entry = work.join("main.train");
    std::fs::write(&entry, MAIN).unwrap();
    std::fs::write(work.join("shapes.carriage"), SHAPES).unwrap();

    // The IR: no metadata without -g; with it a compile unit, the module
    // flags for the target's debug format, subprograms and declares.
    let plain = work.join("plain.ll");
    let out = ts.run(&[entry.as_os_str(), OsStr::new("--emit-ir"), OsStr::new("-o"), plain.as_os_str()], &work);
    assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stdout));
    let plain_ir = std::fs::read_to_string(&plain).unwrap();
    assert!(!plain_ir.contains("!dbg") && !plain_ir.contains("llvm.dbg"), "debug metadata without -g");
    let dbg = work.join("dbg.ll");
    let out = ts
        .run(&[entry.as_os_str(), OsStr::new("-g"), OsStr::new("--emit-ir"), OsStr::new("-o"), dbg.as_os_str()], &work);
    assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stdout));
    let ir = std::fs::read_to_string(&dbg).unwrap();
    for want in [
        "!llvm.dbg.cu = !{!0}",
        "!\"Debug Info Version\", i32 3",
        "distinct !DICompileUnit(",
        "!DIFile(filename: \"",
        "shapes.carriage\"",
        "distinct !DISubprogram(name: \"main.total\", linkageName: \"fn_total\"",
        "distinct !DISubprogram(name: \"shapes.area\"",
        "distinct !DISubprogram(name: \"main.worker\"",
        "distinct !DISubprogram(name: \"main.double<i64>\"",
        "distinct !DISubprogram(name: \"main.@closure",
        "distinct !DISubprogram(name: \"depart\", linkageName: \"main\"",
        "call void @llvm.dbg.declare(metadata ptr ",
        "!DILocalVariable(name: \"limit\", arg: 1",
    ] {
        assert!(ir.contains(want), "missing `{want}` in the -g IR");
    }
    if cfg!(windows) {
        assert!(ir.contains("!\"CodeView\", i32 1"));
    } else {
        assert!(ir.contains("!\"Dwarf Version\", i32 4"));
    }

    // Built with -g (the default -O1), and once more with clang at -O0 so
    // every statement keeps its own line.
    let exe = work.join(locomotive::exe_name("prog"));
    ts.build(&entry, &exe, &["-g"]);
    let out = run_in(&exe, &work);
    assert!(out.status.success());
    assert_eq!(String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"), EXPECTED);
    let exe0 = work.join(locomotive::exe_name("prog0"));
    ts.build(&entry, &exe0, &["-g", "--link", "-O0"]);
    let out = run_in(&exe0, &work);
    assert_eq!(String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"), EXPECTED);

    if !tool_works("llvm-dwarfdump", "--version") {
        println!("skipped the DWARF checks: llvm-dwarfdump not found");
        return;
    }
    if cfg!(windows) {
        println!("skipped the DWARF checks: Windows debug information is CodeView");
        return;
    }
    // Optimised: the calls in `depart` and the inlined module function keep their lines.
    let rows = line_rows(&exe);
    for (file, line) in [("main.train", 25), ("main.train", 27), ("main.train", 28), ("shapes.carriage", 4)] {
        assert!(rows.contains(&(file.to_string(), line)), "-O1: no row for {file}:{line} in {rows:?}");
    }
    // Unoptimised: every statement line of every function, in both files.
    let rows = line_rows(&exe0);
    let main_lines = [4, 5, 9, 10, 14, 15, 16, 17, 18, 19, 23, 24, 25, 26, 27, 28];
    for line in main_lines {
        assert!(rows.contains(&("main.train".to_string(), line)), "-O0: no row for main.train:{line} in {rows:?}");
    }
    for line in [4, 5] {
        assert!(rows.contains(&("shapes.carriage".to_string(), line)), "-O0: no row for shapes.carriage:{line}");
    }
    // No row points at a line the source does not have.
    for (file, line) in &rows {
        let limit = if file == "shapes.carriage" { 6 } else { 29 };
        assert!(*line <= limit, "row for {file}:{line} is past the end of the file");
    }
    let info = debug_info(&exe0);
    let subprograms = names_of(&info, "DW_TAG_subprogram");
    for name in ["depart", "main.total", "shapes.area", "main.worker", "main.double<i64>"] {
        assert!(subprograms.contains(name), "no subprogram `{name}` in {subprograms:?}");
    }
    assert!(subprograms.iter().any(|n| n.starts_with("main.@closure")), "no closure in {subprograms:?}");
    let variables = names_of(&info, "DW_TAG_variable");
    for name in ["acc", "ratio", "flag", "step", "squared", "once", "product"] {
        assert!(variables.contains(name), "no variable `{name}` in {variables:?}");
    }
    let parameters = names_of(&info, "DW_TAG_formal_parameter");
    for name in ["limit", "n", "w", "h", "v"] {
        assert!(parameters.contains(name), "no parameter `{name}` in {parameters:?}");
    }
    let types = names_of(&info, "DW_TAG_base_type");
    for name in ["i64", "f64", "bool"] {
        assert!(types.contains(name), "no base type `{name}` in {types:?}");
    }
    let dir = std::fs::canonicalize(&ts.home).unwrap();
    assert!(
        info.contains(&format!("DW_AT_comp_dir\t(\"{}\")", dir.display())),
        "the compilation directory is not the working directory {}",
        dir.display()
    );

    // A debugger session, when gdb is installed.
    if !tool_works("gdb", "--version") {
        println!("skipped the debugger session: gdb not found");
        return;
    }
    let session = Command::new("gdb")
        .args(["-batch", "-nx", "-ex", "set debuginfod enabled off"])
        .args([
            "-ex",
            "break main.train:19",
            "-ex",
            "run",
            "-ex",
            "print acc",
            "-ex",
            "print flag",
            "-ex",
            "print ratio",
        ])
        .args(["-ex", "break shapes.carriage:5", "-ex", "continue", "-ex", "print product", "-ex", "bt", "-ex", "kill"])
        .arg(&exe0)
        .current_dir(&work)
        .output()
        .unwrap();
    let text = String::from_utf8_lossy(&session.stdout);
    for want in ["main.train:19", "$1 = 110", "$2 = true", "$3 = 0.5", "shapes.carriage:5", "$4 = 6", "total ("] {
        assert!(
            text.contains(want),
            "gdb session lacks `{want}`:\n{text}\n{}",
            String::from_utf8_lossy(&session.stderr)
        );
    }
}

/// Every run-pass program builds with -g (LLVM verifies the metadata of each
/// emission path) and prints what it prints without.
#[test]
fn run_pass_corpus_builds_and_runs_with_g() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let ts = Trainself::new(clang, "corpus");
    let dir = repo().join("tests/run-pass");
    let mut cases: Vec<(PathBuf, PathBuf, PathBuf)> = Vec::new();
    for entry in std::fs::read_dir(&dir).unwrap() {
        let path = entry.unwrap().path();
        if path.is_dir() && path.join("main.train").is_file() {
            cases.push((path.join("main.train"), path.join("main.out"), path.clone()));
        } else if path.extension().is_some_and(|e| e == "train") {
            cases.push((path.clone(), path.with_extension("out"), dir.clone()));
        }
    }
    cases.sort();
    assert!(cases.len() > 40, "run-pass corpus not found");
    for (i, (entry, expected, cwd)) in cases.iter().enumerate() {
        let exe = ts.home.join(locomotive::exe_name(&format!("case{i}")));
        ts.build(entry, &exe, &["-g"]);
        if let Ok(want) = std::fs::read_to_string(expected) {
            let out = run_in(&exe, cwd);
            assert_eq!(
                String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"),
                want.replace("\r\n", "\n"),
                "{}: output differs with -g",
                entry.display()
            );
        }
    }
}

const NAMES_MAIN: &str = "board railway.math;
board shapes;

struct Point { x: i64, y: i64 }

impl Point {
    fn sum(&self) -> i64 {
        let s = self.x + self.y;
        s
    }
}

struct Pair<T> { a: T, b: T }

impl<T> Pair<T> {
    fn first(&self) -> T {
        self.a
    }
}

fn ident<T>(x: T) -> T {
    x
}

depart {
    let p = Point { x: 1, y: 2 };
    say(p.sum());
    say(ident(4));
    say(ident(true));
    let q = Pair { a: false, b: true };
    say(q.first());
    let r = Pair { a: 7, b: 8 };
    say(r.first());
    let b = shapes.Box.new(5);
    say(b.get());
    say(math.gcd(12, 18));
    let inc: fn(i64) -> i64 = |v| v + 1;
    say(inc(1));
}
";

const NAMES_SHAPES: &str = "carriage shapes;

pub struct Box { v: i64 }

impl Box {
    pub fn new(v: i64) -> Box {
        Box { v: v }
    }

    pub fn get(&self) -> i64 {
        let got = self.v;
        got
    }
}
";

const NAMES_EXPECTED: &str = "3\n4\ntrue\nfalse\n7\n5\n6\n2\n";

/// Qualified subprogram names (methods, generic instances, Railway) and the
/// source file of every function: line tables and breakpoints in the entry
/// file, a carriage and Railway.
#[test]
fn trainself_g_names_functions_like_trainc_and_maps_every_file() {
    let Some(clang) = clang() else {
        println!("skipped: clang not found (set TRAIN_CLANG)");
        return;
    };
    let ts = Trainself::new(clang, "names");
    let work = ts.home.join("prog");
    std::fs::create_dir_all(&work).unwrap();
    let entry = work.join("main.train");
    std::fs::write(&entry, NAMES_MAIN).unwrap();
    std::fs::write(work.join("shapes.carriage"), NAMES_SHAPES).unwrap();

    let dbg = work.join("dbg.ll");
    let out = ts
        .run(&[entry.as_os_str(), OsStr::new("-g"), OsStr::new("--emit-ir"), OsStr::new("-o"), dbg.as_os_str()], &work);
    assert!(out.status.success(), "{}", String::from_utf8_lossy(&out.stdout));
    let ir = std::fs::read_to_string(&dbg).unwrap();
    // One compile unit; the functions' own files are their scopes.
    assert_eq!(ir.matches("distinct !DICompileUnit(").count(), 1);
    for (name, linkage) in [
        ("main.Point.sum", "mt_"),
        ("main.ident<i64>", "fn_ident__g"),
        ("main.ident<bool>", "fn_ident__g"),
        ("main.Pair.first<bool>", "mt_g"),
        ("main.Pair.first<i64>", "mt_g"),
        ("shapes.Box.new", "mt_"),
        ("shapes.Box.get", "mt_"),
        ("railway.math.gcd", "fn_railway_math__gcd"),
        ("depart", "main"),
        ("main.@closure", "clo"),
    ] {
        let want = format!("distinct !DISubprogram(name: \"{name}");
        let line = ir.lines().find(|l| l.contains(&want)).unwrap_or_else(|| panic!("no subprogram `{name}`"));
        assert!(line.contains(&format!("linkageName: \"{linkage}")), "`{name}` has the wrong linkage name: {line}");
        // The linkage name is the IR symbol that carries this subprogram.
        let symbol = line.split("linkageName: \"").nth(1).unwrap().split('"').next().unwrap();
        let sp = line.split(" = ").next().unwrap();
        assert!(
            ir.lines().any(|l| l.starts_with("define ")
                && l.contains(&format!("@{symbol}("))
                && l.contains(&format!("!dbg {sp} "))),
            "`{name}`: no definition of @{symbol} attached to {sp}"
        );
    }
    // The subprogram's file is the file that declares it.
    let file_of = |name: &str| -> String {
        let want = format!("distinct !DISubprogram(name: \"{name}\"");
        let line = ir.lines().find(|l| l.contains(&want)).unwrap();
        let f = line.split("file: ").nth(1).unwrap().split(',').next().unwrap().to_string();
        let def = ir.lines().find(|l| l.starts_with(&format!("{f} = !DIFile("))).unwrap();
        def.split("filename: \"").nth(1).unwrap().split('"').next().unwrap().to_string()
    };
    assert!(file_of("main.Point.sum").ends_with("main.train"), "{}", file_of("main.Point.sum"));
    assert!(file_of("shapes.Box.get").ends_with("shapes.carriage"), "{}", file_of("shapes.Box.get"));
    assert!(file_of("railway.math.gcd").ends_with("railway/math.carriage"), "{}", file_of("railway.math.gcd"));

    let exe = work.join(locomotive::exe_name("names"));
    ts.build(&entry, &exe, &["-g", "--link", "-O0"]);
    let out = run_in(&exe, &work);
    assert_eq!(String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n"), NAMES_EXPECTED);

    if !tool_works("llvm-dwarfdump", "--version") {
        println!("skipped the DWARF checks: llvm-dwarfdump not found");
        return;
    }
    if cfg!(windows) {
        println!("skipped the DWARF checks: Windows debug information is CodeView");
        return;
    }
    let info = debug_info(&exe);
    let mine = names_of(&info, "DW_TAG_subprogram");
    for name in [
        "main.Point.sum",
        "main.ident<i64>",
        "main.ident<bool>",
        "main.Pair.first<bool>",
        "main.Pair.first<i64>",
        "shapes.Box.new",
        "shapes.Box.get",
        "railway.math.gcd",
        "depart",
    ] {
        assert!(mine.contains(name), "no subprogram `{name}` in {mine:?}");
    }
    let rows = line_rows(&exe);
    for (file, line) in [("main.train", 8), ("main.train", 27), ("shapes.carriage", 11)] {
        assert!(rows.contains(&(file.to_string(), line)), "no row for {file}:{line} in {rows:?}");
    }
    assert!(
        rows.iter().any(|(f, l)| f.ends_with("math.carriage") && *l == 31),
        "no row for math.carriage:31 in {rows:?}"
    );

    // trainc names the same functions the same way.
    let reference = work.join(locomotive::exe_name("reference"));
    let built = std::process::Command::new(env!("CARGO_BIN_EXE_trainc"))
        .arg(&entry)
        .arg("-g")
        .arg("-o")
        .arg(&reference)
        .arg("--railway")
        .arg(repo().join("railway"))
        .arg("--core")
        .arg(repo().join("core"))
        .current_dir(&work)
        .output()
        .unwrap();
    assert!(built.status.success(), "trainc: {}", String::from_utf8_lossy(&built.stderr));
    let theirs = names_of(&debug_info(&reference), "DW_TAG_subprogram");
    for name in theirs.iter().filter(|n| n.contains('.') || *n == "depart") {
        assert!(mine.contains(name), "trainc names `{name}`, trainself does not: {mine:?}");
    }

    if !tool_works("gdb", "--version") {
        println!("skipped the debugger session: gdb not found");
        return;
    }
    let session = Command::new("gdb")
        .args(["-batch", "-nx", "-ex", "set debuginfod enabled off"])
        .args(["-ex", "break shapes.carriage:12", "-ex", "break math.carriage:31", "-ex", "break main.train:17"])
        .args(["-ex", "run", "-ex", "bt 1", "-ex", "delete 3"])
        .args(["-ex", "continue", "-ex", "bt 1", "-ex", "print got"])
        .args(["-ex", "continue", "-ex", "bt 2", "-ex", "print a", "-ex", "kill"])
        .arg(&exe)
        .current_dir(&work)
        .output()
        .unwrap();
    let text = String::from_utf8_lossy(&session.stdout);
    let err = String::from_utf8_lossy(&session.stderr);
    // Breakpoints in all three files resolve, and the frames name the file.
    for want in [
        "shapes.carriage, line 12.",
        "math.carriage, line 31.",
        "main.train:17. (2 locations)",
        "main.train:17",
        "shapes.carriage:12",
        "$1 = 5",
        "math.carriage:31",
        "main.train:36",
        "$2 = 12",
    ] {
        assert!(text.contains(want), "gdb session lacks `{want}`:\n{text}\n{err}");
    }
}
