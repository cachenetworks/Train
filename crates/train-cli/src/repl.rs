//! Platform: an interactive Train session.
//!
//! Train is compiled, so each input is checked and run as a whole program:
//! the accepted items, then every accepted statement, then the new input.
//! Earlier statements run again each time; only output printed after a marker
//! line is shown, so each input shows just its own output.
use std::io::{BufRead, IsTerminal, Write};
use std::path::Path;
use std::process::Command;
use train_lexer::TokenKind as T;

const MARKER: &str = "\u{1}platform-output\u{1}";

#[derive(Default)]
pub struct Session {
    items: Vec<String>,
    stmts: Vec<String>,
}

pub enum Outcome {
    /// Accepted; the program's new output.
    Ran(String),
    /// Rejected; rendered diagnostics or a run failure.
    Failed(String),
}

fn is_item(src: &str) -> bool {
    let first = src.split_whitespace().next().unwrap_or("");
    if matches!(first, "fn" | "struct" | "enum" | "impl" | "trait" | "board" | "pub" | "async" | "signal")
        || src.starts_with("unsafe extern")
    {
        return true;
    }
    // The new introductions are contextual, including when a user's
    // expression begins with a local named `function` or `i64`.
    let (tokens, _) = train_lexer::lex(train_diagnostics::FileId(0), src);
    let token = |i: usize| tokens.get(i).map(|t| &t.kind);
    matches!((token(0), token(1), token(2), token(3)),
        (Some(T::Ident(_)), Some(T::ColonColon), Some(T::Ident(n)), Some(T::LParen | T::Lt)) if n == "proc")
        || matches!((token(0), token(1), token(2)),
        (Some(T::Ident(n)), Some(T::Ident(_)), Some(T::LParen | T::Lt))
            if matches!(n.as_str(), "function" | "func" | "def"))
        || matches!((token(0), token(1), token(2)),
            (Some(T::Ident(n)), Some(T::Ident(_)), Some(T::LParen))
                if matches!(n.as_str(), "i8" | "i16" | "i32" | "i64" | "u8" | "u16" | "u32" | "u64" | "f32" | "f64" | "bool" | "char" | "str"))
}

impl Session {
    fn program(&self, items: &[String], stmts: &[String], current: &str) -> String {
        let mut s = items.join("\n");
        s.push_str("\ndepart {\n");
        for st in stmts {
            s.push_str(st);
            s.push('\n');
        }
        s.push_str(&format!("say(\"{MARKER}\");\n{current}\n}}\n"));
        s
    }

    /// Evaluate one complete input.
    pub fn eval(&mut self, input: &str, work: &Path) -> Outcome {
        let input = input.trim();
        if is_item(input) {
            let mut items = self.items.clone();
            items.push(input.to_string());
            let out = run(&self.program(&items, &self.stmts, ""), work);
            if let Outcome::Ran(_) = out {
                self.items = items;
                return Outcome::Ran(String::new());
            }
            return out;
        }
        let stmt = if input.ends_with(';') || input.ends_with('}') { input.to_string() } else { format!("{input};") };
        // A bare expression is printed; if that does not type-check, run it
        // as a statement instead.
        if !input.ends_with(';') && !input.starts_with("let ") {
            let shown = format!("say({input});");
            if let Outcome::Ran(out) = run(&self.program(&self.items, &self.stmts, &shown), work) {
                self.stmts.push(stmt);
                return Outcome::Ran(out);
            }
        }
        let out = run(&self.program(&self.items, &self.stmts, &stmt), work);
        if let Outcome::Ran(_) = out {
            self.stmts.push(stmt);
        }
        out
    }
}

fn run(src: &str, work: &Path) -> Outcome {
    let path = work.join("platform.train");
    let checked = locomotive::check_source(&path, src.to_string());
    if checked.error_count() > 0 {
        let opts = locomotive::ReportOptions {
            format: locomotive::MessageFormat::Human,
            style: train_diagnostics::Style::Professional,
            color: false,
        };
        return Outcome::Failed(checked.render(opts));
    }
    let exe = work.join(locomotive::exe_name("platform"));
    if let Err(e) = locomotive::build_executable(&checked, locomotive::OptLevel::Debug, &work.join("obj"), &exe) {
        return Outcome::Failed(e.to_string());
    }
    let out = match Command::new(&exe).output() {
        Ok(o) => o,
        Err(e) => return Outcome::Failed(format!("could not run: {e}")),
    };
    let stdout = String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n");
    let shown = stdout.split_once(&format!("{MARKER}\n")).map_or("", |(_, after)| after).to_string();
    if out.status.success() {
        Outcome::Ran(shown)
    } else {
        let stderr = String::from_utf8_lossy(&out.stderr);
        Outcome::Failed(format!("{shown}{}", stderr.trim_end()))
    }
}

/// Brace depth of `s`, ignoring braces inside string and char literals.
fn depth(s: &str) -> i64 {
    let mut d = 0;
    let mut in_str = false;
    let mut chars = s.chars();
    while let Some(c) = chars.next() {
        match c {
            '\\' if in_str => {
                chars.next();
            }
            '"' => in_str = !in_str,
            '{' if !in_str => d += 1,
            '}' if !in_str => d -= 1,
            _ => {}
        }
    }
    d
}

pub fn main_loop(work: &Path) -> std::io::Result<()> {
    let interactive = std::io::stdin().is_terminal();
    let mut out = std::io::stdout();
    if interactive {
        writeln!(out, "Platform {} — Train REPL. :help for commands, :quit to leave.", locomotive::VERSION)?;
    }
    let mut session = Session::default();
    let mut buf = String::new();
    let stdin = std::io::stdin();
    let mut lines = stdin.lock().lines();
    loop {
        if interactive {
            write!(out, "{}", if buf.is_empty() { "train> " } else { "  ...> " })?;
            out.flush()?;
        }
        let Some(line) = lines.next().transpose()? else { break };
        if buf.is_empty() {
            match line.trim() {
                "" => continue,
                ":quit" | ":q" => break,
                ":reset" => {
                    session = Session::default();
                    continue;
                }
                ":show" => {
                    for l in session.items.iter().chain(&session.stmts) {
                        writeln!(out, "{l}")?;
                    }
                    continue;
                }
                ":help" => {
                    writeln!(
                        out,
                        ":show   print accepted items and statements\n:reset  forget everything\n:quit   leave"
                    )?;
                    continue;
                }
                _ => {}
            }
        }
        buf.push_str(&line);
        buf.push('\n');
        if depth(&buf) > 0 {
            continue;
        }
        match session.eval(&buf, work) {
            Outcome::Ran(text) => write!(out, "{text}")?,
            Outcome::Failed(text) => {
                let mut err = std::io::stderr();
                writeln!(err, "{}", text.trim_end())?;
            }
        }
        out.flush()?;
        buf.clear();
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn brace_depth_ignores_strings() {
        assert_eq!(depth("fn f() {"), 1);
        assert_eq!(depth("say(\"{x}\")"), 0);
        assert_eq!(depth("say(\"\\\"{\")"), 0);
    }

    #[test]
    fn classifies_items() {
        assert!(is_item("fn f() {}"));
        assert!(is_item("unsafe extern \"C\" fn abs(x: i32) -> i32;"));
        assert!(!is_item("let x = 1"));
        assert!(!is_item("fnord(1)"));
    }
}
