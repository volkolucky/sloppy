@echo off
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0build-windows.ps1" %*
if errorlevel 1 (
  echo [ERROR] Windows build failed. See messages above.
  pause
  exit /b 1
)
echo [OK] Sloppy was built for Windows.
pause
