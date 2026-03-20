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

## Projekt-spezifische Regeln
<!-- Hier eigene Regeln ergaenzen, z.B.: -->
<!-- - Alle API-Routen muessen rate-limited sein -->
<!-- - Bilder immer ueber Supabase Storage -->
<!-- - Keine externen Analytics ausser Sentry -->
