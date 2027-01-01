# game-ecs 0.1.0

A small pure-Train entity registry for a 2D or 3D game. It allocates
generation-tagged handles, reuses despawned slots with a free-list, and
queries entities by up to 32 component-presence bits. It does **not** store
arbitrary component values, run systems, or provide a full ECS engine.
Use the application’s own component arrays keyed by slot, validate the
handle before accessing, and clear external component data when despawning.

```train
board game_ecs;
depart {
    let mut world=match game_ecs.world(100) {Option.Some(v)=>v,Option.None=>{return;}};
    let player=match world.spawn(){Option.Some(v)=>v,Option.None=>{return;}};
    // Position and velocity: bits 0 and 1.
    assert(world.set_mask(player,3));
    match world.query(3,4) {
        Option.Some(entities)=>assert(entities.len()==1),
        Option.None=>assert(false)
    }
}
```

## API
- `world(capacity: u64) -> Option<World>`: capacity 1–65536, grows lazily.
- `spawn() -> Option<Entity>`: O(1) amortized, None when slots exhausted.
- `despawn(entity) -> bool`: invalidate a live handle, clear mask and recycle
  slot. A generation never wraps; a slot at maximum revision is retired.
- `contains(entity) -> bool`, `count() -> u64`, `limit() -> u64`.
- `Entity.slot()`, `Entity.revision()`: handle identifiers scoped to the
  originating world. Handles are **not** global IDs: do not transfer between
  worlds, copied worlds or reconstructed worlds; independent worlds can reuse
  identical values. Do not serialize them for later world lifetimes.
- `component(id) -> Option<u64>`: one mask bit for IDs 0–31.
- `set_mask(entity, mask) -> bool`, `mask(entity) -> Option<u64>`,
  `set_component(entity, id, enabled) -> bool`: invalid/stale handle or
  out-of-range mask/ID rejected. No implicit allocation of component data.
- `query(required, excluded) -> Option<Vec<Entity>>`: all required bits
  must be present and no excluded bits set. Empty required/excluded masks
  allowed. Masks larger than 32 bits rejected. Results are independent
  snapshots in slot order; revalidate before later access/mutation.
  Query scans allocated slots with at most 32 bit checks per slot and
  returns at most capacity handles. Not a high-throughput archetype ECS.

All mutating operations are single-threaded; external synchronization is
required if a world is shared. Generational validity protects stale references
within the original world; does not enforce application authorization.
Tests verify capacity rejection, full/reuse behavior, stale invalidation,
mask changes, 32-bit bounds, deterministic query, LIFO reuse and 1,000
cycles. The generation-retirement bound is implemented by checked branch;
exhausting 2^32 generations was not attempted.

Tested with released Train 2.5.13 native and clang on Linux x86-64, with
an independent consumer installed from a private Depot. Windows and macOS
verification pending hosted CI; not a published public package.
