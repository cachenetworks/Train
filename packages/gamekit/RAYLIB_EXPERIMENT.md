# Experimental optional raylib 5.5 binding
This is not a public Depot release. The four existing pure-Train GameKit libraries remain backend-independent. The additional binding is a separate package, requires a clang backend and a locally installed raylib 5.5 shared/development library; the native compiler cannot link it. By-value C structs follow raylib's ABI. Low-level wrappers are deliberately unsafe because calls must be on the context-owning main thread, with correct Begin/End order and one window lifecycle.

The 3D room demo uses GameKit math, fixed-step timing, a simple padded wall collision and ray-box highlighting. It is an initial demo, not a production game engine. Validate a real window and controls on each supported platform before publication.
