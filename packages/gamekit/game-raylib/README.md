# game-raylib (experimental)

A low-level optional binding for the raylib 5.5 C API. It provides a window lifecycle, input, camera and frame control, 3D cubes/grid and basic text. This is a prototype, not a production graphics engine. Use the clang backend; the native backend cannot link system libraries. Install raylib 5.5 development and shared libraries on the local system; raylib itself is separately licensed under zlib/libpng.

All context calls are `unsafe`. Call them only on the main graphics/context-owning thread. Open one window, verify `open`, pair every frame and camera begin/end, and close after the loop. Escape closes the window by raylib's default behavior.

With this package published into your local Depot:

```train
board game_raylib;

depart {
    unsafe("main thread, balanced graphics lifecycle") {
        if game_raylib.open(800, 450, "Train") {
            game_raylib.target_fps(60);
            while !game_raylib.should_close() {
                game_raylib.begin_frame(game_raylib.rgba(18, 26, 43, 255));
                game_raylib.text("Hello, Train!", 20, 20, 24, game_raylib.rgba(255, 255, 255, 255));
                game_raylib.end_frame();
            }
            game_raylib.close();
        }
    };
}
```

Build with `train assemble --release --backend clang`. Run the built executable from a graphical Linux desktop. Windows/macOS and hardware GPU rendering are not validated; the Linux display test in this project uses Mesa's software renderer. Headless users should choose the four independent pure-Train GameKit packages instead.
