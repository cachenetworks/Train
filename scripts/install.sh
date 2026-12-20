#!/bin/sh
# Install Train from this source tree (Linux).
#
#   scripts/install.sh [--modify-path]
#
# Builds release binaries, installs them as a Junction toolchain under
# $TRAIN_HOME (default ~/.train), and puts `train`, `trainc`, `signal` and
# `junction` launchers in $TRAIN_HOME/bin. With --modify-path, that directory
# is appended to PATH in ~/.profile; otherwise the command to do so is printed.
# Railway (railway/) and the core library (core/) are copied to the toolchain's lib/train/.
set -eu
cd "$(dirname "$0")/.."
TRAIN_HOME=${TRAIN_HOME:-$HOME/.train}
export TRAIN_HOME
BIN="$TRAIN_HOME/bin"

command -v cargo >/dev/null || { echo "install: cargo not found; install Rust 1.97+ from https://rustup.rs" >&2; exit 2; }
command -v cc >/dev/null || { echo "install: a C compiler (cc) is required" >&2; exit 2; }

echo "Building release binaries..."
cargo build --release --locked -q -p train-cli -p locomotive -p train-lsp -p train-junction

mkdir -p "$BIN"
cp target/release/junction "$BIN/junction"
"$BIN/junction" install target/release
version=$("$BIN/junction" list | sed -n 's/^.\* //p' | head -1)

for tool in train trainc signal; do
    cat >"$BIN/$tool" <<EOF
#!/bin/sh
exec "$BIN/junction" run $tool "\$@"
EOF
    chmod 755 "$BIN/$tool"
done

echo "Installed Train $version in $TRAIN_HOME"
case ":$PATH:" in
*":$BIN:"*) ;;
*)
    if [ "${1:-}" = "--modify-path" ]; then
        printf '\nexport PATH="%s:$PATH"\n' "$BIN" >>"$HOME/.profile"
        echo "Added $BIN to PATH in ~/.profile (open a new shell)."
    else
        echo "Add it to PATH:  export PATH=\"$BIN:\$PATH\""
    fi
    ;;
esac
