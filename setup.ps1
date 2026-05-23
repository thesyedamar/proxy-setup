# ============================================
#   Claude Code Router - Team Setup Script
#   Windows PowerShell Version
# ============================================

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Claude Code Router - Team Setup      " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Check Node.js
Write-Host "Checking Node.js..." -ForegroundColor Yellow
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "ERROR: Node.js not found. Install from https://nodejs.org then run this script again." -ForegroundColor Red
    exit 1
}
Write-Host "OK - Node.js $(node -v)" -ForegroundColor Green

# Step 2: Install Claude Code Router
Write-Host "Installing Claude Code Router..." -ForegroundColor Yellow
npm install -g @musistudio/claude-code-router
Write-Host "OK - Installed!" -ForegroundColor Green

# Step 3: Ask for OpenRouter API Key
Write-Host ""
Write-Host "Enter your OpenRouter API Key (from https://openrouter.ai):" -ForegroundColor Yellow
$OR_KEY = Read-Host "API Key"

if ([string]::IsNullOrWhiteSpace($OR_KEY)) {
    Write-Host "ERROR: No API key entered. Exiting." -ForegroundColor Red
    exit 1
}

# Step 4: Write config file
Write-Host "Writing config..." -ForegroundColor Yellow
$configDir = "$env:USERPROFILE\.claude-code-router"
New-Item -ItemType Directory -Force -Path $configDir | Out-Null

$config = "{
  `"Providers`": [
    {
      `"name`": `"openrouter`",
      `"api_base_url`": `"https://openrouter.ai/api/v1/chat/completions`",
      `"api_key`": `"$OR_KEY`",
      `"models`": [
        `"deepseek/deepseek-chat-v3-0324`",
        `"google/gemini-2.5-pro`",
        `"anthropic/claude-sonnet-4-5`"
      ],
      `"transformer`": { `"use`": [`"openrouter`"] }
    }
  ],
  `"Router`": {
    `"default`": `"openrouter,deepseek/deepseek-chat-v3-0324`",
    `"background`": `"openrouter,deepseek/deepseek-chat-v3-0324`",
    `"think`": `"openrouter,google/gemini-2.5-pro`"
  }
}"

$config | Out-File -FilePath "$configDir\config.json" -Encoding utf8
Write-Host "OK - Config saved!" -ForegroundColor Green

# Step 5: Set environment variables permanently
Write-Host "Connecting Claude Code to proxy..." -ForegroundColor Yellow
[System.Environment]::SetEnvironmentVariable("ANTHROPIC_BASE_URL", "http://127.0.0.1:3456", "User")
[System.Environment]::SetEnvironmentVariable("ANTHROPIC_API_KEY", $OR_KEY, "User")
Write-Host "OK - Proxy connected!" -ForegroundColor Green

# Step 6: Start the proxy in background
Write-Host "Starting proxy..." -ForegroundColor Yellow
Start-Process -FilePath "powershell" -ArgumentList "-WindowStyle Hidden -Command ccr start" -WindowStyle Hidden
Write-Host "OK - Proxy is running in background!" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Setup Complete!                      " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Close this window and open a new" -ForegroundColor Yellow
Write-Host "PowerShell, then just type: claude" -ForegroundColor Yellow
Write-Host ""
