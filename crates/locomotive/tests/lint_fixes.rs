//! Every Inspector fix applied to every run-pass program must still compile.
use std::path::Path;

#[test]
fn lint_fixes_preserve_run_pass_programs() {
    let dir = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/run-pass");
    let mut checked_files = 0;
    for entry in std::fs::read_dir(&dir).unwrap() {
        let path = entry.unwrap().path();
        if path.extension().is_none_or(|e| e != "train") {
            continue;
        }
        let checked = locomotive::check_file(&path).unwrap();
        assert_eq!(checked.error_count(), 0, "{}", path.display());
        let entry_file = checked.sources.get(train_diagnostics::FileId(0)).path.clone();
        let mut fixes: Vec<_> = checked
            .lints()
            .into_iter()
            .filter_map(|l| l.fix)
            .filter(|f| checked.sources.get(f.span.file).path == entry_file)
            .collect();
        if fixes.is_empty() {
            continue;
        }
        fixes.sort_by_key(|f| std::cmp::Reverse(f.span.start));
        let mut text = std::fs::read_to_string(&path).unwrap();
        let mut limit = usize::MAX;
        for f in &fixes {
            if (f.span.end as usize) <= limit {
                text.replace_range(f.span.start as usize..f.span.end as usize, &f.replacement);
                limit = f.span.start as usize;
            }
        }
        let again = locomotive::check_source(&path, text);
        let errors: Vec<_> = again.diagnostics.iter().map(|d| d.message.as_str()).collect();
        assert_eq!(again.error_count(), 0, "fixes broke {}: {errors:?}", path.display());
        checked_files += 1;
    }
    eprintln!("re-checked {checked_files} repaired program(s)");
}

/// The Railway standard library compiles and has no Inspector lints.
#[test]
fn railway_is_lint_clean() {
    let dir = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../railway");
    let names: Vec<String> = locomotive::list_modules(&dir).iter().map(|n| format!("board {n};\n")).collect();
    assert!(names.len() >= 3, "{names:?}");
    let src = format!("{}depart {{}}\n", names.concat());
    let checked = locomotive::check_source(Path::new("railway_probe.train"), src);
    assert_eq!(checked.error_count(), 0);
    let lints: Vec<_> = checked.lints().into_iter().map(|l| l.diagnostic.message).collect();
    assert!(lints.is_empty(), "{lints:?}");
}
