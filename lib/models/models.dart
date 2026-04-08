// ============================================================
// PadelVerse — Data models
// ============================================================

class AppUser {
  final String id;
  final String naam;
  final String club;
  final String ranking; // e.g. "P400"
  final int rankingPunten;
  final String initialen;
  final int gewonnen;
  final int verloren;
  final int gespeeld;
  final List<String> badges;
  final String? stad;

  const AppUser({
    required this.id,
    required this.naam,
    required this.club,
    required this.ranking,
    required this.rankingPunten,
    required this.initialen,
    required this.gewonnen,
    required this.verloren,
    required this.gespeeld,
    required this.badges,
    this.stad,
  });
}

// ---- Feed Post ----
class Post {
  final String id;
  final String auteurNaam;
  final String auteurInitialen;
  final String auteurRanking;
  final String inhoud;
  final DateTime tijdstip;
  int likes;
  bool isLiked;
  final PostType type;
  final WedstrijdResultaat? wedstrijd;

  Post({
    required this.id,
    required this.auteurNaam,
    required this.auteurInitialen,
    required this.auteurRanking,
    required this.inhoud,
    required this.tijdstip,
    required this.likes,
    required this.isLiked,
    required this.type,
    this.wedstrijd,
  });
}

enum PostType { bericht, wedstrijd, training }

class WedstrijdResultaat {
  final String team1Speler1;
  final String team1Speler2;
  final String team2Speler1;
  final String team2Speler2;
  final String score; // e.g. "6-4, 7-5"
  final bool team1Gewonnen;

  const WedstrijdResultaat({
    required this.team1Speler1,
    required this.team1Speler2,
    required this.team2Speler1,
    required this.team2Speler2,
    required this.score,
    required this.team1Gewonnen,
  });
}

// ---- Matchmaking ----
class Speler {
  final String id;
  final String naam;
  final String initialen;
  final String club;
  final String ranking;
  final bool beschikbaar;
  final String? tijdvoorkeur;

  const Speler({
    required this.id,
    required this.naam,
    required this.initialen,
    required this.club,
    required this.ranking,
    required this.beschikbaar,
    this.tijdvoorkeur,
  });
}

class OpenMatch {
  final String id;
  final String organisatorNaam;
  final String organisatorInitialen;
  final String niveau;
  final String locatie;
  final DateTime datum;
  final int maxSpelers;
  final int aangemeld;
  final bool isAangemeld;

  const OpenMatch({
    required this.id,
    required this.organisatorNaam,
    required this.organisatorInitialen,
    required this.niveau,
    required this.locatie,
    required this.datum,
    required this.maxSpelers,
    required this.aangemeld,
    required this.isAangemeld,
  });
}

// ---- Ranglijst ----
class RanglijstSpeler {
  final int positie;
  final String naam;
  final String initialen;
  final String club;
  final String ranking;
  final int punten;
  final int gespeeld;
  final int gewonnen;
  final bool isHuidigeGebruiker;

  const RanglijstSpeler({
    required this.positie,
    required this.naam,
    required this.initialen,
    required this.club,
    required this.ranking,
    required this.punten,
    required this.gespeeld,
    required this.gewonnen,
    required this.isHuidigeGebruiker,
  });
}

// ---- Events ----
class Evenement {
  final String id;
  final String titel;
  final EvenementType type;
  final String locatie;
  final String niveau;
  final DateTime datum;
  final int maxDeelnemers;
  final int aangemeld;
  final String beschrijving;
  final bool isAangemeld;
  final String? prijs;

  const Evenement({
    required this.id,
    required this.titel,
    required this.type,
    required this.locatie,
    required this.niveau,
    required this.datum,
    required this.maxDeelnemers,
    required this.aangemeld,
    required this.beschrijving,
    required this.isAangemeld,
    this.prijs,
  });
}

enum EvenementType { toernooi, training, clinic, social }

// ---- Match Geschiedenis (voor profiel) ----
class MatchGeschiedenis {
  final DateTime datum;
  final String tegenstander1;
  final String tegenstander2;
  final String score;
  final bool gewonnen;
  final String niveau;

  const MatchGeschiedenis({
    required this.datum,
    required this.tegenstander1,
    required this.tegenstander2,
    required this.score,
    required this.gewonnen,
    required this.niveau,
  });
}

// ---- Vervanger feature ----
class GeboekteWedstrijd {
  final String id;
  final String locatie;
  final DateTime datum;
  final String niveau;
  final List<String> spelersNamen; // max 4

  const GeboekteWedstrijd({
    required this.id,
    required this.locatie,
    required this.datum,
    required this.niveau,
    required this.spelersNamen,
  });
}

class VervangerAanvraag {
  final String id;
  final GeboekteWedstrijd wedstrijd;
  final String uitgevallenSpeler;
  final DateTime aanvraagTijd;
  bool isVervuld;
  String? vervangerNaam;

  VervangerAanvraag({
    required this.id,
    required this.wedstrijd,
    required this.uitgevallenSpeler,
    required this.aanvraagTijd,
    this.isVervuld = false,
    this.vervangerNaam,
  });

  /// Minuten tot de wedstrijd begint
  int minutenTotWedstrijd() =>
      wedstrijd.datum.difference(DateTime.now()).inMinutes;

  bool get isUrgent => minutenTotWedstrijd() < 120;
}
