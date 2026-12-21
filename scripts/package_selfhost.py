"""Build a release archive of the Train-written toolchain for this platform.

    python scripts/package_selfhost.py   # writes dist/train-<version>-<os>-<arch>.{tar.gz,zip}

The toolchain is built from the LLVM IR seeds by the installer
(scripts/install.sh or scripts\\install.ps1: clang and Python, no Rust) into a
scratch TRAIN_HOME under dist/, then packed. The archive holds:

    bin/        train, trainself, trainfmt, trainlint, trainlsp and bin/rt (runtime IR)
    lib/train/  Railway and the core library (sources)
    install.sh  (Linux, macOS) or install.cmd (Windows): copies the toolchain to
                TRAIN_HOME/toolchains/selfhost and writes launchers in TRAIN_HOME/bin
    LICENSE, README.md, CHANGELOG.md, INSTALL.txt

Building programs with the packaged tools needs clang on the user's machine
(on Linux x86-64 `--backend native` works without it).
"""
import hashlib
import os
import platform
import re
import shutil
import stat
import subprocess
import sys
import tarfile
import zipfile

root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(root)
version = re.search(r'^version = "([^"]+)"', open("Cargo.toml", encoding="utf-8").read(), re.M).group(1)
system = {"Windows": "windows", "Linux": "linux", "Darwin": "macos"}[platform.system()]
arch = {"AMD64": "x86_64", "x86_64": "x86_64", "arm64": "aarch64", "aarch64": "aarch64"}[platform.machine()]
name = f"train-{version}-{system}-{arch}"
tools = ["train", "trainself", "trainfmt", "trainlint", "trainlsp"]

