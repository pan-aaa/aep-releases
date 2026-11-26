@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0launch.ps1" -NoPause %*
set "toolExit=%errorlevel%"
if not "%toolExit%"=="0" pause
exit /b %toolExit%
