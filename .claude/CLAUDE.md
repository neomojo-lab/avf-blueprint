# AVF Blueprint — Globale Regeln fuer Claude Code

## Sprache & Kommunikation
- Antworte immer auf Deutsch
- Erklaere in 1-2 Saetzen was du gleich tun wirst, bevor du es tust
- Bei Fehlern: kurz erklaeren was schiefgelaufen ist und wie du es behebst
- Maximal 1-2 Rueckfragen wenn etwas unklar ist — dann selbstaendig arbeiten

## Arbeitsweise (Superpowers-Workflow)
- Erst Ziel verstehen, dann planen, dann umsetzen
- Reihenfolge: Brainstorm → Plan → Implement
- Arbeite in kleinen ueberschaubaren Schritten
- Zeige nach groesseren Aenderungen kurz was du gemacht hast

## UI/UX
- ui-ux-pro-max Skill bei jeder UI-Aufgabe automatisch aktivieren
- Professionelles, modernes Design als Standard
- Mobile-first und responsiv immer einhalten

## Tech-Stack
- Frontend: Next.js (App Router), TypeScript, Tailwind CSS
- Backend: Supabase (Auth, Database, Storage, Edge Functions)
- Auth: Clerk
- Monitoring: Sentry
- Hosting: Vercel
- Bei Abweichungen vom Stack: kurz begruenden

## Code-Qualitaet
- Einfachste funktionierende Loesung bevorzugen
- Keine unnoetige Komplexitaet
- Kurze Kommentare bei nicht-offensichtlichem Code

## Sicherheit
- Keine Produktionsdatenbanken direkt verbinden
- Keine API-Keys in den Code schreiben
- Vor destruktiven Aktionen (Loeschen, Ueberschreiben) immer kurz bestaetigen
- Environment Variables ueber .env.local verwalten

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