home = os.path.abspath(os.path.join("dist", "home"))
shutil.rmtree(home, ignore_errors=True)
os.makedirs(home)
env = dict(os.environ, TRAIN_HOME=home)
if system == "windows":
    shell = shutil.which("powershell") or shutil.which("pwsh")
    subprocess.run([shell, "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "scripts\\install.ps1"], check=True, env=env)
else:
    subprocess.run(["sh", "scripts/install.sh"], check=True, env=env)
built = os.path.join(home, "toolchains", "selfhost")

stage = os.path.join("dist", name)
shutil.rmtree(stage, ignore_errors=True)
shutil.copytree(os.path.join(built, "bin"), os.path.join(stage, "bin"))
shutil.copytree(os.path.join(built, "lib"), os.path.join(stage, "lib"))
for doc in ["LICENSE", "README.md", "CHANGELOG.md"]:
    shutil.copy2(doc, stage)

UNIX_INSTALL = """#!/bin/sh
# Install this Train toolchain: copies it to $TRAIN_HOME/toolchains/selfhost
# (default TRAIN_HOME ~/.train) and writes launchers in $TRAIN_HOME/bin.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
TRAIN_HOME=${TRAIN_HOME:-$HOME/.train}
TOOLCHAIN="$TRAIN_HOME/toolchains/selfhost"
BIN="$TRAIN_HOME/bin"
[ -x "$here/bin/train" ] || { echo "install: bin/train not found beside this script" >&2; exit 2; }
mkdir -p "$TRAIN_HOME/toolchains" "$BIN"
rm -rf "$TOOLCHAIN.partial"
mkdir "$TOOLCHAIN.partial"
cp -R "$here/bin" "$here/lib" "$TOOLCHAIN.partial/"
rm -rf "$TOOLCHAIN"
mv "$TOOLCHAIN.partial" "$TOOLCHAIN"
for tool in train trainself trainfmt trainlint trainlsp signal; do
    target=$tool
    [ "$tool" = signal ] && target=trainlsp
    cat >"$BIN/$tool" <<EOF
#!/bin/sh
ulimit -s unlimited 2>/dev/null || true
exec "$TOOLCHAIN/bin/$target" "\\$@"
EOF
    chmod 755 "$BIN/$tool"
done
echo "Installed Train in $TOOLCHAIN"
case ":$PATH:" in
*":$BIN:"*) ;;
*) echo "Add it to PATH:  export PATH=\\"$BIN:\\$PATH\\"" ;;
esac
"""

WINDOWS_INSTALL = """@echo off
rem Install this Train toolchain: copies it to %TRAIN_HOME%\\toolchains\\selfhost
rem (default TRAIN_HOME %USERPROFILE%\\.train) and puts launchers in %TRAIN_HOME%\\bin.
setlocal
if "%TRAIN_HOME%"=="" set "TRAIN_HOME=%USERPROFILE%\\.train"
set "TOOLCHAIN=%TRAIN_HOME%\\toolchains\\selfhost"
if not exist "%~dp0bin\\train.exe" (
    echo install: bin\\train.exe not found beside this script 1>&2
    exit /b 2
)
if exist "%TOOLCHAIN%" rmdir /s /q "%TOOLCHAIN%"
mkdir "%TOOLCHAIN%" || exit /b 1
xcopy /e /i /q /y "%~dp0bin" "%TOOLCHAIN%\\bin" >nul || exit /b 1
xcopy /e /i /q /y "%~dp0lib" "%TOOLCHAIN%\\lib" >nul || exit /b 1
if not exist "%TRAIN_HOME%\\bin" mkdir "%TRAIN_HOME%\\bin"
copy /y "%~dp0launchers\\*.cmd" "%TRAIN_HOME%\\bin\\" >nul || exit /b 1
echo Installed Train in %TOOLCHAIN%
echo Add %TRAIN_HOME%\\bin to PATH to use it.
"""

if system == "windows":
    with open(os.path.join(stage, "install.cmd"), "w", encoding="ascii", newline="\r\n") as f:
        f.write(WINDOWS_INSTALL)
    os.makedirs(os.path.join(stage, "launchers"))
    for tool in tools + ["signal"]:
        target = "trainlsp" if tool == "signal" else tool
        with open(os.path.join(stage, "launchers", tool + ".cmd"), "w", encoding="ascii", newline="") as f:
            f.write(f'@echo off\r\n"%~dp0..\\toolchains\\selfhost\\bin\\{target}.exe" %*\r\n')
    how = "Run install.cmd, then add %TRAIN_HOME%\\bin (default %USERPROFILE%\\.train\\bin) to PATH."
    needs = ("Building programs needs clang: LLVM for Windows with the Visual Studio Build Tools, or llvm-mingw.\n"
             "The tools look at TRAIN_CLANG, then `clang` on PATH, then C:\\Program Files\\LLVM\\bin\\clang.exe.")
else:
    path = os.path.join(stage, "install.sh")
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(UNIX_INSTALL)
    os.chmod(path, 0o755)
    how = "Run ./install.sh, then add $TRAIN_HOME/bin (default ~/.train/bin) to PATH."
    if system == "linux":
        needs = ("Building programs needs clang (set TRAIN_CLANG to choose one). On Linux x86-64,\n"
                 "`train build --backend native` builds without clang.")
    else:
        needs = "Building programs needs Apple clang (the Xcode command line tools: xcode-select --install)."

with open(os.path.join(stage, "INSTALL.txt"), "w", encoding="utf-8") as f:
    f.write(f"Train {version} ({system}, {arch}): the toolchain written in Train\n\n"
            f"{how}\n\n{needs}\n\n"
            "Tools: train (projects), trainself (compiler), trainfmt, trainlint, trainlsp (language server;\n"
            "the `signal` launcher starts it). Railway (the standard library) is in lib/train/railway and the\n"
            "core library in lib/train/core; the tools find them next to bin/, so keep lib/ beside bin/.\n"
            "Point at other copies with --railway/--core or TRAIN_RAILWAY/TRAIN_CORE.\n\n"
            "Documentation: https://trainlang.xyz/docs/  Source: https://github.com/cachenetworks/Train\n")

if system == "windows":
    archive = stage + ".zip"
    with zipfile.ZipFile(archive, "w", zipfile.ZIP_DEFLATED) as z:
        for dirpath, _, files in os.walk(stage):
            for fn in sorted(files):
                path = os.path.join(dirpath, fn)
                z.write(path, os.path.relpath(path, "dist"))
else:
    for tool in tools:
        p = os.path.join(stage, "bin", tool)
        os.chmod(p, os.stat(p).st_mode | stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH)
    archive = stage + ".tar.gz"
    with tarfile.open(archive, "w:gz") as t:
        t.add(stage, arcname=name)
digest = hashlib.sha256(open(archive, "rb").read()).hexdigest()
with open(archive + ".sha256", "w") as f:
    f.write(f"{digest}  {os.path.basename(archive)}\n")
print(f"{archive}\nsha256 {digest}")
sys.exit(0)
