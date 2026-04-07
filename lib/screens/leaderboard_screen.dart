// ============================================================
// PadelVerse — Leaderboard scherm
// ============================================================
import 'package:flutter/material.dart';
import '../data/speler_detail_data.dart';
import '../data/duos_data.dart';
import 'speler_detail_screen.dart';

const _kBg     = Color(0xFF001F3F);
const _kSurf   = Color(0xFF002855);
const _kCard   = Color(0xFF003366);
const _kAccent = Color(0xFFA6FF00);
const _kText   = Color(0xFFFFFFFF);
const _kSub    = Color(0xFF8090A4);
const _kBorder = Color(0xFF1A3A5C);

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});
  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  String _geslacht = 'M';
  int?   _minRanking;
  String _sorteer = 'winpct';
  int    _minWedstrijden = 0;
  final _zoekCtrl = TextEditingController();
  String _zoek = '';
  String _duoCat = 'M';
  String _duoSort = 'pct';

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);
    _zoekCtrl.addListener(() => setState(() => _zoek = _zoekCtrl.text.toLowerCase()));
  }

  @override
  void dispose() {
    _tab.dispose();
    _zoekCtrl.dispose();
    super.dispose();
  }

  List<SpelerDetail> get _gefilterd {
    var lijst = kSpelerDetails
      .where((s) => s.geslacht == _geslacht)
      .where((s) => _minRanking == null || s.ranking == _minRanking)
      .where((s) => s.gespeeld >= _minWedstrijden)
      .where((s) => _zoek.isEmpty || s.naam.toLowerCase().contains(_zoek))
      .toList();
    switch (_sorteer) {
      case 'winpct':
        lijst.sort((a,b) {
          final cmp = b.winPct.compareTo(a.winPct);
          return cmp != 0 ? cmp : b.wins.compareTo(a.wins);
        });
      case 'wins':
        lijst.sort((a,b) => b.wins.compareTo(a.wins));
      case 'gespeeld':
        lijst.sort((a,b) => b.gespeeld.compareTo(a.gespeeld));
      case 'ranking':
        lijst.sort((a,b) {
          if (a.ranking == 0 && b.ranking == 0) return a.naam.compareTo(b.naam);
          if (a.ranking == 0) return 1;
          if (b.ranking == 0) return -1;
          return a.ranking.compareTo(b.ranking);
        });
    }
    return lijst;
  }

  List<Duo> get _gefilterdeDuos {
    var lijst = kSoltoDuos.where((d) => d.cat == _duoCat).toList();
    switch (_duoSort) {
      case 'pct':
        lijst.sort((a,b) {
          final cmp = b.pct.compareTo(a.pct);
          return cmp != 0 ? cmp : b.wins.compareTo(a.wins);
        });
      case 'wins':
        lijst.sort((a,b) => b.wins.compareTo(a.wins));
      default:
        lijst.sort((a,b) => b.gespeeld.compareTo(a.gespeeld));
    }
    return lijst;
  }

  Color _rankingKleur(int r) {
    switch (r) {
      case 50:   return const Color(0xFF78909C);
      case 100:  return const Color(0xFF43A047);
      case 200:  return const Color(0xFF1E88E5);
      case 300:  return const Color(0xFF8E24AA);
      case 400:  return const Color(0xFFE53935);
      case 500:  return const Color(0xFFFF8F00);
      case 700:  return const Color(0xFFD81B60);
      case 1000: return const Color(0xFF6D4C41);
      default:   return _kSub;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        title: const Text('Ranglijst',
          style: TextStyle(color: _kText, fontWeight: FontWeight.bold, fontSize: 20)),
        bottom: TabBar(
          controller: _tab,
          indicatorColor: _kAccent,
          labelColor: _kAccent,
          unselectedLabelColor: _kSub,
          dividerColor: _kBorder,
          tabs: const [
            Tab(text: 'Heren'),
            Tab(text: 'Dames'),
            Tab(text: "Duo's"),
          ],
          onTap: (i) => setState(() {
            if (i == 0) _geslacht = 'M';
            if (i == 1) _geslacht = 'V';
          }),
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: [
          _SpelersTab(
            spelers: _gefilterd, sorteer: _sorteer,
            minWedstrijden: _minWedstrijden, minRanking: _minRanking,
            zoekCtrl: _zoekCtrl, rankingKleur: _rankingKleur,
            onSortChanged: (v) => setState(() => _sorteer = v),
            onMinWedstrijdenChanged: (v) => setState(() => _minWedstrijden = v),
            onMinRankingChanged: (v) => setState(() => _minRanking = v),
          ),
          _SpelersTab(
            spelers: _gefilterd, sorteer: _sorteer,
            minWedstrijden: _minWedstrijden, minRanking: _minRanking,
            zoekCtrl: _zoekCtrl, rankingKleur: _rankingKleur,
            onSortChanged: (v) => setState(() => _sorteer = v),
            onMinWedstrijdenChanged: (v) => setState(() => _minWedstrijden = v),
            onMinRankingChanged: (v) => setState(() => _minRanking = v),
          ),
          _DuosTab(
            duos: _gefilterdeDuos, cat: _duoCat, sort: _duoSort,
            rankingKleur: _rankingKleur,
            onCatChanged: (v) => setState(() => _duoCat = v),
            onSortChanged: (v) => setState(() => _duoSort = v),
          ),
        ],
      ),
    );
  }
}

