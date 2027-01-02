# Making games

GameKit is a set of packages for 2D and 3D games. They are version 0.1.0 and
experimental: a foundation to build on, not a finished game engine.

| Package | For |
|---|---|
| `game-math` | Vectors, matrices, rotations and cameras |
| `game-loop` | Updates at a fixed rate |
| `game-collision` | Boxes, spheres and rays |
| `game-physics` | Movement, gravity and bouncing in an arena |
| `game-ecs` | Keeping track of game objects |
| `game-animation` | Keyframes and easing |
| `game-mesh` | Loading `.obj` models |
| `game-image` | Loading `.png` pictures (Linux, clang, libpng) |
| `game-audio` | Reading `.wav` data and working out volume and panning. It does not play sound |
| `game-render` | Drawing triangles into a picture in memory |
| `game-raylib` | A window, keys and 3D drawing through raylib 5.5 |

Everything except `game-image` and `game-raylib` is plain Train and works on
Linux, Windows and macOS.

## A game loop

Move the game in equal steps, however fast the screen is. `advance` takes the
time since the last frame and says how many steps to run:

```train
board game_loop;
board game_math;

depart {
    match game_loop.fixed_step(16_666_667, 250_000_000, 8) {     // 60 steps per second
        Option.None => say("bad settings"),
        Option.Some(start) => {
            let mut clock = start;
            let mut position = game_math.vec2(0.0, 0.0);
            let speed = game_math.vec2(6.0, 0.0);                 // units per second

            for _ in 0..3 {
                let frame = clock.advance(33_333_334);            // pretend 1/30 s went by
                for _ in 0..frame.steps {
                    position = game_math.add2(position, game_math.scale2(speed, clock.step_seconds()));
                }
                say("{frame.steps} steps");
            }
            say(position.x > 0.59 && position.x < 0.61);
        },
    }
}
```

```text
2 steps
2 steps
2 steps
true
```

In a real game the time comes from `time.ticks_ms()` in the package `time`, or
from raylib.

## Collisions

```train
board game_collision;
board game_math;

fn box(x: f64, y: f64) -> Option<game_collision.Aabb2> {
    game_collision.aabb2(game_math.vec2(x, y), game_math.vec2(x + 2.0, y + 2.0))
}

fn touching(a: Option<game_collision.Aabb2>, b: Option<game_collision.Aabb2>) -> bool {
    match a {
        Option.Some(p) => match b {
            Option.Some(q) => game_collision.overlap2(p, q),
            Option.None => false,
        },
        Option.None => false,
    }
}

depart {
    say(touching(box(0.0, 0.0), box(1.0, 1.0)));
    say(touching(box(0.0, 0.0), box(5.0, 0.0)));
}
```

```text
true
false
```

`aabb2` returns an `Option` because a box whose corners are the wrong way round
is not a box.

## A window

`game-raylib` needs clang and [raylib 5.5](https://github.com/raysan5/raylib/releases)
installed. It has been tested in a window on Linux with a software renderer.
Graphics cards, Windows and macOS have not been tested yet.

The repository has complete programs, including a small room you walk through
with WASD and the arrow keys. They are on the branch
[`staging/train-essential-packages`](https://github.com/cachenetworks/Train/tree/staging/train-essential-packages/packages/gamekit).

Next: [Tools and commands](tools.md)
