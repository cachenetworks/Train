# Packages

Packages are shared through the [Depot](https://trainlang.xyz/depot/), Train's
registry. Freight, the package manager, is part of the `train` command.

## Use a package

In your project's folder:

```sh
train search json          # look for one
train add json             # the newest version
train add json@0.1.1       # exactly this version
```

`train add` writes the package into `manifest.freight`:

```text
dependencies {
    json: "^0.1.1",
}
```

Then board it like any other module. The next build downloads it.

```train
board json;

depart {
    let d = json.parse(String.from("{{\"stops\": [\"York\", \"Leeds\"]}}"));
    say(d.text(String.from("stops.1")));
}
```

```text
Leeds
```

A `-` in a package name becomes `_` in the code: `train add toml-config`, then
`board toml_config;`.

There are ready-made examples for files, JSON, HTTP, SQLite and more in the
[Cookbook](cookbook.md).

### Versions

| Written | Accepts |
|---|---|
| `"^1.2.0"` | 1.2.0 and anything newer before 2.0.0 |
| `"^0.2.1"` | 0.2.1 and anything newer before 0.3.0 |
| `"1.2.3"` | Only 1.2.3 |

`freight.lock` records the exact version and checksum of each package. Commit it
so that everyone builds the same thing. In CI, pass `--locked` to fail if it is
out of date.

To update a package, raise its version in `manifest.freight` and build again.
`train search NAME` shows the newest one.

### A package on your own disk

```text
dependencies {
    geo { path: "../geo" }
}
```

## Write a package

A package is a project with a `src/lib.carriage` that is named after it:

```train
// src/lib.carriage
carriage geo;

pub fn area(width: i64, height: i64) -> i64 { width * height }
```

```train
// tests/area.ticket
board geo;

fn test_area() { assert(geo.area(3, 4) == 12); }

depart {}
```

Describe it in `manifest.freight`:

```text
freight {
    name: "geo",
    version: "0.1.0",
    description: "Areas and distances for simple shapes",
    license: "MIT",
    repository: "https://github.com/you/geo",
    keywords: "geometry, math",

    dependencies {
    }
}
```

More files become more modules: `src/shapes.carriage` starts with
`carriage geo.shapes;` and is boarded as `board geo.shapes;`.

## Publish

1. Make an account at [trainlang.xyz/depot/account](https://trainlang.xyz/depot/account)
   and create a token there.
2. Save it with `train login <token>`.
3. Write a `README.md` beside the manifest. It becomes the package's page.
4. Run `train test`, then `train publish`.

> [!IMPORTANT]
> A published version can never be changed or deleted, and everyone can read its
> source. Keep passwords and tokens out of it. To fix something, publish a
> higher version.

To try a package from another project first, run `train publish --local`, which
puts it in the Depot on your own computer only.

| Command | |
|---|---|
| `train yank 0.1.0` | Stop new projects from choosing a broken version. Projects locked to it keep working |
| `train yank 0.1.0 --undo` | Bring it back |
| `train owner add <account>` | Let someone else publish it too |
| `train logout` | Forget your token on this computer |

## Is a package safe?

Nothing in a package runs when you install it. Its code runs when your program
calls it, with everything your program is allowed to do.

The registry reads the source of every new version before accepting it. It
refuses code that looks for browser logins, Discord tokens, SSH keys or wallets,
that downloads and runs scripts, that contains someone's webhook, and similar.
The **Security** tab of each package shows what the scan found and what the
package can do: use the network, read files, run programs or call C.

> [!WARNING]
> The scan compares the source with known patterns. It can miss harmful code, so
> a clean result is not a guarantee. Look at the owner and the source before you
> give a package access to anything important.

If your own package is refused by mistake, the message names the file and line.
[Freight](../FREIGHT.md#security-scan) has the rules.

Next: [Testing](testing.md)
