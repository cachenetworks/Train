#!/usr/bin/env python3
"""Opens the GameKit windows with the real raylib and checks what they show.

    python3 tests/raylib-window-check.py /path/to/train [SCREENSHOT_DIR]

Needs Linux, an X display (Xvfb will do), xdotool, ImageMagick's `import`, and
raylib 5.5 where LIBRARY_PATH and LD_LIBRARY_PATH find it. The room demo is
driven with key presses, and the colours of the window's pixels are counted.
"""
import os
import pathlib
import shutil
import subprocess
import sys
import tempfile
import time

ROOT = pathlib.Path(__file__).resolve().parent.parent
BACKGROUND, WALL = (18, 26, 43), (56, 103, 175)
TARGET, TARGET_HIT = (238, 172, 67), (78, 232, 164)


def tool(*args, **options):
    return subprocess.run(args, check=True, capture_output=True, timeout=60, **options).stdout


def colours(window, save=None):
    """How many pixels of the window have each colour."""
    data = tool("import", "-silent", "-window", window, "-depth", "8", "rgb:-")
    if len(data) != 800 * 450 * 3:
        raise SystemExit(f"the window is not 800 x 450: {len(data)} bytes")
    if save:
        tool("import", "-silent", "-window", window, str(save))
    counts = {}
    for i in range(0, len(data), 3):
        pixel = tuple(data[i:i + 3])
        counts[pixel] = counts.get(pixel, 0) + 1
    return counts


def expect(condition, message):
    if not condition:
        raise SystemExit("raylib window check: " + message)


def main():
    train = os.path.abspath(sys.argv[1])
    shots = pathlib.Path(sys.argv[2]).resolve() if len(sys.argv) > 2 else None
    if shots:
        shots.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as directory:
        work = pathlib.Path(directory) / "gamekit"
        shutil.copytree(ROOT, work, ignore=shutil.ignore_patterns("build", ".local-depot"))
        env = dict(os.environ, TRAIN_DEPOT=str(work / ".local-depot"))
        (work / ".local-depot").mkdir()
        for package in ("game-math", "game-collision", "game-loop"):
            tool(train, "publish", "--local", cwd=work / package, env=env)
        for demo in ("window-smoke", "room-demo"):
            tool(train, "assemble", "--release", "--backend", "clang", cwd=work / demo, env=env)

        out = tool(str(work / "window-smoke/build/release/gamekit-window-smoke"))
        expect(b"window API and three drawing frames passed" in out, f"window-smoke printed {out!r}")

        room = subprocess.Popen([str(work / "room-demo/build/release/gamekit-room")])
        try:
            window = tool("xdotool", "search", "--sync", "--onlyvisible", "--name", "^Train GameKit 3D$", text=True).split()[0]
            tool("xdotool", "windowfocus", "--sync", window)
            time.sleep(1)
            start = colours(window, shots and shots / "1-start.png")
            expect(start.get(BACKGROUND, 0) > 50000, "the background is not drawn")
            expect(start.get(WALL, 0) > 10000, "the cube is not drawn")

            tool("xdotool", "keydown", "w")
            time.sleep(1)
            tool("xdotool", "keyup", "w")
            time.sleep(0.2)
            near = colours(window, shots and shots / "2-forward.png")
            expect(near.get(WALL, 0) > 1.5 * start[WALL], "W does not move the camera towards the cube")

            tool("xdotool", "keydown", "s")
            time.sleep(1.5)
            tool("xdotool", "keyup", "s")
            seen = {}
            for _ in range(60):  # turn right a little at a time until the ray hits
                seen = colours(window)
                if seen.get(TARGET_HIT, 0) > 0:
                    break
                tool("xdotool", "keydown", "Right", "sleep", "0.02", "keyup", "Right")
                time.sleep(0.05)
            expect(seen.get(TARGET_HIT, 0) > 100, "turning right never highlights the target")
            expect(seen.get(TARGET, 0) == 0, "the target has both colours")
            colours(window, shots and shots / "3-target.png")

            tool("xdotool", "key", "Escape")
            expect(room.wait(timeout=10) == 0, f"Escape ends the demo with status {room.returncode}")
        finally:
            if room.poll() is None:
                room.kill()
    print("raylib window check passed: drawing, WASD, arrow keys, target highlight and Escape")


if __name__ == "__main__":
    main()
