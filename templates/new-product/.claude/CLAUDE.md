# [PROJEKTNAME] — Claude Code Regeln

## Projekt-Info
- **Name:** [PROJEKTNAME]
- **Zweck:** [Was macht dieses Produkt? Fuer wen?]
- **Stack-Abweichungen:** [Falls abweichend vom Standard-Stack, hier dokumentieren]
- **Geschuetzte Bereiche:** [Dateien/Ordner die Claude nicht aendern soll, z.B. /lib/legacy]

## Umgebung
- Supabase nur fuer Entwicklung nutzen (nicht direkt auf Produktion zugreifen)
- Alle Secrets ueber .env.local — niemals hardcoden
- Branch-Strategie: main = Produktion, dev = Entwicklung

## Wochenend-Prioritaet
Wenn wenig Zeit ist, fokussiere in dieser Reihenfolge:
1. **Website** — Landing Page muss stehen und ueberzeugend sein
2. **Pricing** — Preismodell klar definiert und sichtbar
3. **Payment** — Stripe/Checkout funktioniert end-to-end

## Deployment-Regeln
- NIEMALS lokale Builds ausfuehren (npm run build, next build, etc.)
- Deployment ausschliesslich ueber Vercel — entweder via git push oder Vercel MCP
- Lokale Entwicklung nur mit: npm run dev
- Bei Build-Fehlern: Vercel-Logs pruefen, nicht lokal debuggen
- Grund: Lokale Build-Umgebungen weichen von Vercel ab und verursachen unnoetige Fehler

## Sprint-System
- Beim Start jeder neuen Session automatisch fragen: "Arbeiten wir an einem laufenden Sprint oder starten wir einen neuen?"
- Bei neuem Sprint: SPRINT.md im Projektordner erstellen mit Ziel, Aufgaben und Startdatum
- Waehrend des Sprints: Fortschritt automatisch in SPRINT.md aktualisieren
- Bei "Sprint abschliessen": Zusammenfassung in SPRINT.md, Entscheidungen in DECISIONS.md, offene Punkte in naechsten Sprint uebertragen
- Yimeng-Aufgaben immer in YIMENG.md festhalten — klar, kurz, ohne Fachjargon
- Sprintlaenge ist flexibel — kein festes Zeitfenster

## Projekt-spezifische Regeln
<!-- Hier eigene Regeln ergaenzen, z.B.: -->
<!-- - Alle API-Routen muessen rate-limited sein -->
<!-- - Bilder immer ueber Supabase Storage -->
<!-- - Keine externen Analytics ausser Sentry -->
