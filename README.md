# AVF Blueprint

Repository-Template fuer die Autonomous Venture Factory. Alles was du brauchst, um mit Claude Code neue Produkte zu bauen.

## Voraussetzungen

- **Node.js** (v18+) — [nodejs.org](https://nodejs.org)
- **Claude Code** — `npm install -g @anthropic-ai/claude-code`
- **GitHub Account** mit konfiguriertem Token oder Login (`gh auth login`)
- **Accounts** bei: Supabase, Vercel, Sentry, Cloudflare (optional)

## Installation in 3 Schritten

```bash
# 1. Repository klonen
git clone https://github.com/DEIN-USERNAME/avf-blueprint.git
cd avf-blueprint

# 2. Setup ausfuehren
./setup.sh

# 3. Fertig — pruefe ob alles funktioniert
claude mcp list
```

Das Setup-Script installiert automatisch:
- Git HTTPS-Config (kein SSH noetig)
- Claude Code Plugins: Superpowers, Claude Mem, UI/UX Pro Max
- MCP Server: Vercel, Supabase, Sentry, Cloudflare, GitHub, Stripe
  - **GitHub MCP:** Issues, PRs, Branches direkt aus Claude Code verwalten
  - **Stripe MCP:** Payments, Subscriptions, Kunden direkt verwalten
  - **Firecrawl MCP:** Websites scrapen, analysieren und in strukturierte Daten umwandeln (eigener API-Key erforderlich: firecrawl.dev)
- Globale CLAUDE.md Regeln

## Neues Produkt starten

```bash
# Template kopieren
cp -r templates/new-product mein-produkt
cd mein-produkt

# CLAUDE.md anpassen — Platzhalter ausfuellen
# Dann Claude Code starten
claude
```

Sage Claude z.B.:
> "Erstelle eine Next.js App mit Tailwind und Supabase Auth. Landing Page zuerst."

## Projektstruktur

```
avf-blueprint/
├── setup.sh                          # Einmaliges Setup-Script
├── .claude/
│   └── CLAUDE.md                     # Globale Regeln fuer Claude Code
├── templates/
│   └── new-product/
│       └── .claude/
│           └── CLAUDE.md             # Template fuer neue Produkte
└── README.md                         # Diese Datei
```

## Was bewirkt die CLAUDE.md?

Die `.claude/CLAUDE.md` steuert wie Claude Code arbeitet:

| Ebene | Datei | Wirkung |
|-------|-------|---------|
| Global | `~/.claude/CLAUDE.md` | Gilt fuer alle Projekte (Sprache, Workflow, Sicherheit) |
| Projekt | `projekt/.claude/CLAUDE.md` | Gilt nur fuer dieses Projekt (Stack, Prioritaeten, Regeln) |

**Projekt-Regeln ueberschreiben globale Regeln.** So kannst du pro Produkt eigene Anpassungen machen.

### Anpassen

1. **Globale Regeln aendern:** Editiere `~/.claude/CLAUDE.md`
2. **Projekt-Regeln aendern:** Editiere `.claude/CLAUDE.md` im jeweiligen Projekt
3. **Neue Regel hinzufuegen:** Einfach eine neue Zeile unter der passenden Sektion

## Wichtige Regeln

### Deployment
- **NIEMALS lokale Builds ausfuehren** (npm run build, next build, etc.)
- Deployment ausschliesslich ueber Vercel — entweder via `git push` oder Vercel MCP
- Lokale Entwicklung nur mit: `npm run dev`
- Bei Build-Fehlern: Vercel-Logs pruefen, nicht lokal debuggen
- **Grund:** Lokale Build-Umgebungen weichen von Vercel ab und verursachen unnoetige Fehler

## Tipps

- **Wochenend-Sprint:** Das Template priorisiert Website → Pricing → Payment
- **Sicherheit:** Supabase ist nur fuer Development konfiguriert — Produktion separat einrichten
- **Plugins pruefen:** `claude mcp list` zeigt alle aktiven Plugins und Server
