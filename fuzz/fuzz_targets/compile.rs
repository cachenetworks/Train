#![no_main]

use libfuzzer_sys::fuzz_target;
use std::path::Path;

const STACK: usize = 64 * 1024 * 1024;

// Whole frontend (types, ownership, task handles, closures), TIR validation
// and code generation. A program the checker accepts must lower and compile.
fuzz_target!(|data: &[u8]| {
    let src = String::from_utf8_lossy(data).into_owned();
    std::thread::Builder::new()
        .stack_size(STACK)
        .spawn(move || {
            let checked = locomotive::check_source(Path::new("fuzz.train"), src);
            if checked.error_count() > 0 {
                return;
            }
            if let Err(e) = locomotive::emit_object(&checked, locomotive::OptLevel::Debug) {
                panic!("accepted program failed to compile: {e}");
            }
        })
        .expect("failed to spawn compiler thread")
        .join()
        .unwrap_or_else(|e| std::panic::resume_unwind(e));
});
