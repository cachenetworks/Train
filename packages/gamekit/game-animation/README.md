# game-animation

Headless, deterministic 2D/3D keyframe animation primitives for Train 2.5.13.
A mutable track grows by appending positions at strictly increasing integer
nanosecond timestamps beginning at zero. The sampler interpolates positions
using step, linear or cubic smoothstep easing. Sampling uses binary search;
one key is constant and an empty track has no sample.

```train
board game_animation;
board game_math;
depart {
    let mut t=game_animation.motion_track();
    assert(t.push3(0,game_math.vec3(0.0,0.0,0.0)));
    assert(t.push3(2000000000,game_math.vec3(8.0,4.0,2.0)));
    match t.sample3(1000000000,false,game_animation.Ease.Smooth) {
        Option.Some(v)=>assert(v.x==4.0 && v.y==2.0 && v.z==1.0),
        Option.None=>assert(false)
    }
    say("3D keyframe and animation sampling passed");
}
```

- `motion_track()`: empty track.
- `push3(at_ns, pos)` / `push2(at_ns,pos)`: append validated finite coordinates
  in the inclusive range ±1e12; returns false without changing the track on
  invalid time/value or capacity. `push2` stores z=0.
- `sample3(at_ns, looped, ease)` / `sample2(...)`: returns Option;
  `sample2` projects away z. Time is unsigned u64, so negative time is excluded
  by the API. Non-looped time clamps at the last key; looping wraps modulo
  duration (exact end samples the start). This is not automatic seamless
  looping; authors must match the endpoints if they want continuity.
- `len()`, `duration_ns()`: empty duration=0, maximum 4096 keys,
  maximum track duration 1e15 ns (roughly 11.57 days).
- `ease(progress, mode)`: finite progress in [0,1] only.
- `nlerp(a,b,progress)`: normalized shortest-hemisphere quaternion
  interpolation; rejects invalid/zero quaternion and invalid progress.
  It does not guarantee constant angular velocity (not slerp).

Track invariants are private. Position interpolation uses bounded coordinates,
integer timing conversion exact below 2^53, and O(log n) search. Track times
are application-supplied, so pair with game-loop fixed steps if desired.
Not skeletal animation, hierarchy, blending, asset import, GPU rendering,
or time advancement. Floating-point results are subject to normal platform
rounding; no bitwise cross-platform determinism claim.

Linux x86_64 with Train 2.5.13: all five tickets passed native, LLVM debug,
and LLVM release. The independent installed consumer above passed separately.
Other platforms await CI. This candidate has not been published to public Depot.
