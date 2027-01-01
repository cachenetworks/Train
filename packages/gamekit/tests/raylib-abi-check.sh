#!/usr/bin/env bash
# Linux/clang ABI and lifecycle fixture, not a real graphics display test.
set -euo pipefail
if [[ $# != 2 ]]; then echo "usage: $0 /path/to/train /path/to/raylib-5.5/include" >&2; exit 2; fi
T="$(realpath "$1")"
HEADERS="$(realpath "$2")"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
export TRAIN_DEPOT="$TMP/depot"
mkdir -p "$TRAIN_DEPOT"
for p in game-math game-collision game-loop; do (cd "$ROOT/$p"; "$T" publish --local); done
for p in window room; do
  mkdir "$TMP/$p"
  cc -shared -fPIC -I "$HEADERS" "$ROOT/tests/$p-abi.c" -Wl,-soname,libraylib.so.550 -o "$TMP/$p/libraylib.so.550"
  ln -s libraylib.so.550 "$TMP/$p/libraylib.so"
  if [[ "$p" == window ]]; then demo=window-smoke; exe=gamekit-window-smoke; else demo=room-demo; exe=gamekit-room; fi
  (
    export LIBRARY_PATH="$TMP/$p${LIBRARY_PATH:+:$LIBRARY_PATH}"
    export LD_LIBRARY_PATH="$TMP/$p${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
    cd "$ROOT/$demo"
    "$T" assemble --release --backend clang
    timeout 10s "./build/release/$exe"
  )
done
echo 'raylib ABI mock: 3-frame lifecycle and 45-frame movement/collision/highlight passed'
