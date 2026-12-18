@echo off
setlocal
cd /d "%~dp0"
chcp 65001 >nul
set "BIN="
if exist "build-windows\Release\sloppy.exe" set "BIN=build-windows\Release\sloppy.exe"
if not defined BIN if exist "build-windows\sloppy.exe" set "BIN=build-windows\sloppy.exe"
if not defined BIN if exist "build-win\sloppy.exe" set "BIN=build-win\sloppy.exe"
if not defined BIN if exist "build-win\Release\sloppy.exe" set "BIN=build-win\Release\sloppy.exe"
if not defined BIN if exist "sloppy.exe" set "BIN=sloppy.exe"
if not defined BIN (
  echo [ERROR] sloppy.exe not found. Run build-windows.cmd first.
  pause
  exit /b 1
)
start "Sloppy Lite Browser" powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\open-lite-browser.ps1"
echo [SLOPPY] Running %BIN% (server only, without client DNS routing)
"%BIN%"
set "RESULT=%ERRORLEVEL%"
if not "%RESULT%"=="0" pause
exit /b %RESULT%
