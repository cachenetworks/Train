# Train 2.5.13 package collection

This source collection is independent of the Train compiler release. It
targets [Train v2.5.13](https://github.com/cachenetworks/Train/releases/tag/v2.5.13)
and does not change the language, its compiler, or its runtime.

- [Essential libraries](essential/README.md): application data, CLI,
  validation, configuration, logging, testing, databases and networking.
- [GameKit](gamekit/README.md): 2D/3D math, collision, rendering, game timing
  and physics, with an experimental raylib window/input binding.

All 24 candidates were accepted by a private loopback reference Depot, including verified archive hashes and README bytes; eleven independent fresh registry consumers passed. See [the expansion private verification receipts](essential/audit/reference-registry-2.5.13-expansion.json). The [earlier 19-candidate receipt](essential/audit/reference-registry-2.5.13.json) describes the previous candidate batch. The collection contains **source candidates**, not public Depot releases.
The existing official registry is at <https://trainlang.xyz/depot/>.

## Use the candidates privately

Check out the `staging/train-essential-packages` branch of Train, install the
released 2.5.13 toolchain, and run the verification scripts in each collection.
Those scripts use temporary isolated Depot directories. They run tests, install
the package into the local Depot and build independent consumers.

To install selected source candidates into a development Depot that persists,
choose a new directory and keep the same environment in the consumer project:

```sh
export TRAIN_DEPOT="$HOME/train-2513-candidates"
mkdir -p "$TRAIN_DEPOT"
(cd packages/essential/csv && train publish --local --backend clang)
# In an independent project, add this to manifest.freight:
# dependencies { csv: "0.1.0" }
# then board csv; in the source.
```

GameKit packages with dependencies should be installed in dependency order:
game-math, game-collision, game-loop, game-render, game-physics, game-audio, game-ecs, game-mesh, game-animation; game-image and game-raylib are optional system-library packages. See individual
READMEs for native system libraries and supported platforms. The system
library packages require the LLVM backend and the specified system
development libraries. Do not install candidate updates into a production
Depot to replace an existing version without testing compatibility.

## Public registry publication

Only the intended owner should publish these verified sources. First confirm
that each new package name is available and that each update's package owner
has authorized publication. Existing public versions are immutable. A public
publish takes the source from the package directory, not the tests/demos of
the surrounding collection. Follow the official [Freight documentation](
https://github.com/cachenetworks/Train/blob/v2.5.13/docs/FREIGHT.md#publishing)
and [Depot account page](https://trainlang.xyz/depot/account) to sign in with
an authorized short-lived token. Never put a token in a source file, shared
chat, build log, or GitHub commit.

Run tests on the exact source revision before publishing. Publish each package
from its own directory with `train publish --backend clang --registry https://trainlang.xyz`
after validation; publish dependencies before dependent packages. Verify the
registry index and archive digest, then install from a fresh Depot on a
separate consumer. Stop on any conflict or failure. Do not overwrite, yank,
or transfer existing versions or ownership to resolve a publishing error.
