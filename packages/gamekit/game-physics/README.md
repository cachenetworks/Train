# game-physics 0.1.0

A small, portable **translational motion and static arena collision** library for
2D and 3D games. Uses the existing `game-math` vector types and
`game-collision` AABB types. Combine with `game-loop` to advance a fixed timestep
as in the example. No native C library or graphical window is required.

## Install

After local or public availability: `train add game-physics@0.1.0`.
To run from a source checkout, publish `game-math` then `game-collision` and
`game-physics` into an isolated local Depot using `train publish --local`.
The clock in the example additionally needs `game-loop`.

```train
board game_math;
board game_physics;
depart {
    let body = game_physics.Body2 {
        position: game_math.vec2(0.0,0.0),
        velocity: game_math.vec2(2.0,0.0)
    };
    match game_physics.step2(body,game_math.vec2(0.0,-8.0),0.25,0.0) {
        Option.Some(next) => { assert(next.position.x == 0.5); assert(next.position.y == -0.5); },
        Option.None => assert(false)
    }
}
```

## API

- `Body2` and `Body3`: public position and velocity vectors.
- `step2(body, acceleration, dt, drag)` / `step3(...)` returns the next body or
  `Option.None` for an invalid input or out-of-range output. Use acceleration
  for gravity, and a fixed timestep in seconds (e.g. 1/100).
- `step_in2(body, acceleration, dt, drag, extent, bounds, restitution)` /
  `step_in3(...)` returns a motion result containing the next body and
  per-axis contact direction: +1 lower boundary, -1 upper boundary, 0 no
  contact. Extent is each axis's nonnegative half-size (zero is a point);
  bounds uses the existing Aabb2/Aabb3. The centre must initially be inside
  the inset arena, with strictly positive remaining width along every axis.
  Each axis is resolved separately: clamp to the boundary and reflect only
  inward velocity using restitution, leaving tangential velocity intact.
  For Y-up ground detection, `contact_y == 1 && body.velocity.y == 0.0`
  identifies a resting/settled contact; a bouncing body can have contact_y=1
  and nonzero upward velocity. Restitution zero settles immediately.
- Semi-implicit Euler: new velocity = (old velocity + acceleration * dt) /
  (1 + drag * dt), new position = old position + new velocity * dt.
  Drag is nonnegative, in inverse seconds.

Inputs and outputs must be finite, position/velocity/acceleration and arena
components within +/-1e12, and timestep >0 and <=0.25 seconds; drag 0–1e6,
restitution 0–1. Invalid or out-of-range inputs return None, never partially
modified bodies. Units are application-defined but should be consistent.
All motion is deterministic for identical inputs on the same build; do
not assume bit-identical floating point across arbitrary architectures.
Collision corrections consume the remaining timestep (no sub-stepped
bounce remainder or multi-bounce calculation). This is an arena
containment primitive, **not a complete rigid-body engine**: no body/body
or arbitrary obstacle contact, angular momentum, broadphase, mass, joints,
friction beyond linear drag, continuous collision or mesh physics.

Run `train test --backend native` on Linux x86_64, or
`train test --backend clang` on supported host platforms.
