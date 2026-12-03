#!/usr/bin/env pwsh
# Build the Windows installer for the host architecture.
#
# Usage (from the repository root):
#   script/build_windows.ps1 [-Version VERSION] [-BuildNumber N]
#                            [-Output DIR] [-Arch x64]
#
# VERSION defaults to the pubspec version; the build number defaults to the
# pubspec build number (1 when absent). fastforge, Flutter and Inno Setup 6
# must be installed: devenv.nix cannot provide them on Linux, so this script
# only runs on Windows, and .github/workflows/windows.yml installs the pinned
# fastforge release on the runner.
#
# The artifact is flattened to
# DIR/mnemorium-ui-VERSION-windows-ARCH-setup.exe, verified by installing and
# uninstalling it silently, and written next to a sha256sum file.

[CmdletBinding()]
param(
    [string]$Version,
    [string]$BuildNumber,
    [string]$Output = "dist",
    [ValidateSet("x64", "arm64")]
    [string]$Arch = "x64"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$appName = "mnemorium-ui"
$appBinary = "mnemorium-ui.exe"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = (Resolve-Path (Join-Path $scriptDir "..")).Path
Set-Location $repoRoot

# Only x64 is built for now: an arm64 installer needs a windows-11-arm runner
# and FLUTTER_HOST_ARCH=arm64, and fastforge would otherwise fall back to x64.
if ($Arch -ne "x64") {
    throw "unsupported architecture: $Arch (only x64 is built for now)"
}

function Get-PubspecVersion {
    $line = Select-String -Path (Join-Path $repoRoot "pubspec.yaml") -Pattern '^version:\s*(.+?)\s*$' |
        Select-Object -First 1
    if (-not $line) {
        throw "pubspec.yaml has no version line"
    }
    return $line.Matches[0].Groups[1].Value
}

# Reads the machine type from a PE file: 0x8664 is x64, 0xAA64 is arm64.
function Get-PeMachine([string]$Path) {
    $stream = [System.IO.File]::OpenRead($Path)
    try {
        $reader = New-Object System.IO.BinaryReader($stream)
        $stream.Position = 0x3c
        $peOffset = $reader.ReadInt32()
        $stream.Position = $peOffset
        if ($reader.ReadUInt32() -ne 0x00004550) {
            throw "$Path is not a PE file"
        }
        return $reader.ReadUInt16()
    }
    finally {
        $stream.Dispose()
    }
}

# The runner and the engine link the Visual C++ runtime dynamically, which a
# clean Windows install does not carry. fastforge installs an overlay from
# .fastforge/packaging/windows/shared/files, so the runtime is copied there for
# the duration of the build and removed afterwards; it is never committed.
function Find-MsvcRuntime {
    $vswhere = Join-Path ${env:ProgramFiles(x86)} "Microsoft Visual Studio\Installer\vswhere.exe"
    if (-not (Test-Path $vswhere)) {
        throw "vswhere.exe was not found; install Visual Studio with the C++ workload"
    }
    $vsPath = & $vswhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
    if (-not $vsPath) {
        throw "no Visual Studio installation with the C++ tools was found"
    }
    $crt = Get-ChildItem -Path (Join-Path $vsPath "VC\Redist\MSVC") -Directory |
        Sort-Object { [version]$_.Name } -Descending |
        ForEach-Object { Get-ChildItem -Path (Join-Path $_.FullName "x64") -Directory -Filter "Microsoft.VC*.CRT" -ErrorAction SilentlyContinue } |
        Select-Object -First 1
    if (-not $crt) {
        throw "the Visual C++ runtime was not found under $vsPath"
    }
    return Get-ChildItem -Path $crt.FullName -File -Filter "*.dll"
}

if (-not $Version) {
    $Version = Get-PubspecVersion
}
if (-not $BuildNumber) {
    if ($Version -match '\+(?<build>[0-9]+)$') {
        $BuildNumber = $Matches["build"]
    }
    else {
        $pubspecVersion = Get-PubspecVersion
        if ($pubspecVersion -match '\+(?<build>[0-9]+)$') {
            $BuildNumber = $Matches["build"]
        }
        else {
            $BuildNumber = "1"
        }
    }
}
$Version = $Version -replace '^v', ''
$Version = ($Version -split '\+', 2)[0]

if ($Version -notmatch '^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?$') {
    throw "the version must be X.Y.Z, got '$Version'"
}
if ($BuildNumber -notmatch '^[0-9]+$') {
    throw "the build number must be numeric, got '$BuildNumber'"
}

foreach ($tool in @("flutter", "fastforge")) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        throw "$tool is not on PATH"
    }
}

$iscc = $null
$candidates = @(
    (Join-Path "C:\Program Files (x86)\Inno Setup 6" "ISCC.exe"),
    (Join-Path "C:\Program Files\Inno Setup 6" "ISCC.exe")
)
if ($env:INNO_SETUP_PATH) {
    $candidates = @((Join-Path $env:INNO_SETUP_PATH "ISCC.exe")) + $candidates
}
foreach ($candidate in $candidates) {
    if (Test-Path $candidate) {
        $iscc = $candidate
        break
    }
}
if (-not $iscc) {
    $onPath = Get-Command "ISCC.exe" -ErrorAction SilentlyContinue
    if ($onPath) {
        $iscc = $onPath.Source
    }
}
if (-not $iscc) {
    throw "Inno Setup 6 (ISCC.exe) was not found; set INNO_SETUP_PATH or install it"
}
$env:INNO_SETUP_PATH = Split-Path -Parent $iscc
Write-Host "iscc=$iscc"

$outputPath = Join-Path $repoRoot $Output
New-Item -ItemType Directory -Force -Path $outputPath | Out-Null
Get-ChildItem -Path $outputPath -File -Force |
    Where-Object { $_.Name -like "*.exe" -or $_.Name -like "*.sha256" } |
    Remove-Item -Force
