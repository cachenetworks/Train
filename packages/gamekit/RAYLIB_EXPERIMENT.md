# Experimental optional raylib 5.5 binding
Published on the public Depot on 2027-01-02 as an experimental 0.1.0. The four existing pure-Train GameKit libraries remain backend-independent. The additional binding is a separate package, requires a clang backend and a locally installed raylib 5.5 shared/development library; the native compiler cannot link it. By-value C structs follow raylib's ABI. Low-level wrappers are deliberately unsafe because calls must be on the context-owning main thread, with correct Begin/End order and one window lifecycle.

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

## Released Train 2.5.13 verification
Linux x86_64, official Train 2.5.13, clang 19.1.7, pinned official raylib 5.5 archive SHA-256 as above. The mock ABI tests passed (three-frame window lifecycle; 45-frame room movement, collision and target highlighting). With the genuine shared library, local Depot publication and independent registry-version manifest assembly of window-smoke and room-demo both succeeded, with the binaries dynamically loading libraylib.so.550. The local environment refused Unix display sockets, but the exact staged [2.5.13 hosted CI run 53175161431](https://github.com/cachenetworks/Train/actions/runs/53175161431) subsequently passed the actual Mesa/Xvfb window and controls checks. Hardware graphics and non-Linux window support remain untested. Prior historical exact CI, [run 53132997464](https://github.com/cachenetworks/Train/actions/runs/53132997464), validated a real Mesa/Xvfb window with the same package sources and Train 2.5.10.

To revalidate, use the same CI recipe with TRAIN_VERSION=2.5.13 on a runner with an accessible Xvfb display. The legacy raylib demos originally use a path dependency, but equivalent version-only `game-raylib: "0.1.0"` consumer manifests were assembled successfully against this package's isolated local Depot with 2.5.13.
