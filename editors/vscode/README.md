# Train for Visual Studio Code

Syntax highlighting for `.train`, `.carriage` and `.ticket` files, plus the
Signal language server:

- diagnostics as you type, including unsaved changes
- hover to see an expression's type
- go to definition for functions, methods and local variables
- document outline
- Format Document (Rail)

With `trainlsp`, the server written in Train, also:

- completion and signature help
- find references, highlights and rename
- go to definition for types, fields, variants, parameters and carriages
- semantic highlighting and workspace symbols

## Setup

1. Install the Train toolchain from the Train repository (Linux x86-64 and
   macOS; needs python3 and clang, no Rust; on Windows `scripts\install.ps1`):

   ```sh
   scripts/install.sh
   ```

   Its `signal` launcher in `~/.train/bin` starts `trainlsp`. The older Rust
   server is installed with `cargo install --path crates/train-lsp`. The
   extension looks for `signal` on `PATH` and then in `~/.train`. If it is
   elsewhere, set **Train › Signal: Path** (`train.signal.path`) to the full
   path of the `signal` executable.

2. Install the extension: run `npm install` and then `npx @vscode/vsce package`
   in this directory, and install the resulting `.vsix` with
   **Extensions: Install from VSIX…**.

Files inside a project (a folder with `manifest.freight`) are checked through
the project's `src/main.train`, so diagnostics in a `.carriage` file appear
when the entry file boards it.

## Development

`npm test` tokenizes sample lines with the same TextMate engine VS Code uses,
and checks that every keyword the Train lexer knows is highlighted.

Run **Train: Restart Signal Language Server** after rebuilding `signal`.

## Publishing

The extension is not on the Marketplace. `npx @vscode/vsce package` builds the
`.vsix`; `npx @vscode/vsce publish` needs an access token of the
`cachenetworks` publisher and is a step for its owner.
