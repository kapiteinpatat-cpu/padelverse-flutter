// ============================================================
// PadelVerse — VervangerService
// Matcht uitgevallen speler met beschikbare vervangers op niveau.
// ============================================================
import '../models/models.dart';
import '../data/mock_data.dart';

class VervangerService {
  /// Alle actieve (niet-vervulde) aanvragen, gesorteerd op urgentie.
  static List<VervangerAanvraag> get actieveAanvragen =>
      _aanvragen
          .where((a) => !a.isVervuld)
          .toList()
        ..sort((a, b) =>
            a.minutenTotWedstrijd().compareTo(b.minutenTotWedstrijd()));

  /// Geeft beschikbare spelers op hetzelfde of aangrenzend niveau.
  static List<Speler> zoekVervangers(String niveau) {
    final niveaus = ['P200', 'P400', 'P500', 'P700', 'P1000'];
    final idx = niveaus.indexOf(niveau);
    final toegestaan = {
      niveau,
      if (idx > 0) niveaus[idx - 1],
      if (idx < niveaus.length - 1) niveaus[idx + 1],
    };
    return beschikbareSpelers
        .where((s) => s.beschikbaar && toegestaan.contains(s.ranking))
        .toList();
  }

  /// Meldt een speler als uitgevallen en maakt een VervangerAanvraag aan.
  static VervangerAanvraag meldUitval({
    required GeboekteWedstrijd wedstrijd,
    required String uitgevallenSpeler,
  }) {
    final aanvraag = VervangerAanvraag(
      id: 'va_${DateTime.now().millisecondsSinceEpoch}',
      wedstrijd: wedstrijd,
      uitgevallenSpeler: uitgevallenSpeler,
      aanvraagTijd: DateTime.now(),
    );
    _aanvragen.insert(0, aanvraag);
    return aanvraag;
  }

  /// Accepteert een vervangingsaanvraag namens een speler.
  static void accepteerVervanger({
    required String aanvraagId,
    required String vervangerNaam,
  }) {
    final idx = _aanvragen.indexWhere((a) => a.id == aanvraagId);
    if (idx != -1) {
      _aanvragen[idx].isVervuld = true;
      _aanvragen[idx].vervangerNaam = vervangerNaam;
    }
  }
}

// In-memory aanvragen (worden gevuld via mock + meldUitval)
final List<VervangerAanvraag> _aanvragen = _mockAanvragen();

List<VervangerAanvraag> _mockAanvragen() => [
  VervangerAanvraag(
    id: 'va_001',
    wedstrijd: GeboekteWedstrijd(
      id: 'w_001',
      locatie: 'SOLTO Padel Club — Baan 3',
      datum: DateTime.now().add(const Duration(minutes: 55)),
      niveau: 'P400',
      spelersNamen: ['Gerben B.', 'Thomas V.', 'Lars D.'],
    ),
    uitgevallenSpeler: 'Pieter M.',
    aanvraagTijd: DateTime.now().subtract(const Duration(minutes: 5)),
    isVervuld: false,
  ),
  VervangerAanvraag(
    id: 'va_002',
    wedstrijd: GeboekteWedstrijd(
      id: 'w_002',
      locatie: 'Padel One Antwerpen — Baan 1',
      datum: DateTime.now().add(const Duration(hours: 3, minutes: 20)),
      niveau: 'P500',
      spelersNamen: ['Sander K.', 'Bram V.', 'Jonas H.'],
    ),
    uitgevallenSpeler: 'Lotte S.',
    aanvraagTijd: DateTime.now().subtract(const Duration(minutes: 18)),
    isVervuld: false,
  ),
  VervangerAanvraag(
    id: 'va_003',
    wedstrijd: GeboekteWedstrijd(
      id: 'w_003',
      locatie: 'Brussels Padel Club — Baan 2',
      datum: DateTime.now().add(const Duration(hours: 1, minutes: 30)),
      niveau: 'P700',
      spelersNamen: ['Kevin R.', 'Daan M.', 'Axel T.'],
    ),
    uitgevallenSpeler: 'Nico V.',
    aanvraagTijd: DateTime.now().subtract(const Duration(minutes: 2)),
    isVervuld: false,
  ),
];
