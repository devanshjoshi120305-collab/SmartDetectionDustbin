@echo off
REM 🚀 Smart Dustbin - GitHub Push Launcher
REM Double-click this file to push your project to GitHub

echo.
echo ============================================
echo Smart Dustbin - GitHub Push Launcher
echo ============================================
echo.

REM Check if PowerShell is available
powershell -Command "Write-Host 'Checking system...' -ForegroundColor Yellow" >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo Error: PowerShell is required but not found!
    pause
    exit /b 1
)

REM Check if Git is installed
powershell -Command "git --version" >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo.
    echo ERROR: Git is not installed!
    echo.
    echo Please install Git for Windows:
    echo https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)

REM Run the PowerShell script
echo.
echo Starting GitHub push script...
echo.
powershell -ExecutionPolicy Bypass -File "%~dp0push-to-github.ps1"

if %ERRORLEVEL% neq 0 (
    echo.
    echo Push completed with errors. See above for details.
    pause
    exit /b 1
) else (
    echo.
    echo Setup complete!
    pause
    exit /b 0
)
