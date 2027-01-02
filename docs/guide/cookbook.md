# Cookbook

Short answers to common tasks. Most use a package, so run the `train add` line
in your project first.

- [Files](#read-and-write-files)
- [Arguments and environment](#arguments-and-environment-variables)
- [JSON](#json) · [CSV](#csv) · [Settings](#a-settings-file)
- [HTTP requests](#http-requests) · [Web server](#a-small-web-server)
- [SQLite](#sqlite)
- [Time](#dates-and-timing) · [Random](#random-numbers-and-tokens)
- [Run a program](#run-another-program) · [Log lines](#log-lines)

Functions in packages take a `String`. A `str` in quotes becomes one with
`String.from("...")`.

## Read and write files

`train add fs`

```train
board fs;

depart {
    let path = String.from("notes.txt");
    if !fs.write_text(path, String.from("first\nsecond\n")) {
        say("cannot write");
        return;
    }
    fs.append_text(path, String.from("third\n"));

    let file = fs.read_lines(path);
    if !file.ok { say("cannot read"); return; }
    for line in file.lines { say(line); }

    fs.remove(path);
}
```

```text
first
second
third
```

Whole files are read into memory. Use the package `path` to join and split
paths.

## Arguments and environment variables

`train add env` and `train add cli`

```train
board cli;
board env;

depart {
    let specs = Vec.from([
        cli.flag(String.from("--verbose"), String.from("-v")),
        cli.option(String.from("--output"), String.from("-o"), false),
    ]);

    let raw = env.args();
    let mut args: Vec<String> = Vec.new();
    for i in 1..raw.list.len() { args.push(raw.list[i]); }    // without the program's name

    match cli.parse(args, specs) {
        Result.Ok(p) => {
            if p.has(String.from("--verbose")) { say("verbose"); }
            match p.get(String.from("--output")) {
                Option.Some(file) => say("writing {file}"),
                Option.None => say("writing to the screen"),
            }
            for input in p.positionals() { say("reading {input}"); }
        },
        Result.Err(e) => say("wrong arguments: {e.code}"),
    }

    say(env.get_or(String.from("TRAIN_COOKBOOK_PORT"), String.from("8080")));
}
```

```text
writing to the screen
8080
```

Try it with `train depart -- -v -o report.csv input.csv`. Without the `--`, `train`
would read the options itself. `env.args()` works on
Linux and Windows. On macOS its `ok` is false and the list is empty.

## JSON

`train add json`

```train
board json;

depart {
    let d = json.parse(String.from("{{\"user\": {{\"name\": \"Ada\", \"age\": 36}}}}"));
    if !d.ok {
        say("bad JSON at byte {d.error_at}: {d.error}");
        return;
    }
    say(d.text(String.from("user.name")));
    say(d.int(String.from("user.age")) + 1);

    let reply = json.object()
        .set_string(String.from("status"), String.from("ok"))
        .set_int(String.from("count"), 3);
    say(reply.end());
}
```

```text
Ada
37
{"status":"ok","count":3}
```

## CSV

`train add csv`

```train
board csv;

depart {
    match csv.parse(String.from("name,town\nAda,\"London, UK\"\n")) {
        Result.Ok(rows) => say(rows[1][1]),
        Result.Err(why) => say(why),
    }
}
```

```text
London, UK
```

`csv.serialize(rows)` goes the other way.

## A settings file

`train add toml-config`

```train
board toml_config;

depart {
    let source = String.from("[server]\nport = 8080\n");    // or fs.read_text(...)
    match toml_config.parse(source) {
        Result.Ok(settings) => match settings.get(String.from("server.port")) {
            Option.Some(v) => say(v.scalar.integer),
            Option.None => say("no port set"),
        },
        Result.Err(why) => say(why),
    }
}
```

```text
8080
```

It reads a subset of TOML. The package `config` reads INI files.

## HTTP requests

`train add http`

```train
board http;

depart {
    let r = http.get(String.from("https://trainlang.xyz/depot/api/v1/stats"))
        .timeout(10)
        .send();
    if !r.ok { say("no answer: {r.error}"); return; }
    if !r.success() { say("status {r.status}"); return; }
    say(r.header(String.from("Content-Type")));
}
```

```text
application/json; charset=utf-8
```

`http.post(url).json(body).bearer(token).send()` sends JSON with a token. The
package runs the system's `curl`, which must be installed.

## A small web server

`train add http-server` and `train add net`

```text
board http_server;
board net;

depart {
    let listener = net.listen(String.from("127.0.0.1"), 8080);
    if !listener.ok { say("cannot listen on port 8080"); return; }
    say("http://127.0.0.1:8080/");
    loop {
        let mut conn = listener.accept(60000);      // wait up to a minute
        if !conn.ok { continue; }
        match http_server.read_request(conn) {
            Result.Ok(req) => {
                let reply: String = "You asked for {req.path}\n";
                http_server.send_response(conn, 200, reply, false);
            },
            Result.Err(_) => {
                http_server.send_response(conn, 400, String.from("bad request\n"), false);
            },
        }
        conn.close();
    }
}
```

It answers one request at a time and has no TLS. It is fine for local tools and
tests; do not put it on the public internet.

## SQLite

`train add sqlite`. This needs clang and SQLite's development files
(`sudo apt install libsqlite3-dev`), and has been tested on Linux only.

```train
board sqlite;

fn run(sql: str, values: Vec<sqlite.Value>) {
    match sqlite.execute(String.from("trips.db"), String.from(sql), values, 100) {
        Result.Ok(out) => for row in out.rows {
            match row.values[0] {
                sqlite.Value.TextBytes(bytes) => match sqlite.decode_text(bytes) {
                    Option.Some(town) => say(town),
                    Option.None => say("not UTF-8"),
                },
                _ => say("not text"),
            }
        },
        Result.Err(e) => say(e.message),
    }
}

depart {
    run("create table if not exists trips (town text)", Vec.new());
    run("delete from trips", Vec.new());
    run("insert into trips values (?)", Vec.from([sqlite.Value.Text(String.from("York"))]));
    run("select town from trips", Vec.new());
}
```

```text
York
```

Always pass values through `?`. Never build SQL out of user input. Text from the
database arrives as bytes, because SQLite does not promise that it is UTF-8.

## Dates and timing

`train add time`

```train
board time;

depart {
    say(time.date(0).iso());
    let t = time.timer();
    time.sleep_ms(20);
    say(t.elapsed_ms() >= 20);
}
```

```text
1970-01-01T00:00:00Z
true
```

`time.now()` is the number of seconds since 1970, and `time.now_iso()` is the
current date and time. All dates are in UTC.

## Random numbers and tokens

`train add random`

```train
board random;

depart {
    let die = random.between(1, 6);
    say(die >= 1 && die <= 6);
    say(random.hex(16).len());      // a token that is safe for secrets
}
```

```text
true
32
```

For numbers that are the same on every run, such as a game level from a seed,
use the built-in `railway.random`. Never use that one for secrets.

## Run another program

`train add process`

```train
board process;

depart {
    let r = process.command(String.from("git"))
        .arg(String.from("--version"))
        .output();
    if r.success() { say(r.ok); } else { say("failed: {r.error_text()}"); }
}
```

```text
true
```

`r.text()` is what the program printed. Arguments go to it exactly as written
and no shell sees them, so user input is safe in `arg`, but not in
`process.shell`.

## Log lines

`train add logging`

```train
board logging;

depart {
    let fields = Vec.from([logging.field(String.from("train"), String.from("IC 42"))]);
    match logging.render(logging.warn(), String.from("late"), fields) {
        Result.Ok(line) => say(line),
        Result.Err(why) => say(why),
    }
}
```

```text
level=WARN message="late" train="IC 42"
```

Next: [Making games](gamekit.md)
