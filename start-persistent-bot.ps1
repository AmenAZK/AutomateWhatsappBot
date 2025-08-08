# Persistent WhatsApp Bot Auto-Start Script
# This script will keep the bot running permanently and restart it if it crashes

Write-Host "🤖 Persistent WhatsApp Bot Auto-Start Script" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Green
Write-Host ""

# Get the directory where this script is located
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Create logs directory if it doesn't exist
$logsDir = Join-Path $scriptPath "logs"
if (!(Test-Path $logsDir)) {
    New-Item -ItemType Directory -Path $logsDir | Out-Null
}

# Log file for this script
$scriptLogFile = Join-Path $logsDir "startup.log"

function Write-Log {
    param($Message, $Level = "INFO")
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logMessage = "[$timestamp] [$Level] $Message"
    Write-Host $logMessage
    Add-Content -Path $scriptLogFile -Value $logMessage
}

Write-Log "🚀 Starting Persistent WhatsApp Bot Manager" "INFO"
Write-Log "📁 Working directory: $scriptPath" "INFO"

# Check if Node.js is installed
try {
    $nodeVersion = node --version
    Write-Log "✅ Node.js version: $nodeVersion" "SUCCESS"
} catch {
    Write-Log "❌ Node.js not found. Please install Node.js first." "ERROR"
    Write-Host "Download from: https://nodejs.org/" -ForegroundColor Yellow
    pause
    exit 1
}

# Check if dependencies are installed
if (!(Test-Path "node_modules")) {
    Write-Log "📦 Installing dependencies..." "INFO"
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Log "❌ Failed to install dependencies" "ERROR"
        pause
        exit 1
    }
    Write-Log "✅ Dependencies installed successfully" "SUCCESS"
}

# Function to start the persistent bot
function Start-PersistentBot {
    Write-Log "🚀 Starting Persistent WhatsApp Bot..." "INFO"
    Write-Log "📱 Scan the QR code when it appears (only needed once)" "INFO"
    Write-Log "💾 After scanning, your session will be saved permanently" "INFO"
    Write-Log "Press Ctrl+C to stop the bot completely" "WARN"
    Write-Host ""
    
    try {
        # Start the persistent bot
        node persistent-bot.js
        return $LASTEXITCODE
    }
    catch {
        Write-Log "❌ Bot crashed or was stopped: $($_.Exception.Message)" "ERROR"
        return 1
    }
}

# Kill any existing bot processes
$existingProcesses = Get-Process -Name "node" -ErrorAction SilentlyContinue
if ($existingProcesses.Count -gt 0) {
    Write-Log "🛑 Found existing Node.js processes, stopping them..." "WARN"
    $existingProcesses | Stop-Process -Force
    Start-Sleep -Seconds 2
}

# Main loop
$restartCount = 0
$maxRestarts = 50  # Allow many restarts for persistent operation

while ($restartCount -lt $maxRestarts) {
    Write-Log "🔄 Bot restart attempt: $($restartCount + 1)/$maxRestarts" "INFO"
    
    $exitCode = Start-PersistentBot
    
    if ($exitCode -eq 0) {
        Write-Log "✅ Bot stopped normally" "SUCCESS"
        break
    } else {
        $restartCount++
        Write-Log "❌ Bot crashed with exit code: $exitCode" "ERROR"
        
        if ($restartCount -lt $maxRestarts) {
            $delay = [Math]::Min(5000 * $restartCount, 30000)  # Exponential backoff, max 30s
            Write-Log "🔄 Restarting in $($delay/1000) seconds..." "INFO"
            Start-Sleep -Seconds ($delay / 1000)
        } else {
            Write-Log "❌ Max restart attempts reached. Please check the logs and restart manually." "ERROR"
            Write-Host ""
            Write-Host "📋 Troubleshooting tips:" -ForegroundColor Yellow
            Write-Host "1. Check the bot.log file for detailed error messages" -ForegroundColor Yellow
            Write-Host "2. Make sure your internet connection is stable" -ForegroundColor Yellow
            Write-Host "3. Try deleting the .wwebjs_auth folder and re-authenticating" -ForegroundColor Yellow
            Write-Host "4. Restart this script manually" -ForegroundColor Yellow
        }
    }
}

Write-Log "👋 Persistent Bot Manager stopped" "INFO"
Write-Host ""
Write-Host "Press any key to exit..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
