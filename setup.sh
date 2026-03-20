#!/bin/bash
# =============================================================================
# AVF Blueprint — Setup Script
# Installiert alle Tools und Plugins fuer den Autonomous Venture Factory Stack
# =============================================================================

set -e

# Farben fuer Output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()  { echo -e "${GREEN}[OK]${NC} $1"; }
warn()  { echo -e "${YELLOW}[!]${NC} $1"; }
error() { echo -e "${RED}[FEHLER]${NC} $1"; exit 1; }

echo ""
echo "========================================="
echo "  AVF Blueprint — Setup"
echo "========================================="
echo ""

# -----------------------------------------------------------------------------
# 1. Voraussetzungen pruefen
# -----------------------------------------------------------------------------
echo "--- Voraussetzungen pruefen ---"

command -v node >/dev/null 2>&1 || error "Node.js ist nicht installiert. Bitte zuerst installieren: https://nodejs.org"
info "Node.js $(node -v) gefunden"

command -v npm >/dev/null 2>&1 || error "npm ist nicht installiert."
info "npm $(npm -v) gefunden"

command -v git >/dev/null 2>&1 || error "Git ist nicht installiert."
info "Git $(git -v | cut -d' ' -f3) gefunden"

command -v claude >/dev/null 2>&1 || warn "Claude Code CLI nicht gefunden. Installiere mit: npm install -g @anthropic-ai/claude-code"
if command -v claude >/dev/null 2>&1; then
    info "Claude Code CLI gefunden"
fi

echo ""

# -----------------------------------------------------------------------------
# 2. Git Config — HTTPS statt SSH
# -----------------------------------------------------------------------------
echo "--- Git Config ---"

git config --global url."https://github.com/".insteadOf "git@github.com:"
info "Git: HTTPS statt SSH konfiguriert"

git config --global url."https://github.com/".insteadOf "ssh://git@github.com/"
info "Git: SSH-URLs werden automatisch zu HTTPS umgeschrieben"

echo ""

# -----------------------------------------------------------------------------
# 3. Claude Code Plugins installieren
# -----------------------------------------------------------------------------
echo "--- Claude Code Plugins ---"

# Superpowers Plugin
if claude mcp add-from-claude-app superpowers 2>/dev/null; then
    info "Plugin: Superpowers installiert"
else
    warn "Plugin: Superpowers — manuell pruefen (claude mcp add-from-claude-app superpowers)"
fi

# Claude Mem Plugin
if claude mcp add-from-claude-app claude-mem 2>/dev/null; then
    info "Plugin: Claude Mem installiert"
else
    warn "Plugin: Claude Mem — manuell pruefen (claude mcp add-from-claude-app claude-mem)"
fi

# UI/UX Pro Max Plugin
if claude mcp add-from-claude-app ui-ux-pro-max 2>/dev/null; then
    info "Plugin: UI/UX Pro Max installiert"
else
    warn "Plugin: UI/UX Pro Max — manuell pruefen (claude mcp add-from-claude-app ui-ux-pro-max)"
fi

echo ""

# -----------------------------------------------------------------------------
# 4. MCP Server konfigurieren
# -----------------------------------------------------------------------------
echo "--- MCP Server ---"

# Vercel
if claude mcp add vercel -- npx -y vercel-mcp@latest 2>/dev/null; then
    info "MCP Server: Vercel konfiguriert"
else
    warn "MCP Server: Vercel — manuell pruefen"
fi

# Supabase
if claude mcp add supabase -- npx -y supabase-mcp-server@latest 2>/dev/null; then
    info "MCP Server: Supabase konfiguriert"
else
    warn "MCP Server: Supabase — manuell pruefen"
fi

# Sentry
if claude mcp add sentry -- npx -y @sentry/mcp-server@latest 2>/dev/null; then
    info "MCP Server: Sentry konfiguriert"
else
    warn "MCP Server: Sentry — manuell pruefen"
fi

# Cloudflare
if claude mcp add cloudflare -- npx -y @cloudflare/mcp-server-cloudflare@latest 2>/dev/null; then
    info "MCP Server: Cloudflare konfiguriert"
else
    warn "MCP Server: Cloudflare — manuell pruefen"
fi

# GitHub
if claude mcp add --transport http --scope user github https://api.githubcopilot.com/mcp/ 2>/dev/null; then
    info "MCP Server: GitHub konfiguriert"
else
    warn "MCP Server: GitHub — manuell pruefen"
fi

# Stripe
if claude mcp add --transport http --scope user stripe https://mcp.stripe.com 2>/dev/null; then
    info "MCP Server: Stripe konfiguriert"
else
    warn "MCP Server: Stripe — manuell pruefen"
fi

# Firecrawl
if claude mcp add --transport http --scope user firecrawl https://mcp.firecrawl.dev 2>/dev/null; then
    info "MCP Server: Firecrawl konfiguriert"
else
    warn "MCP Server: Firecrawl — manuell pruefen"
fi
echo "⚠️  Bitte setze deinen Firecrawl API Key: export FIRECRAWL_API_KEY='dein-key-hier'"

echo ""

# -----------------------------------------------------------------------------
# 5. CLAUDE.md ins Home-Verzeichnis kopieren
# -----------------------------------------------------------------------------
echo "--- CLAUDE.md ---"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE_CLAUDE_MD="$SCRIPT_DIR/.claude/CLAUDE.md"
TARGET_DIR="$HOME/.claude"
TARGET_CLAUDE_MD="$TARGET_DIR/CLAUDE.md"

if [ -f "$SOURCE_CLAUDE_MD" ]; then
    mkdir -p "$TARGET_DIR"

    if [ -f "$TARGET_CLAUDE_MD" ]; then
        warn "~/.claude/CLAUDE.md existiert bereits."
        read -p "  Ueberschreiben? (j/N): " answer
        if [[ "$answer" =~ ^[jJyY]$ ]]; then
            cp "$SOURCE_CLAUDE_MD" "$TARGET_CLAUDE_MD"
            info "CLAUDE.md nach ~/.claude/ kopiert (ueberschrieben)"
        else
            info "CLAUDE.md nicht ueberschrieben — bestehende Datei beibehalten"
        fi
    else
        cp "$SOURCE_CLAUDE_MD" "$TARGET_CLAUDE_MD"
        info "CLAUDE.md nach ~/.claude/ kopiert"
    fi
else
    warn "Keine .claude/CLAUDE.md im Repo gefunden — uebersprungen"
fi

echo ""
echo "========================================="
echo "  Setup abgeschlossen!"
echo "========================================="
echo ""
echo "Naechste Schritte:"
echo "  1. Starte ein neues Produkt:"
echo "     cp -r templates/new-product mein-produkt"
echo "  2. Oeffne das Projekt mit Claude Code:"
echo "     cd mein-produkt && claude"
echo ""
