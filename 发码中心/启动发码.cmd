@echo off
chcp 65001 >nul
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0程序\launch.ps1" -NoPause %*
set "toolExit=%errorlevel%"
if not "%toolExit%"=="0" pause
exit /b %toolExit%