Get-ChildItem -Path $outputPath -Directory -Force | Remove-Item -Recurse -Force

& flutter pub get
if ($LASTEXITCODE -ne 0) {
    throw "flutter pub get failed"
}

$overlayDir = Join-Path $repoRoot ".fastforge\packaging\windows\shared\files"
New-Item -ItemType Directory -Force -Path $overlayDir | Out-Null
$exeOverlayDir = Join-Path $repoRoot ".fastforge\packaging\windows\exe\files"
New-Item -ItemType Directory -Force -Path $exeOverlayDir | Out-Null
$runtimeFiles = @(Find-MsvcRuntime)
if ($runtimeFiles.Count -eq 0) {
    throw "the Visual C++ runtime directory contains no DLLs"
}
$copiedOverlay = @()
try {
    foreach ($file in $runtimeFiles) {
        $destination = Join-Path $overlayDir $file.Name
        Copy-Item -Path $file.FullName -Destination $destination -Force
        $copiedOverlay += $destination
    }

    # Inno resolves LicenseFile against the rendered script's directory, which
    # fastforge writes under the build output, so the repository license is
    # staged instead of duplicating it in the tree.
    $license = Join-Path $exeOverlayDir "LICENSE"
    Copy-Item -Path (Join-Path $repoRoot "LICENSE") -Destination $license -Force
    $copiedOverlay += $license

    & fastforge package `
        --platform windows `
        --targets exe `
        --flutter-build-args "build-name=$Version,build-number=$BuildNumber" `
        --artifact-name "$appName-$Version-windows-$Arch-setup.exe" `
        --output $outputPath
    if ($LASTEXITCODE -ne 0) {
        throw "fastforge package failed"
    }
}
finally {
    foreach ($file in $copiedOverlay) {
        Remove-Item -Path $file -Force -ErrorAction SilentlyContinue
    }
}

$built = @(Get-ChildItem -Path $outputPath -Recurse -File -Filter "*.exe")
if ($built.Count -ne 1) {
    throw "expected exactly one installer under $outputPath, found $($built.Count)"
}
$artifact = Join-Path $outputPath "$appName-$Version-windows-$Arch-setup.exe"
if ($built[0].FullName -ne $artifact) {
    Move-Item -Path $built[0].FullName -Destination $artifact -Force
}
Get-ChildItem -Path $outputPath -Directory -Force | Remove-Item -Recurse -Force

$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("mnemorium-ui-verify-" + [Guid]::NewGuid().ToString("N"))
$installDir = Join-Path $tempRoot "app"
New-Item -ItemType Directory -Force -Path $installDir | Out-Null
try {
    $installer = Start-Process -FilePath $artifact `
        -ArgumentList @("/VERYSILENT", "/SUPPRESSMSGBOXES", "/NORESTART", "/SP-", "/DIR=`"$installDir`"") `
        -Wait -PassThru
    if ($installer.ExitCode -ne 0) {
        throw "the installer exited with $($installer.ExitCode)"
    }

    $appExe = Join-Path $installDir $appBinary
    if (-not (Test-Path $appExe)) {
        throw "the installer did not create $appBinary"
    }
    if (-not (Test-Path (Join-Path $installDir "data\icudtl.dat"))) {
        throw "the installer did not create the Flutter data directory"
    }

    $expectedMachine = @{ x64 = 0x8664; arm64 = 0xaa64 }[$Arch]
    $machine = Get-PeMachine $appExe
    if ($machine -ne $expectedMachine) {
        throw ("{0} is PE machine 0x{1:X4}, expected 0x{2:X4} for {3}" -f $appBinary, $machine, $expectedMachine, $Arch)
    }

    $uninstaller = Join-Path $installDir "unins000.exe"
    if (-not (Test-Path $uninstaller)) {
        throw "the installer did not create an uninstaller"
    }
    Start-Process -FilePath $uninstaller `
        -ArgumentList @("/VERYSILENT", "/SUPPRESSMSGBOXES", "/NORESTART") `
        -Wait | Out-Null

    # The uninstaller relaunches itself from the temp directory and returns
    # before the install directory is gone, so wait for it instead of assuming.
    $deadline = (Get-Date).AddSeconds(60)
    while ((Test-Path $installDir) -and (Get-Date) -lt $deadline) {
        Start-Sleep -Seconds 1
    }
    if (Test-Path $installDir) {
        $left = (Get-ChildItem -Path $installDir -Force | Select-Object -ExpandProperty Name) -join ", "
        throw "the uninstaller left $installDir behind: $left"
    }
}
finally {
    if (Test-Path $tempRoot) {
        Remove-Item -Path $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}

$hash = (Get-FileHash -Path $artifact -Algorithm SHA256).Hash.ToLowerInvariant()
$checksumPath = "$artifact.sha256"
# GNU sha256sum needs two spaces, lowercase hex and a line feed; the default
# Out-File on Windows writes CRLF.
[System.IO.File]::WriteAllText(
    $checksumPath,
    "$hash  $(Split-Path -Leaf $artifact)`n",
    (New-Object System.Text.UTF8Encoding($false))
)

$artifactRelative = "$Output/$appName-$Version-windows-$Arch-setup.exe"
Write-Host "artifact=$artifactRelative"
Write-Host "checksum=$artifactRelative.sha256"
if ($env:GITHUB_OUTPUT) {
    [System.IO.File]::AppendAllText(
        $env:GITHUB_OUTPUT,
        "artifact=$artifactRelative`nchecksum=$artifactRelative.sha256`n",
        (New-Object System.Text.UTF8Encoding($false))
    )
}
