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
