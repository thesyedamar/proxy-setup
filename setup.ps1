# ============================================
#   Claude Code Router - Team Setup Script
#   Windows PowerShell Version
#   By: SNK Software House
# ============================================

Write-Host ""
Write-Host "╔══════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Claude Code Router - Team Setup 🚀     ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# ── Step 1: Check Node.js ──────────────────────
Write-Host "📦 Checking Node.js..." -ForegroundColor Yellow
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Node.js not found. Please install it from https://nodejs.org" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Node.js found: $(node -v)" -ForegroundColor Green

# ── Step 2: Check npm ─────────────────────────
Write-Host "📦 Checking npm..." -ForegroundColor Yellow
if (-not (Get-Command npm -ErrorAction SilentlyContinue)) {
    Write-Host "❌ npm not found. Please install Node.js from https://nodejs.org" -ForegroundColor Red
    exit 1
}
Write-Host "✅ npm found: $(npm -v)" -ForegroundColor Green

# ── Step 3: Install Claude Code Router ────────
Write-Host ""
Write-Host "⬇️  Installing Claude Code Router globally..." -ForegroundColor Yellow
npm install -g @musistudio/claude-code-router
Write-Host "✅ Claude Code Router installed!" -ForegroundColor Green

# ── Step 4: Ask for OpenRouter API Key ────────
Write-Host ""
Write-Host "🔑 Enter your OpenRouter API Key:" -ForegroundColor Yellow
Write-Host "   (Get one free at https://openrouter.ai)" -ForegroundColor Gray
$OR_KEY = Read-Host "   API Key"

if ([string]::IsNullOrWhiteSpace($OR_KEY)) {
    Write-Host "❌ No API key entered. Exiting." -ForegroundColor Red
    exit 1
}

# ── Step 5: Create config folder & file ───────
Write-Host ""
Write-Host "⚙️  Writing config..." -ForegroundColor Yellow

$configDir = "$env:USERPROFILE\.claude-code-router"
New-Item -ItemType Directory -Force -Path $configDir | Out-Null

$config = @"
{
  "Providers": [
    {
      "name": "openrouter",
      "api_base_url": "https://openrouter.ai/api/v1/chat/completions",
      "api_key": "$OR_KEY",
      "models": [
        "deepseek/deepseek-chat-v3-0324",
        "google/gemini-2.5-pro",
        "anthropic/claude-sonnet-4-5"
      ],
      "transformer": { "use": ["openrouter"] }
    }
  ],
  "Router": {
    "default": "openrouter,deepseek/deepseek-chat-v3-0324",
    "background": "openrouter,deepseek/deepseek-chat-v3-0324",
    "think": "openrouter,google/gemini-2.5-pro"
  }
}
"@

$config | Out-File -FilePath "$configDir\config.json" -Encoding utf8
Write-Host "✅ Config written!" -ForegroundColor Green

# ── Step 6: Start the router ──────────────────
Write-Host ""
Write-Host "🚀 Starting Claude Code Router..." -ForegroundColor Yellow
ccr start
Write-Host "✅ Router is running!" -ForegroundColor Green

# ── Done ──────────────────────────────────────
Write-Host ""
Write-Host "╔══════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║         ✅ Setup Complete!               ║" -ForegroundColor Cyan
Write-Host "╠══════════════════════════════════════════╣" -ForegroundColor Cyan
Write-Host "║  Open Claude Code and start coding.     ║" -ForegroundColor Cyan
Write-Host "║                                          ║" -ForegroundColor Cyan
Write-Host "║  Useful commands:                        ║" -ForegroundColor Cyan
Write-Host "║   ccr start   -> start the proxy        ║" -ForegroundColor Cyan
Write-Host "║   ccr stop    -> stop the proxy         ║" -ForegroundColor Cyan
Write-Host "║   ccr status  -> check if running       ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""