class _SpelersTab extends StatelessWidget {
  final List<SpelerDetail> spelers;
  final String sorteer;
  final int minWedstrijden;
  final int? minRanking;
  final TextEditingController zoekCtrl;
  final Color Function(int) rankingKleur;
  final void Function(String) onSortChanged;
  final void Function(int) onMinWedstrijdenChanged;
  final void Function(int?) onMinRankingChanged;

  const _SpelersTab({
    required this.spelers, required this.sorteer,
    required this.minWedstrijden, required this.minRanking,
    required this.zoekCtrl, required this.rankingKleur,
    required this.onSortChanged, required this.onMinWedstrijdenChanged,
    required this.onMinRankingChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _FilterBar(
          sorteer: sorteer, minWedstrijden: minWedstrijden, minRanking: minRanking,
          zoekCtrl: zoekCtrl, onSortChanged: onSortChanged,
          onMinWedstrijdenChanged: onMinWedstrijdenChanged,
          onMinRankingChanged: onMinRankingChanged,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('${spelers.length} spelers',
              style: const TextStyle(color: _kSub, fontSize: 12)),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            itemCount: spelers.length,
            itemBuilder: (ctx, i) => _SpelerKaart(
              speler: spelers[i], positie: i + 1,
              rankKleur: rankingKleur(spelers[i].ranking),
            ),
          ),
        ),
      ],
    );
  }
}

class _FilterBar extends StatelessWidget {
  final String sorteer;
  final int minWedstrijden;
  final int? minRanking;
  final TextEditingController zoekCtrl;
  final void Function(String) onSortChanged;
  final void Function(int) onMinWedstrijdenChanged;
  final void Function(int?) onMinRankingChanged;

  const _FilterBar({
    required this.sorteer, required this.minWedstrijden, required this.minRanking,
    required this.zoekCtrl, required this.onSortChanged,
    required this.onMinWedstrijdenChanged, required this.onMinRankingChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _kSurf,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: zoekCtrl,
            style: const TextStyle(color: _kText, fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Zoek speler...',
              hintStyle: const TextStyle(color: _kSub),
              prefixIcon: const Icon(Icons.search, color: _kSub, size: 20),
              suffixIcon: zoekCtrl.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear, color: _kSub, size: 18),
                    onPressed: () => zoekCtrl.clear())
                : null,
              filled: true, fillColor: _kCard,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _ChipGroep(
                  label: 'Sorteer:',
                  opties: const {
                    'winpct': 'Winrate', 'wins': 'Wins',
                    'gespeeld': 'Matchen', 'ranking': 'Ranking'
                  },
                  geselecteerd: sorteer,
                  onSelect: onSortChanged,
                ),
                const SizedBox(width: 12),
                _ChipGroep(
                  label: 'Min:',
                  opties: const {'0': 'Alle', '3': '3+', '5': '5+', '10': '10+'},
                  geselecteerd: minWedstrijden.toString(),
                  onSelect: (v) => onMinWedstrijdenChanged(int.parse(v)),
                ),
                const SizedBox(width: 12),
                _ChipGroep(
                  label: 'Niveau:',
                  opties: const {
                    '': 'Alle', '100': 'P100', '200': 'P200',
                    '300': 'P300', '400': 'P400', '500': 'P500', '700': 'P700'
                  },
                  geselecteerd: minRanking?.toString() ?? '',
                  onSelect: (v) => onMinRankingChanged(v.isEmpty ? null : int.parse(v)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChipGroep extends StatelessWidget {
  final String label;
  final Map<String, String> opties;
  final String geselecteerd;
  final void Function(String) onSelect;
  const _ChipGroep({required this.label, required this.opties,
    required this.geselecteerd, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label, style: const TextStyle(color: _kSub, fontSize: 11)),
        const SizedBox(width: 4),
        ...opties.entries.map((e) => Padding(
          padding: const EdgeInsets.only(right: 4),
          child: GestureDetector(
            onTap: () => onSelect(e.key),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: geselecteerd == e.key ? _kAccent.withAlpha(40) : _kCard,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: geselecteerd == e.key ? _kAccent : _kBorder,
                ),
              ),
              child: Text(e.value,
                style: TextStyle(
                  color: geselecteerd == e.key ? _kAccent : _kText,
                  fontSize: 11, fontWeight: FontWeight.w500,
                )),
            ),
          ),
        )),
      ],
    );
  }
}

class _SpelerKaart extends StatelessWidget {
  final SpelerDetail speler;
  final int positie;
  final Color rankKleur;
  const _SpelerKaart({required this.speler, required this.positie, required this.rankKleur});

