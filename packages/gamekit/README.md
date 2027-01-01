# Train GameKit (experimental 0.1.0)
A portable, **headless** foundation for 2D and 3D games, written in Train. The packages are independent of any windowing, GPU renderer, physics engine or operating-system API. No GPU, audio, or input bindings yet.

| Package | Features |
|---|---|
| game-math | Vec2/Vec3 arithmetic, dot/cross, interpolation, normalization, quaternion rotations, matrices, camera view and perspective projection |
| game-collision | 2D and 3D axis-aligned box overlap, sphere overlap, 3D ray/box and ray/sphere queries |
| game-loop | nanosecond fixed-step simulation, interpolation alpha, bounded catch-up, dropped-time reporting |
| game-render | CPU triangle rasterization, RGB target, depth buffer, camera projection |

## Build and run locally
Use Train 2.5.9 or later. The workflow `gamekit.yml` runs the package tests and both demos on Linux (native and clang), Windows and macOS (Apple Silicon and Intel). In the GameKit directory:
```sh
mkdir -p .local-depot
export TRAIN_DEPOT="$PWD/.local-depot"
for pkg in game-math game-collision game-loop game-render; do
  (cd "$pkg" && train test --backend native && train test --backend clang && train publish --local) || exit 1
done
(cd demo && train run --backend native)
(cd render-demo && train run --backend native > cube.ppm)
```
Local publication uses a private Depot; packages are not yet published to the public registry. On a graphics-enabled project, use the fixed timestep for simulation updates, alpha for render interpolation, and the camera matrices for projection. The demo performs these calculations without a window.

The 3D cube demo outputs a 192 x 192 PPM image in both backends; the output is the same byte for byte on every tested platform. This is a software rasterizer, not a real-time windowed engine.

The optional package game-raylib opens a window and draws with raylib; it is tested on Linux only ([details](RAYLIB_EXPERIMENT.md)).

Next: near-plane clipping, texture loading, audio and physics integration.
