//! Reader for `manifest.freight` project manifests.
//!
//! Grammar (a restricted declarative format):
//!
//! ```text
//! manifest  := "freight" "{" entry* "}"
//! entry     := IDENT ":" STRING ","?  |  IDENT "{" entry* "}"
//! ```
//!
//! Dependencies are written `name: "version"` (registry; not available until
//! Depot exists) or `name { path: "dir", version: "req" }` (local package).

use std::collections::BTreeMap;

#[derive(Debug, Default, PartialEq)]
pub struct Manifest {
    pub name: String,
    pub version: String,
    pub edition: Option<String>,
    pub license: Option<String>,
    /// One line about the package, shown by the registry.
    pub description: Option<String>,
    /// Where the source lives (an http or https URL).
    pub repository: Option<String>,
    /// The project's website (an http or https URL).
    pub homepage: Option<String>,
    /// Search keywords, separated by commas.
    pub keywords: Option<String>,
    pub dependencies: BTreeMap<String, Dependency>,
    pub native: BTreeMap<String, String>,
}

/// One `dependencies` entry.
#[derive(Debug, Default, PartialEq, Clone)]
pub struct Dependency {
    /// Local package directory, relative to the declaring manifest.
    pub path: Option<String>,
    /// Version requirement: `1.2.3` (exact) or `^1.2` (compatible).
    pub version: Option<String>,
}

#[derive(Debug, PartialEq)]
enum Tok {
    Ident(String),
    Str(String),
    Punct(char),
}

fn tokenize(src: &str) -> Result<Vec<(Tok, usize)>, String> {
    let mut out = Vec::new();
    let mut chars = src.char_indices().peekable();
    let mut line = 1;
    while let Some((i, c)) = chars.next() {
        match c {
            '\n' => line += 1,
            c if c.is_whitespace() => {}
            '/' if src[i..].starts_with("//") => {
                while chars.peek().is_some_and(|&(_, c)| c != '\n') {
                    chars.next();
                }
            }
            '{' | '}' | ':' | ',' => out.push((Tok::Punct(c), line)),
            '"' => {
                let mut s = String::new();
                loop {
                    match chars.next() {
                        Some((_, '"')) => break,
                        Some((_, '\\')) => match chars.next() {
                            Some((_, '"')) => s.push('"'),
                            Some((_, '\\')) => s.push('\\'),
                            _ => return Err(format!("line {line}: unsupported escape in string")),
                        },
                        Some((_, '\n')) | None => return Err(format!("line {line}: unterminated string")),
                        Some((_, c)) => s.push(c),
                    }
                }
                out.push((Tok::Str(s), line));
            }
            c if c.is_ascii_alphanumeric() || c == '_' || c == '-' => {
                let mut s = String::from(c);
                while let Some(&(_, c)) = chars.peek() {
                    if c.is_ascii_alphanumeric() || c == '_' || c == '-' {
                        s.push(c);
                        chars.next();
                    } else {
                        break;
                    }
                }
                out.push((Tok::Ident(s), line));
            }
            other => return Err(format!("line {line}: unexpected character `{other}`")),
        }
    }
    Ok(out)
}

struct P {
    toks: Vec<(Tok, usize)>,
    pos: usize,
}

impl P {
    fn line(&self) -> usize {
        self.toks.get(self.pos).or(self.toks.last()).map_or(1, |t| t.1)
    }

    fn next(&mut self) -> Option<&Tok> {
        let t = self.toks.get(self.pos).map(|t| &t.0);
        self.pos += 1;
        t
    }

    fn expect(&mut self, c: char) -> Result<(), String> {
        let line = self.line();
        match self.next() {
            Some(Tok::Punct(p)) if *p == c => Ok(()),
            _ => Err(format!("line {line}: expected `{c}`")),
        }
    }

    /// Parse `{ entries }` into a flat map; nested tables become `table.key`.
    /// The registry allows the same depth, which also bounds the recursion.
    fn table(&mut self, prefix: &str, depth: usize, out: &mut BTreeMap<String, String>) -> Result<(), String> {
        if depth > 4 {
            return Err(format!("line {}: tables are nested too deeply", self.line()));
        }
        self.expect('{')?;
        loop {
            let line = self.line();
            let key = match self.next() {
                Some(Tok::Punct('}')) => return Ok(()),
                Some(Tok::Ident(k)) => k.clone(),
                _ => return Err(format!("line {line}: expected a key or `}}`")),
            };
            let full = if prefix.is_empty() { key } else { format!("{prefix}.{key}") };
            match self.toks.get(self.pos).map(|t| &t.0) {
                Some(Tok::Punct('{')) => self.table(&full, depth + 1, out)?,
                Some(Tok::Punct(':')) => {
                    self.pos += 1;
                    let line = self.line();
                    match self.next() {
                        Some(Tok::Str(v)) => {
                            let v = v.clone();
                            if out.insert(full.clone(), v).is_some() {
                                return Err(format!("line {line}: duplicate key `{full}`"));
                            }
                        }
                        _ => return Err(format!("line {line}: expected a string value for `{full}`")),
                    }
                }
                _ => return Err(format!("line {line}: expected `:` or `{{` after `{full}`")),
            }
            if let Some(Tok::Punct(',')) = self.toks.get(self.pos).map(|t| &t.0) {
                self.pos += 1;
            }
        }
    }
}

