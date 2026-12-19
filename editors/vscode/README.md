# Train for Visual Studio Code

Syntax highlighting for `.train`, `.carriage` and `.ticket` files, plus the
Signal language server:

- diagnostics as you type, including unsaved changes
- hover to see an expression's type
- go to definition for functions, methods and local variables
- document outline
- Format Document (Rail)

## Setup

1. Build and install the language server from the Train repository:

   ```sh
   cargo install --path crates/train-lsp
   ```

   This installs `signal` into Cargo's bin directory. If that directory is not
   on `PATH`, set **Train › Signal: Path** (`train.signal.path`) to the full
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
