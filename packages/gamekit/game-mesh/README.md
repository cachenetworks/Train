# game-mesh 0.1.0

A pure Train bounded parser for indexed triangle geometry in Wavefront OBJ
text. Uses the existing game-math Vec3. It reads only the supplied string,
never files, materials, paths, URLs or external assets. Tested with Train
2.5.13; no OS or native library dependency.

```train
board game_mesh;
depart {
    let obj = String.from("v 0 0 0\nv 1 0 0\nv 0 1 0\nf 1 2 3");
    match game_mesh.parse_obj(obj) {
        Result.Ok(mesh) => {
            assert(mesh.vertex_count() == 3);
            match mesh.triangle(0) {
                Option.Some(t) => assert(t.a == 0 && t.b == 1 && t.c == 2),
                Option.None => assert(false)
            }
        },
        Result.Err(e) => { say(e); assert(false); }
    }
}
```

Install from the local candidate Depot or, once publicly available,
`train add game-mesh@0.1.0`.

## API

* `parse_obj(input: String) -> Result<Mesh, String>`: success requires
  at least one position and one valid triangle, or returns an actionable line
  error. Positions retain source coordinates; triangles retain source winding.
* Mesh methods `vertex_count()`, `triangle_count()`, `vertex(index)`
  (Option<Vec3>) and `triangle(index)` (Option<Triangle>) avoid unchecked
  indexing and hide mutable storage. Triangle fields a, b, c are zero-based
  vertex indices in the original order.
* `max_bytes()` = 4 MiB, `max_entries()` = 65,536 each for positions,
  texture coordinate declarations, normal declarations and triangles.

## Supported strict subset

- ASCII whitespace-separated tokens, LF or CRLF lines, blank lines and
  comments beginning with #. Input may contain UTF-8 in comments; the
  supported syntax itself is ASCII. All lines must be at most
  4,096 bytes, and at most eight tokens per line.
- `v x y z`, `vn x y z`, `vt u [v [w]]`; finite decimal numbers
  including scientific notation, at most 18 mantissa digits, exponent
  magnitude at most 12, absolute coordinate at most 1e9. Texture coordinates
  and normals are syntax/reference checked but are **not** retained.
- Exactly three vertices per face. Each reference may be v, v/vt, v//vn,
  v/vt/vn. Positive one-based and negative relative indices refer only to
  already-declared entries. Zero, missing, malformed, out-of-range and
  repeated position indices fail. No polygon triangulation; triangulate
  geometry before export.
- o, g and s metadata are ignored. Material and all other unsupported
  statements are rejected. No mtllib/usemtl, point/line/curve faces,
  vertex colors, homogeneous coordinates, line continuations, validation
  of geometric degeneracy, UV or normal output, GPU uploads, or rendering.
  A triangle with distinct position indices may still be geometrically
  degenerate; callers needing this property should test the cross product.

Limits bound input and retained entries, not whole-process memory or CPU.
Choose application-specific resource limits for untrusted assets.

## Verification

Native and LLVM on Linux x86-64, exact Train 2.5.13: indexed 12-triangle cube,
normals and UV reference syntax, relative indices, signed decimal/exponent,
CRLF, bad indices and statements, line limit and entry-limit errors. Separate
local Depot install and consumer demonstrate a four-triangle tetrahedron.
No other platform claims until hosted CI completes.
