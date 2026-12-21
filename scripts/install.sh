#!/bin/sh
# Install Train from this source tree (Linux and macOS).
#
#   scripts/install.sh [--modify-path]                      # default: no Rust
#   scripts/install.sh --from-trainself EXE [--modify-path] # no Rust, no clang
#   scripts/install.sh --rust [--modify-path]               # the Rust toolchain
#
# Default (D-096): the Train-written toolchain, built from the LLVM IR seeds in
# selfhost/seed with clang and python3 only (scripts/trainself_bootstrap.py
# checks the fixed point first). No Rust toolchain is needed or used. On macOS
# (arm64 and x86-64) clang is Apple clang from the Xcode command line tools,
# and this is the only mode that is supported there. It goes
# to $TRAIN_HOME/toolchains/selfhost (default TRAIN_HOME ~/.train): bin/ holds
# train, trainself, trainfmt, trainlint, trainlsp and the runtime IR (bin/rt);
# lib/train/ holds Railway and the core library. Launchers for those tools,
# and `signal` (= trainlsp, the name editors start), go in $TRAIN_HOME/bin.
#
# --from-trainself EXE: the same toolchain rebuilt by an existing trainself
# (for example $TRAIN_HOME/toolchains/selfhost/bin/trainself) with
# `--backend native`: no clang, assembler or linker. Linux x86-64 only.
#
# --rust: the previous installer: builds the Rust binaries with cargo,
# installs them as a Junction toolchain and puts `train`, `trainc`, `signal`
# and `junction` launchers in $TRAIN_HOME/bin.
#
# With --modify-path, $TRAIN_HOME/bin is appended to PATH in ~/.profile (on
# macOS with zsh as the login shell, ~/.zprofile, which is what zsh reads);
# otherwise the command to do so is printed.
set -eu
cd "$(dirname "$0")/.."
TRAIN_HOME=${TRAIN_HOME:-$HOME/.train}
export TRAIN_HOME
BIN="$TRAIN_HOME/bin"

mode=selfhost
modify=no
seed_exe=
while [ $# -gt 0 ]; do
    case "$1" in
    --modify-path) modify=yes ;;
    --rust) mode=rust ;;
    --from-trainself)
        [ $# -ge 2 ] || { echo "install: --from-trainself needs a trainself executable" >&2; exit 2; }
        mode=native
        seed_exe=$2
        shift
        ;;
    *) echo "install: unknown option \`$1\` (use --modify-path, --rust or --from-trainself EXE)" >&2; exit 2 ;;
    esac
    shift
done

if [ "$mode" = rust ]; then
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
    echo "Installed Train $version (Rust) in $TRAIN_HOME"
else
    command -v python3 >/dev/null || { echo "install: python3 is required to run scripts/trainself_bootstrap.py" >&2; exit 2; }
    case "$(uname -s)/$(uname -m)" in
    Linux/x86_64) ;;
    *) [ "$mode" = native ] && { echo "install: --from-trainself needs Linux x86-64 (the native back end's only target)" >&2; exit 2; } ;;
    esac
    TOOLCHAIN="$TRAIN_HOME/toolchains/selfhost"
    STAGE="$TRAIN_HOME/toolchains/.selfhost.partial"
    rm -rf "$STAGE"
    mkdir -p "$STAGE/bin" "$STAGE/lib/train"
    if [ "$mode" = native ]; then
        [ -f "$seed_exe" ] || { echo "install: no trainself at $seed_exe" >&2; exit 2; }
        python3 scripts/trainself_bootstrap.py --from-trainself "$seed_exe" --install "$STAGE/bin" || { rm -rf "$STAGE"; exit 1; }
    else
        if [ -z "${TRAIN_CLANG:-}" ] && ! command -v clang >/dev/null; then
            rm -rf "$STAGE"
            echo "install: clang not found (set TRAIN_CLANG); it builds the compiler from its LLVM IR seeds." >&2
            echo "         Without clang, use --from-trainself EXE with an existing trainself, or --rust." >&2
            exit 2
        fi
            echo "Building the Train-written toolchain from the seeds (this takes several minutes)..."
        python3 scripts/trainself_bootstrap.py --install "$STAGE/bin" || { rm -rf "$STAGE"; exit 1; }
    fi
    # The tools find Railway and the core library in ../lib/train.
    mv "$STAGE/bin/railway" "$STAGE/lib/train/railway"
    mv "$STAGE/bin/core" "$STAGE/lib/train/core"
    rm -rf "$TOOLCHAIN"
    mv "$STAGE" "$TOOLCHAIN"

    mkdir -p "$BIN"
    # The compilers recurse deeply on large programs, so the launchers raise
    # the stack limit as far as they may. (macOS refuses `unlimited`; there
    # the tools are linked with a 256 MB stack instead.)
    for tool in train trainself trainfmt trainlint trainlsp signal; do
        target=$tool
        [ "$tool" = signal ] && target=trainlsp
        cat >"$BIN/$tool" <<EOF
#!/bin/sh
ulimit -s unlimited 2>/dev/null || true
exec "$TOOLCHAIN/bin/$target" "\$@"
EOF
        chmod 755 "$BIN/$tool"
    done
    # A `trainc` or `junction` launcher from a --rust install is left in place.
    echo "Installed the Train-written toolchain in $TOOLCHAIN"
fi

case ":$PATH:" in
*":$BIN:"*) ;;
*)
    if [ "$modify" = yes ]; then
        profile=.profile
        case "$(uname -s):${SHELL:-}" in Darwin:*/zsh) profile=.zprofile ;; esac
        printf '\nexport PATH="%s:$PATH"\n' "$BIN" >>"$HOME/$profile"
        echo "Added $BIN to PATH in ~/$profile (open a new shell)."
    else
        echo "Add it to PATH:  export PATH=\"$BIN:\$PATH\""
    fi
    ;;
esac
