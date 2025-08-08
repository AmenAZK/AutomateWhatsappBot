@echo off
echo 🤖 Starting Persistent WhatsApp Bot...
echo.
echo This bot will:
echo ✅ Save your session after QR code scan
echo ✅ Work permanently without re-authentication
echo ✅ Auto-restart if it crashes
echo ✅ Keep running in the background
echo.

REM Check if PowerShell is available
powershell -Command "Get-Host" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ PowerShell is not available on this system.
    echo Please install PowerShell or use the regular start-bot.bat
    pause
    exit /b 1
)

REM Set execution policy for this session and run the persistent bot
powershell -ExecutionPolicy Bypass -File "start-persistent-bot.ps1"

echo.
echo 👋 Bot stopped. Press any key to exit...
pause >nul