pub fn parse(src: &str) -> Result<Manifest, String> {
    let mut p = P { toks: tokenize(src)?, pos: 0 };
    match p.next() {
        Some(Tok::Ident(k)) if k == "freight" => {}
        _ => return Err("line 1: a manifest starts with `freight {`".into()),
    }
    let mut map = BTreeMap::new();
    p.table("", 0, &mut map)?;
    if p.pos < p.toks.len() {
        return Err(format!("line {}: unexpected content after the closing `}}`", p.line()));
    }
    let mut m = Manifest::default();
    for (k, v) in map {
        match k.as_str() {
            "name" => m.name = v,
            "version" => m.version = v,
            "edition" => m.edition = Some(v),
            "license" => m.license = Some(v),
            "description" => m.description = Some(v),
            "repository" => m.repository = Some(v),
            "homepage" => m.homepage = Some(v),
            "keywords" => m.keywords = Some(v),
            _ => match k.strip_prefix("dependencies.") {
                Some(dep) => {
                    let (name, field) = match dep.split_once('.') {
                        None => (dep, "version"),
                        Some((name, field @ ("path" | "version"))) => (name, field),
                        Some(_) => return Err(format!("unknown dependency key `{k}`: use `path` or `version`")),
                    };
                    if !valid_name(name) {
                        return Err(format!("invalid dependency name `{name}`"));
                    }
                    let d = m.dependencies.entry(name.to_string()).or_default();
                    if field == "path" {
                        d.path = Some(v);
                    } else {
                        d.version = Some(v);
                    }
                }
                None if k.starts_with("native.") => {
                    let alias = &k[7..];
                    if alias.contains('.') || v.is_empty() {
                        return Err(format!("invalid native input `{k}`: expected a nonempty file path"));
                    }
                    m.native.insert(alias.to_string(), v);
                }
                None => return Err(format!("unknown manifest key `{k}`")),
            },
        }
    }
    if m.name.is_empty() {
        return Err("the manifest is missing `name`".into());
    }
    if !valid_name(&m.name) {
        return Err(format!("invalid package name `{}`: use letters, digits, `-` and `_`", m.name));
    }
    if m.version.is_empty() {
        return Err("the manifest is missing `version`".into());
    }
    Ok(m)
}

fn valid_name(s: &str) -> bool {
    !s.is_empty() && s.chars().all(|c| c.is_ascii_alphanumeric() || c == '-' || c == '_')
}

pub fn template(name: &str) -> String {
    format!("freight {{\n    name: \"{name}\",\n    version: \"0.1.0\",\n    edition: \"2026\",\n\n    dependencies {{\n    }}\n}}\n")
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_example_manifest() {
        let m = parse(
            "freight {\n name: \"my-application\",\n version: \"0.1.0\",\n edition: \"2026\",\n license: \"MIT\",\n\n dependencies {\n  http: \"1.0\",\n  json: \"2.0\",\n }\n}\n",
        )
        .unwrap();
        assert_eq!(m.name, "my-application");
        assert_eq!(m.license.as_deref(), Some("MIT"));
        assert_eq!(m.dependencies.len(), 2);
    }

    #[test]
    fn deep_tables_are_rejected() {
        let err = parse(&format!("freight {{ {}", "a { ".repeat(100_000))).unwrap_err();
        assert!(err.contains("nested too deeply"), "{err}");
    }

    #[test]
    fn parses_path_dependencies() {
        let m = parse(
            "freight { name: \"a\", version: \"1\", dependencies { geo { path: \"../geo\", version: \"^1.2\" } } }",
        )
        .unwrap();
        let geo = &m.dependencies["geo"];
        assert_eq!((geo.path.as_deref(), geo.version.as_deref()), (Some("../geo"), Some("^1.2")));
        assert!(parse("freight { name: \"a\", version: \"1\", dependencies { geo { git: \"x\" } } }").is_err());
    }

    #[test]
    fn template_round_trips() {
        let m = parse(&template("hello-world")).unwrap();
        assert_eq!((m.name.as_str(), m.version.as_str()), ("hello-world", "0.1.0"));
        assert!(m.dependencies.is_empty());
    }

    #[test]
    fn rejects_bad_manifests() {
        assert!(parse("").is_err());
        assert!(parse("freight { version: \"1\" }").is_err());
        assert!(parse("freight { name: \"a b\", version: \"1\" }").is_err());
        assert!(parse("freight { name: \"a\", version: \"1\", bogus: \"x\" }").is_err());
        assert!(parse("freight { name: \"a\", name: \"b\", version: \"1\" }").is_err());
        assert!(parse("freight { name: \"a\" ").is_err());
        assert!(parse("freight { name: \"a\", version: \"1\", native { x: \"\" } }").is_err());
        assert!(parse("freight { name: \"a\", version: \"1\", native { x { y: \"a.lib\" } } }").is_err());
    }

    #[test]
    fn parses_native_inputs_in_alias_order() {
        let m =
            parse("freight { name: \"a\", version: \"1\", native { b: \"lib/b.lib\", a: \"lib/a.lib\" } }").unwrap();
        assert_eq!(m.native.values().map(String::as_str).collect::<Vec<_>>(), ["lib/a.lib", "lib/b.lib"]);
    }
}
