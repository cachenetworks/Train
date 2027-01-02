# regex

Regular expressions for Train: search, groups, replace and split. Pure Train,
so it works on every platform and with both back ends.

```
train add regex
```

```train
board regex;

depart {
    match regex.compile(String.from("(\\w+)@(\\w+\\.\\w+)")) {
        Result.Err(why) => say("bad pattern: {why}"),
        Result.Ok(mail) => {
            let text = String.from("write to ada@example.com or alan@example.org");
            for m in mail.find_all(text) {
                let name = m.group_or_empty(1);
                let host = m.group_or_empty(2);
                say("{name} at {host}");
            }
            say(mail.replace_all(text, String.from("<$1>")));
        }
    }
}
```

```text
ada at example.com
alan at example.org
write to <ada> or <alan>
```

## Safe with patterns and text from strangers

There is no backtracking. All possible matches are followed at the same time, so
one search takes time in proportion to the length of the text times the size of
the pattern. `(a+)+$b`, which hangs many engines on a short text, is just another
pattern here. `find_all`, `replace_all` and `split` start a new search after each
match, so a pattern whose every match looks ahead to the end of the text can
still take quadratic time: bound the length of text that strangers send.

## Use

| Call | Gives |
|---|---|
| `regex.compile(pattern)` | `Result<Regex, String>`; the error says what is wrong and where |
| `regex.escape(text)` | a pattern that matches `text` as written |
| `r.is_match(text)` | whether it matches anywhere |
| `r.find(text)` | the first match, as `Option<Match>` |
| `r.find_all(text)` | every match, left to right, without overlaps |
| `r.replace_all(text, with)` | `$0` to `$9` stand for groups, `$$` for a dollar sign |
| `r.split(text)` | the pieces between the matches |
| `m.start`, `m.end`, `m.text` | byte positions in the text, and the matched text |
| `m.group(n)`, `m.group_or_empty(n)` | group `n`, counted from 1; `None` or empty when it took no part |

Compile a pattern once and keep it.

## Patterns

| Pattern | Matches |
|---|---|
| `.` | any character but a line feed |
| `[abc]`, `[a-z]`, `[^0-9]` | one of a set, a range, anything else |
| `\d \w \s`, `\D \W \S` | ASCII digits, word characters, white space, and their opposites |
| `\n \t \r`, `\.` `\\` ... | line feed, tab, carriage return, a symbol as written |
| `a*`, `a+`, `a?`, `a{2}`, `a{2,}`, `a{2,5}` | repeats, as many as possible; add `?` for as few as possible |
| `ab|cd` | alternatives; the first that fits wins |
| `(...)`, `(?:...)` | a group that is remembered, and one that is not |
| `^`, `$`, `\b`, `\B` | start and end of the text, at a word boundary, not at one |
| `(?i)` at the start | ignore the case of ASCII letters |

In a Train string a backslash is written `\\` and a brace `\{` or `{{`.

## Limits

- No look-ahead, look-behind, back-references, named groups, `\p{...}` or
  multi-line mode. They are refused with an error, not ignored.
- `\d`, `\w`, `\b` and `(?i)` know ASCII only. Everything else works on whole
  characters, not bytes.
- At most 50 groups, repeat counts up to 1000, and 20,000 steps in a compiled
  pattern.

Checked against Python's `re` on tens of thousands of random patterns. The only
differences are loops around something that can match nothing, as `(a|b*)*`: which
text the group then holds differs, and rarely where the match ends. Engines do
not agree with each other there either.

The method is the one Ken Thompson and Rob Pike described, as used by RE2, Go and
Rust; see Russ Cox, [Regular Expression Matching: the Virtual Machine
Approach](https://swtch.com/~rsc/regexp/regexp2.html).
