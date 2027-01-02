#!/usr/bin/env bash
# Tests packages against the installed released compiler, not a source build.
set -euo pipefail
[[ $# -ge 2 ]] || { echo "usage: $0 /path/to/train BACKEND... [--system|--http]" >&2; exit 2; }
T="$1"; shift
ROOT="$(cd "$(dirname "$0")" && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cp -r "$ROOT"/. "$TMP/"
cd "$TMP"
mkdir -p .home .depot
export TRAIN_HOME="$(cd .home && (pwd -W 2>/dev/null || pwd))"
export TRAIN_DEPOT="$(cd .depot && (pwd -W 2>/dev/null || pwd))"
packages=(csv config cli logging validation testing json time toml-config regex digest)
if [[ "${*: -1}" == "--http" ]]; then
  (cd http-server && "$T" publish --local --backend "$1")
  for backend in "${@:1:$#-1}"; do
    (cd http-server && "$T" test --backend "$backend")
    (cd http-server/examples/consumer && "$T" assemble --locked --backend "$backend" && python3 loopback.py build/debug/http-smoke)
  done
  exit 0
fi
if [[ "${*: -1}" == "--system" ]]; then
  packages=(sqlite crypto compression)
  set -- clang
fi
for pkg in "${packages[@]}"; do
  for backend in "$@"; do (cd "$pkg" && "$T" test --backend "$backend"); done
  (cd "$pkg" && "$T" publish --local --backend "$1")
  for backend in "$@"; do
    (cd "examples/$pkg" && "$T" depart --backend "$backend")
  done
done
echo "Essential package and independent consumer checks passed: $*"
