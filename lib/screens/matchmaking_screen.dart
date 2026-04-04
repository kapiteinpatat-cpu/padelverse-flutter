// ============================================================
// PadelVerse — Matchmaking scherm
// ============================================================

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

class MatchmakingScreen extends StatefulWidget {
  const MatchmakingScreen({super.key});

  @override
  State<MatchmakingScreen> createState() => _MatchmakingScreenState();
}

class _MatchmakingScreenState extends State<MatchmakingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _geselecteerdNiveau = 'Alle';

  final List<String> _niveaus = ['Alle', 'P200', 'P400', 'P500', 'P700', 'P1000'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Speler> get _gefilterdSpelers {
    if (_geselecteerdNiveau == 'Alle') return beschikbareSpelers;
    return beschikbareSpelers
        .where((s) => s.ranking == _geselecteerdNiveau)
        .toList();
  }

  List<OpenMatch> get _gefilterdMatches {
    if (_geselecteerdNiveau == 'Alle') return openMatches;
    return openMatches
        .where((m) => m.niveau == _geselecteerdNiveau)
        .toList();
  }

  Color _rankingKleur(String ranking) {
    switch (ranking) {
      case 'P200':
        return const Color(0xFF78909C);
      case 'P400':
        return const Color(0xFF2D6A4F);
      case 'P500':
        return const Color(0xFF1565C0);
      case 'P700':
        return const Color(0xFF6A1B9A);
      case 'P1000':
        return const Color(0xFFB71C1C);
      default:
        return const Color(0xFF2D6A4F);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: cs.primary,
        title: const Text(
          'Matchmaking',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(icon: Icon(Icons.sports_tennis), text: 'Open Matches'),
            Tab(icon: Icon(Icons.people), text: 'Spelers'),
          ],
        ),
      ),
      body: Column(
        children: [
          // ---- Niveaufilter ----
          Container(
            color: cs.surface,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: _niveaus.map((niveau) {
                  final isActief = _geselecteerdNiveau == niveau;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(niveau),
                      selected: isActief,
                      onSelected: (_) {
                        setState(() => _geselecteerdNiveau = niveau);
                      },
                      selectedColor: cs.primary,
                      labelStyle: TextStyle(
                        color: isActief ? Colors.white : cs.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                      checkmarkColor: Colors.white,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // ---- Tabs ----
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _OpenMatchesTab(
                  matches: _gefilterdMatches,
                  rankingKleur: _rankingKleur,
                  onAanmelden: (match) {
                    setState(() {
                      final index = openMatches.indexWhere((m) => m.id == match.id);
                      if (index != -1) {
                        final m = openMatches[index];
                        // Toggle aanmelding
                        openMatches[index] = OpenMatch(
                          id: m.id,
                          organisatorNaam: m.organisatorNaam,
                          organisatorInitialen: m.organisatorInitialen,
                          niveau: m.niveau,
                          locatie: m.locatie,
                          datum: m.datum,
                          maxSpelers: m.maxSpelers,
                          aangemeld: m.isAangemeld
                              ? m.aangemeld - 1
                              : m.aangemeld + 1,
                          isAangemeld: !m.isAangemeld,
                        );
                      }
                    });
                  },
                ),
                _SpelersTab(
                  spelers: _gefilterdSpelers,
                  rankingKleur: _rankingKleur,
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _toonMatchAanmakenDialog(context),
        backgroundColor: cs.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Match aanmaken'),
      ),
    );
  }

  void _toonMatchAanmakenDialog(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    String geselecteerdNiveau = 'P400';
    String locatie = 'Padel One Antwerpen — Baan 1';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Nieuwe Match',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Niveau', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: ['P200', 'P400', 'P500', 'P700', 'P1000']
                    .map((n) => ChoiceChip(
                          label: Text(n),
                          selected: geselecteerdNiveau == n,
                          onSelected: (_) =>
                              setModalState(() => geselecteerdNiveau = n),
                          selectedColor: cs.primary,
                          labelStyle: TextStyle(
                            color: geselecteerdNiveau == n
                                ? Colors.white
                                : cs.onSurface,
                          ),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 16),
              Text('Locatie', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: locatie,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: [
                  'Padel One Antwerpen — Baan 1',
                  'Padel One Antwerpen — Baan 2',
                  'Brussels Padel Club — Baan 1',
                  'Brussels Padel Club — Baan 2',
                ]
                    .map((l) =>
                        DropdownMenuItem(value: l, child: Text(l)))
                    .toList(),
                onChanged: (val) =>
                    setModalState(() => locatie = val ?? locatie),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    setState(() {
                      openMatches.insert(
                        0,
                        OpenMatch(
                          id: 'match_new_${DateTime.now().millisecondsSinceEpoch}',
                          organisatorNaam: 'Gerben Branders',
                          organisatorInitialen: 'GB',
                          niveau: geselecteerdNiveau,
                          locatie: locatie,
                          datum: DateTime.now().add(const Duration(days: 3)),
                          maxSpelers: 4,
                          aangemeld: 1,
                          isAangemeld: true,
                        ),
                      );
                    });
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Match aangemaakt! ($geselecteerdNiveau · $locatie)'),
                        backgroundColor: cs.primary,
                      ),
                    );
                  },
                  icon: const Icon(Icons.check),
                  label: const Text('Match aanmaken'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---- Open Matches tab ----
class _OpenMatchesTab extends StatelessWidget {
  final List<OpenMatch> matches;
  final Color Function(String) rankingKleur;
  final void Function(OpenMatch) onAanmelden;

  const _OpenMatchesTab({
    required this.matches,
    required this.rankingKleur,
    required this.onAanmelden,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    if (matches.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.sports_tennis, size: 64, color: cs.outlineVariant),
            const SizedBox(height: 16),
            Text(
              'Geen open matches gevonden',
              style: TextStyle(color: cs.onSurfaceVariant),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final match = matches[index];
        final vol = match.aangemeld >= match.maxSpelers;
        final datumStr =
            DateFormat('EEE d MMM · HH:mm', 'nl').format(match.datum);

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: match.isAangemeld
                  ? cs.primary.withAlpha(120)
                  : cs.outlineVariant.withAlpha(100),
              width: match.isAangemeld ? 2 : 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor:
                          rankingKleur(match.niveau).withAlpha(30),
                      child: Text(
                        match.organisatorInitialen,
                        style: TextStyle(
                          color: rankingKleur(match.niveau),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            match.organisatorNaam,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'organiseert een match',
                            style: TextStyle(
                              color: cs.onSurfaceVariant,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: rankingKleur(match.niveau).withAlpha(25),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        match.niveau,
                        style: TextStyle(
                          color: rankingKleur(match.niveau),
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Info
                _InfoRij(
                    icoon: Icons.calendar_today, tekst: datumStr),
                const SizedBox(height: 4),
                _InfoRij(icoon: Icons.location_on, tekst: match.locatie),
                const SizedBox(height: 12),

                // Voortgang & knop
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${match.aangemeld}/${match.maxSpelers} spelers',
                            style: const TextStyle(fontSize: 13),
                          ),
                          const SizedBox(height: 4),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: match.aangemeld / match.maxSpelers,
                              backgroundColor: cs.outlineVariant.withAlpha(60),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                vol ? Colors.orange : cs.primary,
                              ),
                              minHeight: 6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    FilledButton(
                      onPressed: vol && !match.isAangemeld
                          ? null
                          : () => onAanmelden(match),
                      style: match.isAangemeld
                          ? FilledButton.styleFrom(
                              backgroundColor: cs.primaryContainer,
                              foregroundColor: cs.primary,
                            )
                          : null,
                      child: Text(
                        vol && !match.isAangemeld
                            ? 'Vol'
                            : match.isAangemeld
                                ? 'Aangemeld ✓'
                                : 'Aanmelden',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ---- Spelers tab ----
class _SpelersTab extends StatelessWidget {
  final List<Speler> spelers;
  final Color Function(String) rankingKleur;

  const _SpelersTab({required this.spelers, required this.rankingKleur});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    if (spelers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.people_outline, size: 64, color: cs.outlineVariant),
            const SizedBox(height: 16),
            Text('Geen spelers gevonden',
                style: TextStyle(color: cs.onSurfaceVariant)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: spelers.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final speler = spelers[index];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: cs.outlineVariant.withAlpha(100)),
          ),
          child: Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor:
                        rankingKleur(speler.ranking).withAlpha(30),
                    child: Text(
                      speler.initialen,
                      style: TextStyle(
                        color: rankingKleur(speler.ranking),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: speler.beschikbaar
                            ? Colors.green
                            : Colors.grey,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: cs.surface, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      speler.naam,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                            color: rankingKleur(speler.ranking)
                                .withAlpha(25),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            speler.ranking,
                            style: TextStyle(
                              color: rankingKleur(speler.ranking),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          speler.club,
                          style: TextStyle(
                            color: cs.onSurfaceVariant,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    if (speler.tijdvoorkeur != null)
                      Text(
                        '🕐 ${speler.tijdvoorkeur}',
                        style: TextStyle(
                          color: cs.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              ),
              OutlinedButton(
                onPressed: speler.beschikbaar
                    ? () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                                Text('Uitnodiging verstuurd naar ${speler.naam}!'),
                            backgroundColor: rankingKleur(speler.ranking),
                          ),
                        );
                      }
                    : null,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 4),
                ),
                child: Text(
                    speler.beschikbaar ? 'Uitnodigen' : 'Bezet'),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ---- Info rij helper ----
class _InfoRij extends StatelessWidget {
  final IconData icoon;
  final String tekst;

  const _InfoRij({required this.icoon, required this.tekst});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icoon, size: 14, color: cs.onSurfaceVariant),
        const SizedBox(width: 6),
        Text(
          tekst,
          style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
        ),
      ],
    );
  }
}
