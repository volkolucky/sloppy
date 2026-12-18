@echo off
setlocal
cd /d "%~dp0"
echo This launcher temporarily changes hosts (with UAC approval) and starts the local SDK proxy.
start "Sloppy Lite Browser" powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\open-lite-browser.ps1"
where py >nul 2>nul
if %ERRORLEVEL%==0 (
  py -3 tools\windows_launcher.py --routing --manage-hosts
) else (
  python tools\windows_launcher.py --routing --manage-hosts
)
if errorlevel 1 pause
