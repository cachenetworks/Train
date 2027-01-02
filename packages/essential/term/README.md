# term

Good-looking command-line output for Train: colours and styles, text width,
padding and wrapping, tables, boxes, progress bars, safe printing of untrusted
text, and simple questions. It does the everyday work of what people use
`chalk`, `rich`, `tabulate` and `tqdm` for.

```sh
train add term
```

```train
board term;

depart {
    let out = term.painter(true);
    let warn = term.style().bold().fg(term.rgb(255, 136, 0));
    say(out.paint(warn, String.from("low fuel")));

    let mut t = term.table();
    t.header(Vec.from([String.from("station"), String.from("platform"), String.from("due")]));
    t.row(Vec.from([String.from("York"), String.from("3"), String.from("4 min")]));
    t.row(Vec.from([String.from("東京"), String.from("14"), String.from("12 min")]));
    t.right(1);
    say(t.render());
}
```

```text
low fuel
┌─────────┬──────────┬────────┐
│ station │ platform │ due    │
├─────────┼──────────┼────────┤
│ York    │        3 │ 4 min  │
│ 東京    │       14 │ 12 min │
└─────────┴──────────┴────────┘
```

(In a terminal "low fuel" is bold orange.)

## Colours and styles

### When escape codes are written

`term.painter(is_terminal)` decides. **You say whether the output is a
terminal**: the published `libc`, `env` and `process` packages have no way to
ask. Pass `false` for a file or a pipe, for example from a `--plain` option.

The first rule that matches wins:

| Condition | Result |
|---|---|
| `FORCE_COLOR=0` or `false` | no escape codes |
| `FORCE_COLOR=2`, `3` | 256 colours, RGB |
| `FORCE_COLOR` set to anything else | at least 16 colours |
| not a terminal, or `TERM=dumb` | no escape codes |
| `NO_COLOR` not empty | no colours; bold, underline and so on stay |
| `COLORTERM=truecolor`/`24bit`, `TERM=*-direct`, Windows Terminal, iTerm, WezTerm, VS Code | RGB |
| `TERM=*256color*`, Apple Terminal | 256 colours |
| otherwise | 16 colours |

An empty `FORCE_COLOR` or `NO_COLOR` counts as unset. On Windows, when nothing
(`WT_SESSION`, `TERM`, `TERM_PROGRAM`, `ANSICON`, `ConEmuANSI=ON`) shows that
the console understands escape codes, none are written.

- `term.painter(is_terminal: bool) -> Painter`
- `term.painter_with(depth: u8) -> Painter`: your own choice, as for
  `--color=always`. 0 none, 1 16 colours, 2 256, 3 RGB.
- `painter.colors() -> u64`: 0, 16, 256 or 16777216.

### Colours

`term.black()`, `red()`, `green()`, `yellow()`, `blue()`, `magenta()`,
`cyan()`, `white()`, `gray()`, `term.bright(color)`, `term.ansi256(n)`,
`term.rgb(r, g, b)`. Each gives a `Color`. A colour the terminal cannot show
becomes the nearest one it can (RGB to 256 to 16).

### Painting

`term.style()` gives a plain `Style`. Add to it with `.fg(color)`,
`.bg(color)`, `.bold()`, `.dim()`, `.italic()`, `.underline()`, `.inverse()`,
`.strike()`.

- `painter.paint(style, text) -> String`
- Short forms: `painter.red`, `green`, `yellow`, `blue`, `magenta`, `cyan`,
  `gray`, `bold`, `dim`, `underline`, each taking a `String`.

Painted text can be put inside other painted text. Each line is closed on its
own, so a background does not bleed across lines.

```train
let ok = out.green(String.from("ok"));
say("{ok} all {out.colors()} colours");
```

A string literal cannot be written inside `{ }`, so name the painted part first.

## Width, padding and wrapping

- `term.width(s) -> u64`: terminal columns of the widest line. CJK and emoji
  take 2; combining marks, escape codes and control characters (a tab too) 0.
- `term.pad_right(s, columns)`, `pad_left(s, columns)`, `center(s, columns)`
- `term.truncate(s, columns, tail) -> String`: one line, cut with `tail`.
- `term.wrap(s, columns) -> Vec<String>`: breaks at spaces and cuts words that
  are too long. Runs of spaces become one. It removes escape codes, so wrap
  first and paint after.

```train
say(term.truncate(String.from("a rather long line"), 10, String.from("…")));
for line in term.wrap(String.from("Change at Crewe for all stations to Holyhead."), 16) {
    say("[{term.pad_right(line, 16)}]");
}
say(term.width(String.from("héllo 世界 🚂")));
```

```text
a rather …
[Change at Crewe ]
[for all stations]
[to Holyhead.    ]
13
```

## Untrusted text

A file name or a server's answer can hold escape codes that clear the screen,
change the window title or reorder what is shown.

- `term.clean(s)`: removes control characters (C0, DEL, C1), line separators
  and the bidirectional override characters. Newlines and tabs stay. What was
  inside an escape code stays visible as text, so nothing is hidden.
- `term.clean_line(s)`: the same on one line; newlines and tabs become spaces.
- `term.strip(s)`: removes whole escape sequences (ECMA-48: CSI, OSC and the
  rest), for measuring or logging text you painted. **It is not for safety**:
  other control characters stay.

