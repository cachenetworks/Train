//! `private_temp_dir` gives unique, fresh, owner-only directories.

#[test]
fn private_temp_dirs_are_unique_and_new() {
    let a = locomotive::private_temp_dir("train-test").unwrap();
    let b = locomotive::private_temp_dir("train-test").unwrap();
    assert_ne!(a, b);
    assert!(a.is_dir() && std::fs::read_dir(&a).unwrap().next().is_none());
    #[cfg(unix)]
    {
        use std::os::unix::fs::PermissionsExt;
        assert_eq!(std::fs::metadata(&a).unwrap().permissions().mode() & 0o777, 0o700);
    }
    std::fs::remove_dir(a).unwrap();
    std::fs::remove_dir(b).unwrap();
}
