# Install Train from this source tree (Windows x86-64).
#
#   powershell -ExecutionPolicy Bypass -File scripts\install.ps1 [-ModifyPath]        # default: no Rust
#   powershell -ExecutionPolicy Bypass -File scripts\install.ps1 -Rust [-ModifyPath]  # the Rust toolchain
#
# Default (D-096): the Train-written toolchain, built from the LLVM IR seeds in
# selfhost\seed with clang and Python 3 only (scripts\trainself_bootstrap.py
# checks the fixed point first). No Rust toolchain is needed or used. It goes
# to $env:TRAIN_HOME\toolchains\selfhost (default TRAIN_HOME ~\.train): bin\
# holds train.exe, trainself.exe, trainfmt.exe, trainlint.exe, trainlsp.exe
# and the runtime IR (bin\rt); lib\train\ holds Railway and the core library.
# Launchers (.cmd) for those tools, and `signal` (= trainlsp, the name editors
# start), go in $env:TRAIN_HOME\bin.
#
# clang is $env:TRAIN_CLANG, else `clang` on PATH, else
# C:\Program Files\LLVM\bin\clang.exe. Two kinds work:
#   - LLVM for Windows (target x86_64-pc-windows-msvc). It links with the
#     Visual Studio libraries, so the Visual Studio Build Tools with the C++
#     workload must be installed too.
#   - llvm-mingw (target x86_64-w64-mingw32, UCRT), which is self-contained.
# The installed tools run the same clang to link the programs they build, so
# it must stay on PATH (or TRAIN_CLANG must stay set). The native back end
# (`--backend native`) writes Linux executables only and is not used here.
#
# -Rust: the previous installer: builds the Rust binaries with cargo, installs
# them as a Junction toolchain and puts train, trainc, signal and junction
# launchers in $env:TRAIN_HOME\bin.
#
# With -ModifyPath, $env:TRAIN_HOME\bin is added to the user PATH; otherwise
# the command to do so is printed.
param([switch]$ModifyPath, [switch]$Rust)
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
if (-not $env:TRAIN_HOME) { $env:TRAIN_HOME = Join-Path $HOME '.train' }
$bin = Join-Path $env:TRAIN_HOME 'bin'

function Fail([string]$message) {
    [Console]::Error.WriteLine("install: $message")
    exit 2
}

if ($Rust) {
    if (-not (Get-Command cargo -ErrorAction SilentlyContinue)) {
        Fail 'cargo not found; install Rust 1.97+ from https://rustup.rs'
    }

    Write-Host 'Building release binaries...'
    cargo build --release --locked -q -p train-cli -p locomotive -p train-lsp -p train-junction
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    New-Item -ItemType Directory -Force $bin | Out-Null
    Copy-Item target\release\junction.exe (Join-Path $bin 'junction.exe') -Force
    & (Join-Path $bin 'junction.exe') install target\release
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    foreach ($tool in 'train', 'trainc', 'signal') {
        $launcher = "@echo off`r`n`"%~dp0junction.exe`" run $tool %*`r`n"
        Set-Content -Path (Join-Path $bin "$tool.cmd") -Value $launcher -Encoding ascii -NoNewline
    }
    Write-Host "Installed Train (Rust) in $env:TRAIN_HOME"
} else {
    # Python 3: `python`, `python3` or the `py` launcher. A name that is only
    # the Microsoft Store alias does not run, so each candidate is tried.
    $python = $null
    foreach ($candidate in @(@('python'), @('python3'), @('py', '-3'))) {
        if (-not (Get-Command $candidate[0] -ErrorAction SilentlyContinue)) { continue }
        $rest = @($candidate | Select-Object -Skip 1) + @('-c', 'import sys; sys.exit(0 if sys.version_info >= (3, 6) else 1)')
        try { & $candidate[0] @rest *> $null } catch { continue }
        if ($LASTEXITCODE -eq 0) { $python = $candidate; break }
    }
    if (-not $python) { Fail 'Python 3 is required to run scripts\trainself_bootstrap.py (python, python3 or py on PATH)' }

    $defaultClang = 'C:\Program Files\LLVM\bin\clang.exe'
    if (-not $env:TRAIN_CLANG -and -not (Get-Command clang -ErrorAction SilentlyContinue) -and -not (Test-Path $defaultClang)) {
        [Console]::Error.WriteLine('install: clang not found (set TRAIN_CLANG); it builds the compiler from its LLVM IR seeds.')
        [Console]::Error.WriteLine('         Install LLVM for Windows (with the Visual Studio Build Tools) or llvm-mingw, or use -Rust.')
        exit 2
    }

    $toolchain = Join-Path $env:TRAIN_HOME 'toolchains\selfhost'
    $stage = Join-Path $env:TRAIN_HOME 'toolchains\.selfhost.partial'
    if (Test-Path $stage) { Remove-Item -Recurse -Force $stage }
    New-Item -ItemType Directory -Force (Join-Path $stage 'bin'), (Join-Path $stage 'lib\train') | Out-Null

    Write-Host 'Building the Train-written toolchain from the seeds (this takes several minutes)...'
    $rest = @($python | Select-Object -Skip 1) + @('scripts\trainself_bootstrap.py', '--install', (Join-Path $stage 'bin'))
    & $python[0] @rest
    if ($LASTEXITCODE -ne 0) {
        $status = $LASTEXITCODE
        Remove-Item -Recurse -Force $stage
        exit $status
    }
    # The tools find Railway and the core library in ..\lib\train.
    Move-Item (Join-Path $stage 'bin\railway') (Join-Path $stage 'lib\train\railway')
    Move-Item (Join-Path $stage 'bin\core') (Join-Path $stage 'lib\train\core')
    if (Test-Path $toolchain) { Remove-Item -Recurse -Force $toolchain }
    Move-Item $stage $toolchain

    New-Item -ItemType Directory -Force $bin | Out-Null
    # The executables are linked with a 256 MiB stack (the compilers recurse
    # deeply on large programs), so the launchers only pass the arguments on.
    foreach ($tool in 'train', 'trainself', 'trainfmt', 'trainlint', 'trainlsp', 'signal') {
        $target = $tool
        if ($tool -eq 'signal') { $target = 'trainlsp' }
        $launcher = "@echo off`r`n`"%~dp0..\toolchains\selfhost\bin\$target.exe`" %*`r`n"
        Set-Content -Path (Join-Path $bin "$tool.cmd") -Value $launcher -Encoding ascii -NoNewline
    }
    # A `trainc` or `junction` launcher from a -Rust install is left in place.
    Write-Host "Installed the Train-written toolchain in $toolchain"
}

$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (($userPath -split ';') -notcontains $bin) {
    if ($ModifyPath) {
        [Environment]::SetEnvironmentVariable('Path', "$userPath;$bin", 'User')
        Write-Host "Added $bin to your user PATH (open a new terminal)."
    } else {
        Write-Host "Add it to PATH (or rerun with -ModifyPath):"
        Write-Host "  [Environment]::SetEnvironmentVariable('Path', [Environment]::GetEnvironmentVariable('Path', 'User') + ';$bin', 'User')"
    }
}