```train
say(term.clean_line(String.from("a\r\nb")));   // a b
```

## Tables

`term.table()`, then:

- `header(Vec<String>)`, `row(Vec<String>)`: rows may differ in length.
- `right(column)`, `center(column)`: columns count from 0; left is the default.
- `ascii()`: `+ - |` borders. `plain()`: no borders.
- `max_width(columns)`: narrows the widest columns and wraps their cells. A
  cell that has to wrap loses its colour. With very many columns the table can
  stay wider.
- `render() -> String`

Cells may hold newlines and colour codes. Other escape codes and control
characters are made harmless, and a tab becomes four spaces. Still pass outside
text through `clean`, which removes colour codes too.

The table from the first program with `ascii()`, then `plain()`:

```text
+---------+----------+--------+
| station | platform | due    |
+---------+----------+--------+
| York    |        3 | 4 min  |
| 東京    |       14 | 12 min |
+---------+----------+--------+
station  platform  due
-------  --------  ------
York            3  4 min
東京           14  12 min
```

```train
let mut long = term.table();
long.row(Vec.from([String.from("note"), String.from("The 10:42 to Leeds is cancelled today.")]));
long.max_width(30);
say(long.render());
```

```text
┌──────┬─────────────────────┐
│ note │ The 10:42 to Leeds  │
│      │ is cancelled today. │
└──────┴─────────────────────┘
```

## Boxes, rules and progress

- `term.boxed(body, title, ascii) -> String` (an empty title for none)
- `term.rule(title, columns, ascii) -> String`
- `term.bar(done, total, columns, ascii) -> String`: at most 1000 columns; a
  `total` of 0 counts as finished.
- `term.percent(done, total) -> u64`: 100 only when finished.
- `term.spinner(tick, ascii) -> String`: the frame for a growing counter.
- `term.columns(fallback) -> u64`: the `COLUMNS` variable or `fallback`. Many
  shells do not export it.

```train
say(term.boxed(String.from("All services run.\nMind the gap."), String.from("news"), false));
say(term.rule(String.from("done"), 30, false));
for done in Vec.from([0, 37, 100]) {
    let n = done as u64;
    say("{term.percent(n, 100)}% |{term.bar(n, 100, 20, false)}| {term.bar(n, 100, 20, true)}");
}
say("{term.spinner(0, false)}{term.spinner(1, false)}{term.spinner(2, false)} {term.spinner(1, true)}");
```

```text
┌─ news ────────────┐
│ All services run. │
│ Mind the gap.     │
└───────────────────┘
── done ──────────────────────
0% |                    | --------------------
37% |███████▍            | #######-------------
100% |████████████████████| ####################
⠋⠙⠹ /
```

To redraw one line, write a carriage return and no newline:

```train
for i in 0..101 {
    let n = i as u64;
    term.write("\r{term.bar(n, 100, 30, false)} {term.percent(n, 100)}%");
}
say("");
```

## Input and output

- `term.write(s) -> bool`, `term.write_error(s) -> bool`: no newline added.
  Text already given to `say` is sent first.
- `term.read_line() -> Result<String, String>`: one line, without its newline,
  at most 65536 bytes. End of input is an error.
- `term.ask(question)`: shows it and reads a line.
- `term.confirm(question, fallback) -> Result<bool, String>`: y/yes, n/no, or
  nothing for `fallback`.
- `term.choose(question, options) -> Result<u64, String>`: a numbered list;
  gives the index from 0.

`confirm` and `choose` give up after 5 unusable answers. An answer may hold
escape codes: use `clean` before printing it.

```train
match term.choose(String.from("Where to?"), Vec.from([String.from("staging"), String.from("production")])) {
    Result.Ok(i) => say("picked {i}"),
    Result.Err(why) => say(why),
}
```

```text
Where to?
  1) staging
  2) production
Choice [1-2]: 2
picked 1
```

## Limits

- No terminal detection and no terminal size: both need a function that the
  `libc` package does not have yet.
- No hidden password input: that needs the terminal's echo switched off.
- Width follows Unicode 16.0. Terminals disagree about some emoji sequences.
- A tab has width 0, except in tables and boxes, where it is four spaces.
- On Windows, non-ASCII output and input depend on the console's code page
  (use UTF-8, `chcp 65001`), and the `ascii` forms are the safe choice.
  **Windows and macOS have not been tested.**

## Tests

```sh
train test
cd ../examples/term && train assemble && python3 ../../term/tests/term_loopback.py build/debug/term-example
```

## References

Behaviour and test cases were informed by [chalk](https://github.com/chalk/chalk),
[rich](https://github.com/Textualize/rich),
[tabulate](https://github.com/astanin/python-tabulate),
[tqdm](https://github.com/tqdm/tqdm),
[wcwidth](https://github.com/jquast/wcwidth), [no-color.org](https://no-color.org),
[force-color.org](https://force-color.org),
[ECMA-48](https://ecma-international.org/publications-and-standards/standards/ecma-48/)
and [UAX #11](https://www.unicode.org/reports/tr11/). No code was copied.
`src/tables.carriage` is made from the Unicode Character Database.
