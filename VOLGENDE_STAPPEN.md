# PadelHub — Volgende Stappen & Roadmap 🗺️

Dit document beschrijft de geplande uitbreidingen voor de PadelHub app, van hoge prioriteit naar langetermijnvisie.

---

## Fase 1 — Backend & Authenticatie

De huidige app werkt volledig met mock data. De eerste echte stap is een backend koppelen zodat data persistent wordt en meerdere gebruikers de app kunnen gebruiken.

**Authenticatie**
- Inlogscherm met e-mail/wachtwoord
- Google Sign-In integratie (via Firebase Auth)
- Wachtwoord herstellen
- Sessie-management (stay logged in)

**Backend keuze**
- Firebase (Firestore + Auth + Storage) is de snelste weg voor een MVP
- Alternatief: Supabase (open-source, PostgreSQL-based)
- API-first aanpak (Flutter app praat met REST of GraphQL API)

**Datamodellen migreren**
- `AppUser`, `Post`, `Speler`, `Evenement` omzetten naar Firestore collections
- Realtime updates via Firestore streams (feed, matchmaking)
- Offline cache voor ranglijst en events

---

## Fase 2 — Reserveringssysteem

Leden moeten banen kunnen reserveren zonder de receptie te bellen.

**Functionaliteiten**
- Baanbeschikbaarheid bekijken (kalender per baan)
- Reservering aanmaken (datum, tijd, baan, niveau)
- Reservering annuleren met termijnbeleid
- Bevestiging via e-mail of push notificatie
- Maximale reserveringen per week per lid instellen (clubregel)

**Integraties**
- Koppeling met bestaand planningssysteem van de club (indien aanwezig)
- iCal-export voor persoonlijke agenda

---

## Fase 3 — Push Notificaties

**Scenario's**
- Iemand reageert op jouw post of matcht met jou
- Een event vol raakt of er komen nieuwe plaatsen vrij
- Een open match in jouw niveau is aangemaakt
- Herinneringen vóór een event of reservering
- Clubnieuws/aankondigingen van de admin

**Technologie**
- Firebase Cloud Messaging (FCM) voor Android + iOS
- In-app notificatiecentrum (het bel-icoontje uitwerken)

---

## Fase 4 — Toernooibeheer

**Voor organisatoren**
- Toernooi aanmaken met formaat (round-robin, knock-out, americano)
- Inschrijvingen beheren en koppels indelen
- Wedstrijdschema automatisch genereren
- Scores live invoeren tijdens het toernooi

**Voor deelnemers**
- Jouw schema + tegenstanders bekijken
- Live scores volgen
- Eindstand en prijzen bekijken

---

## Fase 5 — Ranglijst & Statistieken

**Verbeterde ranglijst**
- Automatische puntenberekening na elke ingevoerde wedstrijd
- Historische grafieken (ranking over de tijd)
- Head-to-head statistieken tussen spelers
- Seizoensresetten met archief van vorige seizoenen

**Koppeling federatie**
- Automatische import van officiële Padel Belgium rankings via web scraping of API
- Verschil zichtbaar maken: clubranking vs. officiële ranking

---

## Fase 6 — Club Admin Paneel

Een webinterface (of extra scherm in de app) voor clubbeheerders:

- Leden beheren (toevoegen, verwijderen, rol toewijzen)
- Events aanmaken en beheren
- Baanschema beheren
- Push-berichten sturen naar alle leden of een subgroep
- Statistieken: actieve leden, meest gespeelde niveaus, bezettingsgraad banen
- Exporteren naar Excel/CSV

---

## Fase 7 — Social Features

**Volgen & notificaties**
- Andere spelers volgen (zie hun matches en posts eerst)
- Profiel publiek/privé instellen

**Messaging**
- Directe berichten tussen leden (DMs)
- Groepsgesprekken per match of event

**Wedstrijduitdagingen**
- Een speler uitdagen voor een officiële match
- Uitdaging accepteren/weigeren
- Score bevestiging door beide partijen

---

## Fase 8 — Meerdere Clubs

**Multi-club architectuur**
- Eén app, meerdere clubs (zoals een SaaS-model)
- Club kiezen bij registratie of via uitnodigingslink
- Inter-club toernooien en vriendschappelijke matches
- Nationale ranglijst op basis van alle clubs

---

## Technische verbeteringen (doorlopend)

- **State management**: migreren van lokale setState naar Riverpod of Bloc
- **Testing**: unit tests voor modellen, widget tests voor schermen
- **CI/CD**: automatisch builden en deployen via GitHub Actions + Codemagic
- **Accessibility**: screen reader support, voldoende kleurcontrast
- **Dark mode**: donker thema toevoegen naast het huidige lichte thema
- **Animaties**: subtiele micro-animaties bij like, aanmelden, etc.
- **Deep links**: directe links naar events of profielen (via go_router)
- **Onboarding**: eerste-keer-gebruik flow met uitleg van de schermen

---

## Prioriteitsvolgorde (samenvatting)

| Prioriteit | Fase | Geschatte doorlooptijd |
|-----------|------|------------------------|
| 🔴 Hoog | Fase 1: Backend + Auth | 4–6 weken |
| 🔴 Hoog | Fase 3: Push notificaties | 1–2 weken (na Fase 1) |
| 🟡 Middel | Fase 2: Reserveringen | 3–4 weken |
| 🟡 Middel | Fase 4: Toernooibeheer | 4–6 weken |
| 🟢 Later | Fase 5: Geavanceerde statistieken | 2–3 weken |
| 🟢 Later | Fase 6: Admin paneel | 3–4 weken |
| 🔵 Toekomst | Fase 7: Social features | 4–8 weken |
| 🔵 Toekomst | Fase 8: Multi-club platform | 8–12 weken |

---

*Laatste update: maart 2026 — PadelHub v1.0 (mock data fase)*
