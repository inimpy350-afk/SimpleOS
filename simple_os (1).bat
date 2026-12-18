@echo off
setlocal
title SimpleOS

if not exist "%~dp0SimpleOS.ps1" (
    echo SimpleOS.ps1 was not found beside this batch file.
    pause
    exit /b 1
)

powershell.exe -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0SimpleOS.ps1"
if errorlevel 1 (
    echo.
    echo SimpleOS could not start. Check that Windows PowerShell is available.
    pause
)