  @override
  Widget build(BuildContext context) {
    final pct = speler.winPct;
    final isTop3 = positie <= 3;
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(
        builder: (_) => SpelerDetailScreen(speler: speler),
      )),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isTop3 ? _kCard : _kSurf,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isTop3 ? _kAccent.withAlpha(60) : _kBorder),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 32,
              child: Text('$positie',
                style: TextStyle(
                  color: isTop3 ? _kAccent : _kSub,
                  fontWeight: isTop3 ? FontWeight.bold : FontWeight.normal,
                  fontSize: isTop3 ? 16 : 14,
                ),
                textAlign: TextAlign.center),
            ),
            const SizedBox(width: 10),
            CircleAvatar(
              radius: 20,
              backgroundColor: rankKleur.withAlpha(40),
              child: Text(speler.initialen,
                style: TextStyle(color: rankKleur, fontSize: 13, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(speler.naam,
                    style: const TextStyle(color: _kText, fontWeight: FontWeight.w600, fontSize: 14),
                    overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                        decoration: BoxDecoration(
                          color: rankKleur.withAlpha(30),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(speler.rankLabel,
                          style: TextStyle(color: rankKleur, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                      if (speler.ranking != speler.verwachtRanking && speler.verwachtRanking > 0) ...[
                        const SizedBox(width: 4),
                        Icon(
                          speler.verwachtRanking > speler.ranking
                            ? Icons.arrow_upward : Icons.arrow_downward,
                          size: 10,
                          color: speler.verwachtRanking > speler.ranking
                            ? _kAccent : Colors.redAccent,
                        ),
                        Text(' ${speler.verwachtLabel}',
                          style: const TextStyle(fontSize: 9, color: _kSub)),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('$pct%',
                  style: TextStyle(
                    color: pct >= 60 ? _kAccent : pct >= 40 ? _kText : Colors.redAccent,
                    fontWeight: FontWeight.bold, fontSize: 16,
                  )),
                Text('${speler.wins}W ${speler.losses}L',
                  style: const TextStyle(color: _kSub, fontSize: 11)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DuosTab extends StatelessWidget {
  final List<Duo> duos;
  final String cat;
  final String sort;
  final Color Function(int) rankingKleur;
  final void Function(String) onCatChanged;
  final void Function(String) onSortChanged;
  const _DuosTab({required this.duos, required this.cat, required this.sort,
    required this.rankingKleur, required this.onCatChanged, required this.onSortChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: _kSurf,
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _ChipGroep(
                  label: 'Categorie:',
                  opties: const {'M': 'Heren', 'V': 'Dames'},
                  geselecteerd: cat, onSelect: onCatChanged,
                ),
                const SizedBox(width: 12),
                _ChipGroep(
                  label: 'Sorteer:',
                  opties: const {'pct': 'Winrate', 'wins': 'Wins', 'gespeeld': 'Matchen'},
                  geselecteerd: sort, onSelect: onSortChanged,
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('${duos.length} duos', style: const TextStyle(color: _kSub, fontSize: 12)),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: duos.length,
            itemBuilder: (ctx, i) => _DuoKaart(duo: duos[i], positie: i + 1),
          ),
        ),
      ],
    );
  }
}

class _DuoKaart extends StatelessWidget {
  final Duo duo;
  final int positie;
  const _DuoKaart({required this.duo, required this.positie});

  @override
  Widget build(BuildContext context) {
    final isTop3 = positie <= 3;
    final pct = duo.pct;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isTop3 ? _kCard : _kSurf,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isTop3 ? _kAccent.withAlpha(60) : _kBorder),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text('$positie',
              style: TextStyle(
                color: isTop3 ? _kAccent : _kSub,
                fontWeight: isTop3 ? FontWeight.bold : FontWeight.normal,
                fontSize: 14),
              textAlign: TextAlign.center),
          ),
          const SizedBox(width: 8),
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(radius: 18, backgroundColor: _kAccent.withAlpha(30),
                child: Text(duo.initA,
                  style: const TextStyle(color: _kAccent, fontSize: 11, fontWeight: FontWeight.bold))),
              Positioned(
                left: 22,
                child: CircleAvatar(radius: 18,
                  backgroundColor: const Color(0xFF1E88E5).withAlpha(30),
                  child: Text(duo.initB,
                    style: const TextStyle(color: Color(0xFF1E88E5), fontSize: 11, fontWeight: FontWeight.bold)))),
            ],
          ),
          const SizedBox(width: 30),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(duo.spelerA,
                  style: const TextStyle(color: _kText, fontSize: 13, fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis),
                Text(duo.spelerB,
                  style: const TextStyle(color: _kSub, fontSize: 12),
                  overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text('${duo.toernooien} toernooi${duo.toernooien == 1 ? "" : "en"}',
                  style: const TextStyle(color: _kSub, fontSize: 10)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('$pct%',
                style: TextStyle(
                  color: pct >= 80 ? _kAccent : pct >= 60 ? _kText : Colors.redAccent,
                  fontWeight: FontWeight.bold, fontSize: 18,
                )),
              Text('${duo.wins}W ${duo.losses}L',
                style: const TextStyle(color: _kSub, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }
}
