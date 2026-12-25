//! Buffered standard output: nothing is lost on panics, order is kept around
//! C calls, and output larger than the buffer is complete.
use std::process::Command;

fn run(name: &str, src: &str) -> (Option<i32>, String, String) {
    let work = locomotive::private_temp_dir("train-output-test").unwrap();
    let path = work.join(format!("{name}.train"));
    let checked = locomotive::check_source(&path, src.to_string());
    assert_eq!(checked.error_count(), 0, "{:?}", checked.diagnostics.iter().map(|d| &d.message).collect::<Vec<_>>());
    let exe = work.join(locomotive::exe_name(name));
    locomotive::build_executable(&checked, locomotive::OptLevel::Release, &work.join("obj"), &exe).unwrap();
    // Piped stdout is not a terminal, so it is buffered.
    let out = Command::new(&exe).output().unwrap();
    let _ = std::fs::remove_dir_all(&work);
    let text = |b: &[u8]| String::from_utf8_lossy(b).replace("\r\n", "\n");
    (out.status.code(), text(&out.stdout), text(&out.stderr))
}

#[test]
fn output_survives_a_generated_panic() {
    let (code, out, err) =
        run("overflow", "depart { say(\"before\"); let x: u8 = 255; let one: u8 = 1; say(x + one); }");
    assert_eq!((code, out.as_str()), (Some(101), "before\n"));
    assert!(err.contains("attempt to add with overflow"), "{err}");
}

#[test]
fn output_survives_a_runtime_panic() {
    let (code, out, err) =
        run("bounds", "depart { say(\"before\"); let v = Vec.from([1, 2]); let i: u64 = 5; say(v[i]); }");
    assert_eq!((code, out.as_str()), (Some(101), "before\n"));
    assert!(err.contains("index out of bounds"), "{err}");
}

#[test]
fn c_output_keeps_its_place() {
    let src = "unsafe extern \"C\" fn puts(s: str) -> i32;\n\
               depart { say(\"one\"); unsafe(\"puts prints a literal\") { puts(\"two\"); }; say(\"three\"); }";
    let (code, out, _) = run("interleave", src);
    assert_eq!((code, out.as_str()), (Some(0), "one\ntwo\nthree\n"));
}

#[test]
fn output_larger_than_the_buffer_is_complete() {
    let (code, out, _) = run("large", "depart { for i in 0..50000 { say(\"line {i} of fifty thousand\"); } }");
    assert_eq!(code, Some(0));
    let lines: Vec<&str> = out.lines().collect();
    assert_eq!(lines.len(), 50000);
    assert_eq!(lines[0], "line 0 of fifty thousand");
    assert_eq!(lines[49999], "line 49999 of fifty thousand");
}

#[test]
fn programs_with_workers_still_print() {
    let src = "async fn sq(n: i64) -> i64 { say(\"worker\"); n * n }\ndepart { say(\"main\"); say(await sq(4)); }";
    let (code, out, _) = run("workers", src);
    assert_eq!((code, out.as_str()), (Some(0), "main\nworker\n16\n"));
}

/// A `write` may take only a part of what it is given.
#[test]
#[cfg(target_os = "linux")]
fn short_writes_lose_nothing() {
    let work = locomotive::private_temp_dir("train-short-write").unwrap();
    let source = work.join("short.c");
    std::fs::write(
        &source,
        "#include <unistd.h>\n#include <sys/syscall.h>\n\
         ssize_t write(int fd, const void *p, size_t n) { return syscall(SYS_write, fd, p, n > 7 ? 7 : n); }\n",
    )
    .unwrap();
    let library = work.join("short.so");
    let built = Command::new("cc").args(["-shared", "-fPIC", "-o"]).args([&library, &source]).status().unwrap();
    assert!(built.success());
    // With a worker the program writes unbuffered, without one through the buffer.
    for (name, extra) in [("buffered", ""), ("direct", "async fn one() -> i64 { 1 }\n")] {
        let path = work.join(format!("{name}.train"));
        let src = format!("{extra}depart {{ for i in 0..2000 {{ say(\"line {{i}} of two thousand\"); }} }}");
        let checked = locomotive::check_source(&path, src);
        assert_eq!(checked.error_count(), 0);
        let exe = work.join(name);
        locomotive::build_executable(&checked, locomotive::OptLevel::Release, &work.join("obj"), &exe).unwrap();
        let out = Command::new(&exe).env("LD_PRELOAD", &library).output().unwrap();
        let expected: String = (0..2000).map(|i| format!("line {i} of two thousand\n")).collect();
        assert_eq!(String::from_utf8_lossy(&out.stdout), expected, "{name}");
    }
    let _ = std::fs::remove_dir_all(&work);
}
