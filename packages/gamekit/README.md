# Train GameKit (experimental 0.1.0)
A portable, **headless** foundation for 2D and 3D games, written in Train. The packages are independent of any windowing, GPU renderer, physics engine or operating-system API. The headless core does not provide a GPU renderer or audio device playback. The separate experimental raylib binding provides window and input support.

| Package | Features |
|---|---|
| game-math | Vec2/Vec3 arithmetic, dot/cross, interpolation, normalization, quaternion rotations, matrices, camera view and perspective projection |
| game-collision | 2D and 3D axis-aligned box overlap, sphere overlap, 3D ray/box and ray/sphere queries |
| game-loop | nanosecond fixed-step simulation, interpolation alpha, bounded catch-up, dropped-time reporting |
| game-render | CPU triangle rasterization, RGB target, depth buffer, camera projection |

## Build and run locally
Use the released Train 2.5.13. Linux native and clang were both verified locally against 2.5.13: all 13 tickets per backend, local Depot registration, and both independent demos. [Hosted 2.5.13 CI](https://github.com/cachenetworks/Train/actions/runs/53175161431) passed Linux, Windows and macOS (Apple Silicon and Intel) for the headless packages. In the GameKit directory:
```sh
mkdir -p .local-depot
export TRAIN_DEPOT="$PWD/.local-depot"
for pkg in game-math game-collision game-loop game-render; do
  (cd "$pkg" && train test --backend native && train test --backend clang && train publish --local) || exit 1
done
(cd demo && train run --backend native)
(cd render-demo && train run --backend native > cube.ppm)
```
Local publication uses a private Depot. The packages have been on the public registry since 2027-01-02: `train add game-math`. On a graphics-enabled project, use the fixed timestep for simulation updates, alpha for render interpolation, and the camera matrices for projection. The demo performs these calculations without a window.

The 3D cube demo outputs a 192 x 192 PPM image in both backends; the output is the same byte for byte on every tested platform. This is a software rasterizer, not a real-time windowed engine.

The optional experimental package game-raylib binds window, input and 3D draw functions. Linux real-window tests passed on 2.5.13 using Mesa/Xvfb; hardware graphics and Windows/macOS raylib windows remain untested ([details](RAYLIB_EXPERIMENT.md)).

Next: near-plane clipping, texture loading, audio device playback and broader physics integration.

## Physics extension

The separate `game-physics` package provides deterministic 2D/3D fixed-step
translational motion, gravity, drag, arena boundaries, restitution and ground
contacts using game-math and game-collision. Seven tickets passed per backend
on Linux Train 2.5.13; `physics-demo` installs the package via Depot and
demonstrates 3D grounded motion. General body-body collision and rotational
dynamics are outside this initial package. Hosted [second batch CI](https://github.com/cachenetworks/Train/actions/runs/53182465328) passed on Linux, Windows, Intel Mac and Apple Silicon Mac.

## Audio extension

The separate `game-audio` package decodes bounded RIFF/WAVE integer PCM and provides sample access, duration, and 2D/3D attenuation and stereo pan helpers. Linux native and LLVM tests and an independently installed consumer passed; actual audio device playback, mixing, and HRTF are not included.

## Expansion: scene construction

| Package | Scope |
| --- | --- |
| game-mesh | Bounded Wavefront OBJ indexed triangle loader (triangles only; validates but does not retain UVs/normals) |
| game-ecs | Generation-tagged entity registry and component-presence masks; application stores component values |
| game-animation | Bounded 2D/3D keyframe tracks, easing, loop/clamp and quaternion nlerp |
| game-image | Bounded real libpng RGBA8 texture decoding; Linux x86-64 LLVM only |

The headless scene consumer combines the mesh loader, entity visibility,
animation, camera matrices and software rasterization. This is an integrated
scene test, not a complete game engine. GPU textures, full ECS component
storage, skeletal animation and audio playback are not implemented. The
image package additionally requires libpng and zlib development libraries;
run `bash packages/gamekit/tests/image-check.sh /path/to/train` from the
repository root on Linux. The other new game packages are portable Train.
