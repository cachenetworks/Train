#![no_main]

use libfuzzer_sys::fuzz_target;
use train_diagnostics::FileId;

/// Same stack size the compiler driver uses (`locomotive::with_compiler_stack`).
const STACK: usize = 64 * 1024 * 1024;

fuzz_target!(|data: &[u8]| {
    let src = String::from_utf8_lossy(data).into_owned();
    std::thread::Builder::new()
        .stack_size(STACK)
        .spawn(move || {
            let parsed = train_parser::parse_source(FileId(0), &src);
            if parsed.diagnostics.is_empty() {
                let path = concat!(env!("CARGO_MANIFEST_DIR"), "/../core/prelude.carriage");
                let text = std::fs::read_to_string(path).expect("core/prelude.carriage");
                let core = train_parser::parse_source(FileId(0), &text);
                let prelude =
                    train_ast::Module { name: "core.prelude".into(), file: FileId(0), items: core.program.items };
                let _ = train_types::check(&parsed.program, parsed.expr_count, &prelude);
            }
        })
        .expect("failed to spawn checker thread")
        .join()
        .unwrap_or_else(|e| std::panic::resume_unwind(e));
});
