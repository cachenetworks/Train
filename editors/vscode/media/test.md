## Tests are called tickets

They are `.ticket` files in the project's `tests` folder.

```train
board fares;

fn test_base_price() {
    assert(fares.price(0) == 200);
}

depart {}
```

Type `ticket` in an empty `.ticket` file and press Tab to get this frame. Every ticket needs the `depart` block; it is not run next to `test_` functions.

Click ▷ beside a test to run it. A failed `assert` is shown at its line.
