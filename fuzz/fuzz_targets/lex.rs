#![no_main]

use libfuzzer_sys::fuzz_target;
use train_diagnostics::FileId;

fuzz_target!(|data: &[u8]| {
    let src = String::from_utf8_lossy(data);
    let _ = train_lexer::lex(FileId(0), &src);
});
