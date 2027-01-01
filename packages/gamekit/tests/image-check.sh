#!/usr/bin/env bash
set -euo pipefail
T="$1"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cp -r "$ROOT"/. "$TMP/"
cd "$TMP"
mkdir -p .home .depot
export TRAIN_HOME="$TMP/.home" TRAIN_DEPOT="$TMP/.depot"
cc -std=c11 -Wall -Wextra -Werror game-image/tests/png-abi.c -lpng16 -o "$TMP/png-abi"
"$TMP/png-abi"
(cd game-image && "$T" test --backend clang && "$T" test --release --backend clang && "$T" publish --local --backend clang)
(cd image-demo && "$T" depart -q --backend clang) | grep -qx 'PNG texture decoded'
(cd image-demo && "$T" depart -q --release --backend clang) | grep -qx 'PNG texture decoded' 
echo "GameKit PNG system-library checks passed"
