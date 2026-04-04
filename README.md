# PadelHub 🎾

**All-in-one community platform voor padel clubs en spelers**

Gebouwd voor **Soltó Padel Club** (Hasselt, België) · Demo ingelogd als **Gerben Branders (P400)**

---

## Schermen

| Scherm | Beschrijving |
|--------|-------------|
| 🏠 **Feed** | Club social feed met posts, wedstrijduitslagen en aankondigingen |
| 🎾 **Matchmaking** | Vind spelers op jouw niveau, maak een match aan of meld je aan |
| 🏆 **Ranglijst** | Clubklassement per niveau (Dames / P400 / P500 / P700) met podium |
| 📅 **Events** | Toernooien, trainingen en clinics — aanmelden direct in de app |
| 👤 **Profiel** | Jouw stats, ranking, matchgeschiedenis en badges |

---

## Technische stack

| Component | Technologie |
|-----------|-------------|
| Framework | Flutter 3.x (Dart) |
| Routing | go_router ^14.2.0 |
| Datumopmaak | intl ^0.19.0 |
| Data | Mock data — geen backend vereist |
| Design system | Material Design 3 |
| Primaire kleur | `Color(0xFF2D6A4F)` (Soltó padel groen) |

---

## Vereisten

- [Flutter SDK](https://flutter.dev/docs/get-started/install) >= 3.2.0
- Dart SDK >= 3.2.0 (meegeleverd met Flutter)
- Android Studio of VS Code met Flutter/Dart plugin
- Een verbonden apparaat of emulator

Controleer je installatie:
```bash
flutter doctor
```

---

## Installatie & starten

```bash
# 1. Navigeer naar het project
cd ~/Documents/padelapp

# 2. Dependencies installeren
flutter pub get

# 3. App starten (kies je platform)
flutter run                   # Standaard beschikbaar apparaat
flutter run -d chrome         # Web browser
flutter run -d ios            # iOS simulator (macOS vereist)
flutter run -d android        # Android emulator
flutter run -d macos          # macOS desktop app
```

---

## Projectstructuur

```
padelapp/
├── lib/
│   ├── main.dart                   # Entry point, theme, NavigationBar
│   ├── models/
│   │   └── models.dart             # Alle data models (AppUser, Post, Speler, ...)
│   ├── data/
│   │   ├── mock_data.dart          # Mock data: feed, ranglijst, events, matchmaking
│   │   └── solto_data.dart         # Echte Soltó spelers (bron: federatie)
│   └── screens/
│       ├── home_screen.dart        # Clubfeed + bericht plaatsen
│       ├── matchmaking_screen.dart # Open matches + spelers zoeken
│       ├── ranglijst_screen.dart   # Ranglijst per categorie met podium
│       ├── events_screen.dart      # Evenementen met filter + aanmelden
│       └── profiel_screen.dart     # Gebruikersprofiel + statistieken
├── pubspec.yaml
├── README.md
└── VOLGENDE_STAPPEN.md             # Roadmap voor toekomstige ontwikkeling
```

---

## Demo-gebruiker aanpassen

De app draait als **Gerben Branders (P400, Soltó)**. Om dit aan te passen, bewerk je `lib/data/mock_data.dart`:

```dart
final AppUser huidigeProfiel = AppUser(
  id: 'user_001',
  naam: 'Branders Gerben',
  club: 'Soltó',
  ranking: 'P400',
  rankingPunten: 412,
  initialen: 'GB',
  gewonnen: 3,
  verloren: 7,
  gespeeld: 10,
  stad: 'Hasselt',
  badges: [...],
);
```

---

## Spelerdata

De ranglijsten bevatten echte spelersdata van Soltó:

- **P400 Heren**: top 10 van 29 geregistreerde spelers
- **P500 Heren**: top 8 van 20 geregistreerde spelers
- **P700 Heren**: top 6 van 12 geregistreerde spelers
- **Dames**: top 8 van 50 geregistreerde speelsters

De volledige dataset staat in `lib/data/solto_data.dart`.
Ranglijsten zijn gesorteerd op punten (hoog → laag).

---

## Build voor productie

```bash
# Android APK
flutter build apk --release

# Android App Bundle (voor Google Play Store)
flutter build appbundle --release

# iOS (macOS + Xcode vereist)
flutter build ipa --release

# Web
flutter build web --release
```

---

## Toekomstige ontwikkeling

Zie `VOLGENDE_STAPPEN.md` voor de volledige roadmap: backend integratie, authenticatie, reserveringssysteem, push notificaties en meer.

---

*Gebouwd met Flutter & veel ❤️ voor padel — Soltó Padel Club, Hasselt*
