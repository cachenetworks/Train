## Packages come from the Depot

**Train: Add Package…** searches the Depot and writes the one you choose into `manifest.freight`:

```text
dependencies {
    json: "^0.1.1",
}
```

Then use it with `board json;`. The next build downloads it.

Point at a package in `manifest.freight` to see what it is and its newest version. **Train: Update Packages…** raises the versions.

A package can do everything your program may do. Look at its page in the Depot before you use it for something important.
