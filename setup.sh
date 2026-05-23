#!/bin/bash

# ============================================
#   Claude Code Router - Team Setup Script
#   By: SNK Software House
#   Run: bash setup.sh
# ============================================

set -e  # stop if any error happens

echo ""
echo "╔══════════════════════════════════════════╗"
echo "║   Claude Code Router - Team Setup 🚀     ║"
echo "╚══════════════════════════════════════════╝"
echo ""

# ── Step 1: Check Node.js ──────────────────────
echo "📦 Checking Node.js..."
if ! command -v node &> /dev/null; then
  echo "❌ Node.js not found. Please install Node.js first:"
  echo "   https://nodejs.org"
  exit 1
fi
echo "✅ Node.js found: $(node -v)"

# ── Step 2: Check npm ─────────────────────────
echo "📦 Checking npm..."
if ! command -v npm &> /dev/null; then
  echo "❌ npm not found. Please install npm."
  exit 1
fi
echo "✅ npm found: $(npm -v)"

# ── Step 3: Install Claude Code Router ────────
echo ""
echo "⬇️  Installing Claude Code Router globally..."
npm install -g @musistudio/claude-code-router
echo "✅ Claude Code Router installed!"

# ── Step 4: Ask for OpenRouter API Key ────────
echo ""
echo "🔑 Enter your OpenRouter API Key:"
echo "   (Get one free at https://openrouter.ai)"
read -p "   API Key: " OR_KEY

if [ -z "$OR_KEY" ]; then
  echo "❌ No API key entered. Exiting."
  exit 1
fi

# ── Step 5: Create config folder & file ───────
echo ""
echo "⚙️  Writing config..."
mkdir -p ~/.claude-code-router

cat > ~/.claude-code-router/config.json << EOF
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
EOF
echo "✅ Config written!"

# ── Step 6: Add to shell (auto-activate) ──────
echo ""
echo "🔧 Adding auto-activation to your shell..."

SHELL_RC=""
if [ -f "$HOME/.zshrc" ]; then
  SHELL_RC="$HOME/.zshrc"
elif [ -f "$HOME/.bashrc" ]; then
  SHELL_RC="$HOME/.bashrc"
fi

if [ -n "$SHELL_RC" ]; then
  # avoid duplicate entries
  if ! grep -q "ccr activate" "$SHELL_RC"; then
    echo '' >> "$SHELL_RC"
    echo '# Claude Code Router - auto activate' >> "$SHELL_RC"
    echo 'eval "$(ccr activate)"' >> "$SHELL_RC"
    echo "✅ Added to $SHELL_RC"
  else
    echo "✅ Already in $SHELL_RC — skipping."
  fi
else
  echo "⚠️  Could not find .zshrc or .bashrc — add manually:"
  echo '   eval "$(ccr activate)"'
fi

# ── Step 7: Start the router ──────────────────
echo ""
echo "🚀 Starting Claude Code Router..."
ccr start
echo "✅ Router is running!"

# ── Done ──────────────────────────────────────
echo ""
echo "╔══════════════════════════════════════════╗"
echo "║         ✅ Setup Complete!               ║"
echo "╠══════════════════════════════════════════╣"
echo "║  Open Claude Code and start coding.     ║"
echo "║                                          ║"
echo "║  Useful commands:                        ║"
echo "║   ccr start   → start the proxy         ║"
echo "║   ccr stop    → stop the proxy          ║"
echo "║   ccr status  → check if running        ║"
echo "╚══════════════════════════════════════════╝"
echo ""