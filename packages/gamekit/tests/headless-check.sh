#!/usr/bin/env bash
# Tests the packages that need no window, and both headless demos.
#   tests/headless-check.sh /path/to/train BACKEND...   (clang, native)
set -euo pipefail
if [[ $# -lt 2 ]]; then echo "usage: $0 /path/to/train BACKEND..." >&2; exit 2; fi
T="$1"; shift
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cp -r "$ROOT"/. "$TMP/"
cd "$TMP"
mkdir -p .local-depot
# Git Bash: the tools need a Windows path.
TRAIN_DEPOT="$(cd .local-depot && (pwd -W 2>/dev/null || pwd))"
export TRAIN_DEPOT
for p in game-math game-collision game-loop game-render game-physics game-audio game-ecs game-mesh game-animation; do
  for backend in "$@"; do (cd "$p" && "$T" test --backend "$backend"); done
  (cd "$p" && "$T" publish --local)
done
for backend in "$@"; do
  (cd animation-demo && "$T" depart -q --backend "$backend") | grep -qx '3D keyframe and animation sampling passed'
  (cd scene-demo && "$T" depart -q --backend "$backend") | grep -qx 'OBJ scene, entity visibility, animation and rasterization passed'
  (cd mesh-demo && "$T" depart -q --backend "$backend") | grep -qx 'OBJ tetrahedron and indexed triangles passed'
  (cd ecs-demo && "$T" depart -q --backend "$backend") | grep -qx 'ECS entity lifecycle and component queries passed'
  (cd audio-demo && "$T" depart -q --backend "$backend") | grep -qx 'PCM silence and 3D spatial gains passed'
  (cd physics-demo && "$T" depart -q --backend "$backend") | grep -qx '3D fixed-step motion and grounded collision passed'
  (cd demo && "$T" depart -q --backend "$backend") | grep -qx '3D simulation, collision and camera projection passed'
  (cd render-demo && "$T" depart -q --backend "$backend") > cube.ppm
  # The picture is the same on every platform and back end.
  sum="$(openssl dgst -sha256 -r cube.ppm | cut -d' ' -f1)"
  if [[ "$sum" != f006e33668a2bd5fb32bb2a241c2b413a36593d0384a5f862a8b10b45b85c998 ]]; then echo "render-demo ($backend): cube.ppm has SHA-256 $sum" >&2; exit 1; fi
done
echo "GameKit headless checks passed: $*"
