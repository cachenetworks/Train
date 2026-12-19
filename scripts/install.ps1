# Install Train from this source tree (Windows).
#
#   powershell -ExecutionPolicy Bypass -File scripts\install.ps1 [-ModifyPath]
#
# Builds release binaries, installs them as a Junction toolchain under
# $env:TRAIN_HOME (default ~\.train), and puts train, trainc, signal and
# junction launchers in $env:TRAIN_HOME\bin. With -ModifyPath, that directory
# is added to the user PATH; otherwise the command to do so is printed.
param([switch]$ModifyPath)
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
if (-not $env:TRAIN_HOME) { $env:TRAIN_HOME = Join-Path $HOME '.train' }
$bin = Join-Path $env:TRAIN_HOME 'bin'

if (-not (Get-Command cargo -ErrorAction SilentlyContinue)) {
    Write-Error 'cargo not found; install Rust 1.97+ from https://rustup.rs'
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

Write-Host "Installed Train in $env:TRAIN_HOME"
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
