#![no_main]

use libfuzzer_sys::fuzz_target;
use train_diagnostics::FileId;

const STACK: usize = 64 * 1024 * 1024;

fuzz_target!(|data: &[u8]| {
    let src = String::from_utf8_lossy(data).into_owned();
    std::thread::Builder::new()
        .stack_size(STACK)
        .spawn(move || {
            let parsed = train_parser::parse_source(FileId(0), &src);
            let _ = train_lint::lint(&parsed.program.items, &src);
        })
        .expect("failed to spawn lint thread")
        .join()
        .unwrap_or_else(|e| std::panic::resume_unwind(e));
});
