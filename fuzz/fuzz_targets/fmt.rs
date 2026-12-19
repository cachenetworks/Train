#![no_main]

use libfuzzer_sys::fuzz_target;

// Rail either refuses input or returns a fixed point with the same tokens.
fuzz_target!(|data: &[u8]| {
    let src = String::from_utf8_lossy(data);
    if let Ok(once) = train_fmt::format(&src) {
        let twice = train_fmt::format(&once).expect("formatted output must format");
        assert_eq!(once, twice, "formatting is not idempotent");
    }
});
