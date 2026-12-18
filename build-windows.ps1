param([int]$Jobs = 4, [switch]$SkipTests)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
if (-not (Get-Command cmake.exe -ErrorAction SilentlyContinue)) {
    throw 'CMake not found. Install Visual Studio 2022 C++ workload and CMake, reopen PowerShell.'
}
$vcpkg = if ($env:VCPKG_ROOT) { $env:VCPKG_ROOT } else { Join-Path $HOME 'vcpkg' }
$toolchain = Join-Path $vcpkg 'scripts\buildsystems\vcpkg.cmake'
if (-not (Test-Path $toolchain)) {
    throw "vcpkg not found at $toolchain. Install vcpkg and set VCPKG_ROOT. See WINDOWS_BUILD_RU.md"
}
$extra = @()
cmake -S . -B build-windows -G 'Visual Studio 17 2022' -A x64 `
  "-DCMAKE_TOOLCHAIN_FILE=$toolchain" -DVCPKG_TARGET_TRIPLET=x64-windows-static `
  -DSLOPPY_PROTO_SHARED=OFF @extra
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
cmake --build build-windows --config Release --parallel $Jobs
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
$binary = Join-Path $PSScriptRoot 'build-windows\Release\sloppy.exe'
if (-not (Test-Path $binary)) { throw "Build succeeded but binary missing: $binary" }
Write-Host "[OK] $binary" -ForegroundColor Green
