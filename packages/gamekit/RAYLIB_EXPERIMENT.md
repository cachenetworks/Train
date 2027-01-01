# Experimental optional raylib 5.5 binding
This is not a public Depot release. The four existing pure-Train GameKit libraries remain backend-independent. The additional binding is a separate package, requires a clang backend and a locally installed raylib 5.5 shared/development library; the native compiler cannot link it. By-value C structs follow raylib's ABI. Low-level wrappers are deliberately unsafe because calls must be on the context-owning main thread, with correct Begin/End order and one window lifecycle.

The 3D room demo uses GameKit math, fixed-step timing, a simple padded wall collision and ray-box highlighting. It is an initial demo, not a production game engine. Validate a real window and controls on each supported platform before publication.

## Linux development verification
Train 2.5.9 release package, clang 19.1.7 and official raylib 5.5 Linux amd64 shared library (download archive SHA-256 3d95ef03d5b38dfa55c0a16ca122d382134b078f0e5b270b52fe7eae0549c000). Both window-smoke and room-demo pass inspect and release assembly with the genuine raylib shared library; the optional library also publishes to an isolated local Depot. A separate C fixture using the official raylib header verifies by-value color, camera and vector ABI and three-frame lifecycle. The 45-frame room fixture confirms WASD movement, wall blocking, target highlight and clearing when turning away; it is **not** a rendered image or actual GPU/window test. That build environment had no display, so this step did not cover a real window.

## Real window (Linux, 2027-01-01)
`tests/raylib-window-check.py` runs on GitHub (workflow `gamekit.yml`) with Train 2.5.10, the official raylib 5.5 library, Xvfb and Mesa's software renderer. Both demos open a real window. In the room demo the check counts the pixels of the background, cube and target, moves with W and S, turns with the right arrow until the target is highlighted, and quits with Escape. The screenshots are kept as the artifact `gamekit-window`.

Not tested: a hardware graphics driver, and raylib on Windows and macOS. Do not publish the binding as stable or claim Windows or macOS support until windows have been tested there.

To run from this directory on Linux with a real graphical desktop and raylib 5.5 installed:
```sh
mkdir -p .local-depot
export TRAIN_DEPOT="$PWD/.local-depot"
for pkg in game-math game-collision game-loop; do
  (cd "$pkg" && train publish --local) || exit 1
done
(cd window-smoke && train depart --backend clang)
(cd room-demo && train depart --backend clang)
```
If raylib is installed under a custom local prefix, add its lib directory to LIBRARY_PATH and LD_LIBRARY_PATH. WASD moves, arrow keys turn, Escape quits. To run the non-graphics ABI tests separately:
```sh
bash tests/raylib-abi-check.sh "$(command -v train)" /path/to/raylib-5.5/include
```
This creates a temporary local Depot/fixture library, never touches public packages.
