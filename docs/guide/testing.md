# Testing

Tests are called *tickets*. They are `.ticket` files in the `tests/` folder of a
project, and `train test` runs them.

## Write a test

Every function whose name starts with `test_` is one test. It passes when it
ends without stopping the program.

```train
// src/fares.carriage
carriage fares;

pub fn price(km: i64) -> Result<i64, String> {
    if km < 0 { return Result.Err(String.from("negative distance")); }
    Result.Ok(200 + km * 15)
}
```

```train
// tests/fares.ticket
board fares;

fn test_base_price() {
    match fares.price(0) {
        Result.Ok(p) => assert(p == 200),
        Result.Err(_) => assert(false),
    }
}

fn test_negative_distance_is_refused() {
    match fares.price(-1) {
        Result.Ok(_) => assert(false),
        Result.Err(why) => assert(why == String.from("negative distance")),
    }
}

depart {}
```

```sh
train test
```

Tests can board the modules in `src/`, and the public functions are what they
can reach. Each test runs as its own program, so one that fails or hangs does
not affect the others.

Every ticket needs a `depart` block. Next to `test_` functions it is not run, so
leave it empty. Without any `test_` function the `depart` block itself is the
test, which is what `train new` creates.

## When a test fails

`assert` prints the file, line and column. Anything the test wrote with `say` is
shown too, so print the values before the `assert` when you need to see them.

## Choose what runs

| Command | |
|---|---|
| `train test fares` | Only tests whose name contains `fares` |
| `train test --release` | With optimisations |
| `train test --timeout 5` | Stop a test after 5 seconds instead of 60 |
| `train test --backend native` | Without clang, on Linux x86-64 |

The exit status is 0 only if every test passed, so the command works in CI as it
is.

## On GitHub

This workflow installs Train and runs the checks on every push:

```yaml
name: test
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Install Train
        run: |
          base=https://github.com/cachenetworks/Train/releases/download/v2.5.13
          file=train-2.5.13-linux-x86_64.tar.gz
          curl -fsSLO $base/$file
          curl -fsSLO $base/$file.sha256
          sha256sum -c $file.sha256
          tar xf $file
          ./train-2.5.13-linux-x86_64/install.sh
          echo "$HOME/.train/bin" >> "$GITHUB_PATH"
      - run: train fmt --check
      - run: train lint --strict
      - run: train test --locked
```

`--locked` needs `freight.lock` to be committed.

## Many cases at once

The package `testing` tries a rule on many numbers and reports one that breaks
it:

```train
board testing;

depart {
    match testing.check_range(String.from("squares"), 7, -1000, 1000, 200, |n| n * n >= 0) {
        Result.Ok(report) => assert(report.passed()),
        Result.Err(why) => { say(why); assert(false); }
    }
    say("holds");
}
```

```text
holds
```

The numbers come from a seed (`7` here), so a failure can be repeated.

Next: [Calling C](c-interop.md)
