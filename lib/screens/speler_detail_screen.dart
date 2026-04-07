// ============================================================
// PadelVerse — Spelersprofiel met toernooihistoriek
// ============================================================
import 'package:flutter/material.dart';
import '../data/speler_detail_data.dart';
import '../data/duos_data.dart';

const _kBg     = Color(0xFF001F3F);
const _kSurf   = Color(0xFF002855);
const _kCard   = Color(0xFF003366);
const _kAccent = Color(0xFFA6FF00);
const _kText   = Color(0xFFFFFFFF);
const _kSub    = Color(0xFF8090A4);
const _kBorder = Color(0xFF1A3A5C);

class SpelerDetailScreen extends StatelessWidget {
  final SpelerDetail speler;
  const SpelerDetailScreen({super.key, required this.speler});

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

  List<Duo> _duosVoorSpeler() {
    return kSoltoDuos.where((d) =>
      d.spelerA == speler.naam || d.spelerB == speler.naam).toList()
      ..sort((a,b) => b.wins.compareTo(a.wins));
  }

  @override
  Widget build(BuildContext context) {
    final rankKleur = _rankingKleur(speler.ranking);
    final duos = _duosVoorSpeler();
    final pct = speler.winPct;

    return Scaffold(
      backgroundColor: _kBg,
      body: CustomScrollView(
        slivers: [
          // ---- Hero header ----
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: _kBg,
            foregroundColor: _kText,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [rankKleur.withAlpha(60), _kBg],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: rankKleur.withAlpha(50),
                        child: Text(speler.initialen,
                          style: TextStyle(color: rankKleur, fontSize: 28, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 12),
                      Text(speler.naam,
                        style: const TextStyle(color: _kText, fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _RankBadge(label: speler.rankLabel, kleur: rankKleur),
                          if (speler.ranking != speler.verwachtRanking && speler.verwachtRanking > 0) ...[
                            const SizedBox(width: 8),
                            Icon(
                              speler.verwachtRanking > speler.ranking
                                ? Icons.trending_up : Icons.trending_down,
                              color: speler.verwachtRanking > speler.ranking
                                ? _kAccent : Colors.redAccent,
                              size: 16,
                            ),
                            const SizedBox(width: 2),
                            Text('Verwacht: ${speler.verwachtLabel}',
                              style: const TextStyle(color: _kSub, fontSize: 12)),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ---- Stats kaarten ----
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _StatKaart(label: 'Winrate', waarde: '$pct%',
                    kleur: pct >= 60 ? _kAccent : pct >= 40 ? _kText : Colors.redAccent),
                  const SizedBox(width: 10),
                  _StatKaart(label: 'Wins', waarde: '${speler.wins}',
                    kleur: _kAccent),
                  const SizedBox(width: 10),
                  _StatKaart(label: 'Losses', waarde: '${speler.losses}',
                    kleur: Colors.redAccent),
                  const SizedBox(width: 10),
                  _StatKaart(label: 'Matchen', waarde: '${speler.gespeeld}',
                    kleur: _kText),
                ],
              ),
            ),
          ),

          // ---- Winrate balk ----
          if (speler.gespeeld > 0)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Win / Loss verdeling',
                      style: TextStyle(color: _kSub, fontSize: 12, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: speler.winPct / 100.0,
                        backgroundColor: Colors.redAccent.withAlpha(60),
                        valueColor: AlwaysStoppedAnimation<Color>(_kAccent),
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${speler.wins} W', style: const TextStyle(color: _kAccent, fontSize: 11)),
                        Text('${speler.losses} L', style: const TextStyle(color: Colors.redAccent, fontSize: 11)),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

          // ---- Duo partners ----
          if (duos.isNotEmpty) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Text("Duo's (${duos.length})",
                  style: const TextStyle(color: _kText, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final d = duos[i];
                  final partner = d.spelerA == speler.naam ? d.spelerB : d.spelerA;
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _kCard,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _kBorder),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: const Color(0xFF1E88E5).withAlpha(30),
                            child: Text(d.spelerA == speler.naam ? d.initB : d.initA,
                              style: const TextStyle(color: Color(0xFF1E88E5), fontSize: 11, fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(partner,
                                  style: const TextStyle(color: _kText, fontSize: 13, fontWeight: FontWeight.w600)),
                                Text('${d.toernooien} toernooi${d.toernooien == 1 ? "" : "en"}',
                                  style: const TextStyle(color: _kSub, fontSize: 11)),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('${d.pct}%',
                                style: TextStyle(
                                  color: d.pct >= 70 ? _kAccent : d.pct >= 50 ? _kText : Colors.redAccent,
                                  fontWeight: FontWeight.bold, fontSize: 15)),
                              Text('${d.wins}W ${d.losses}L',
                                style: const TextStyle(color: _kSub, fontSize: 10)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
                childCount: duos.length,
              ),
            ),
          ],

          // ---- Toernooihistoriek ----
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text('Toernooien (${speler.toernooien.length})',
                style: const TextStyle(color: _kText, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),

          if (speler.toernooien.isEmpty)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('Geen toernooihistoriek beschikbaar.',
                  style: TextStyle(color: _kSub)),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => _ToernooiKaart(t: speler.toernooien[i]),
                childCount: speler.toernooien.length,
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

class _RankBadge extends StatelessWidget {
  final String label;
  final Color kleur;
  const _RankBadge({required this.label, required this.kleur});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    decoration: BoxDecoration(
      color: kleur.withAlpha(30),
      borderRadius: BorderRadius.circular(6),
      border: Border.all(color: kleur.withAlpha(80)),
    ),
    child: Text(label, style: TextStyle(color: kleur, fontWeight: FontWeight.bold, fontSize: 13)),
  );
}

class _StatKaart extends StatelessWidget {
  final String label;
  final String waarde;
  final Color kleur;
  const _StatKaart({required this.label, required this.waarde, required this.kleur});
  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _kBorder),
      ),
      child: Column(
        children: [
          Text(waarde, style: TextStyle(color: kleur, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: _kSub, fontSize: 10)),
        ],
      ),
    ),
  );
}

class _ToernooiKaart extends StatelessWidget {
  final TournamentResult t;
  const _ToernooiKaart({required this.t});

  Color get _seriesKleur {
    if (t.isInterclub) return const Color(0xFF1E88E5);
    switch (t.series) {
      case 'PD1': return const Color(0xFFE53935);
      case 'PD2': return const Color(0xFFFF8F00);
      case 'PD3': return const Color(0xFF43A047);
      case 'PD4': return const Color(0xFF8E24AA);
      case 'PD5': return const Color(0xFF78909C);
      default:    return _kSub;
    }
  }

  @override
  Widget build(BuildContext context) {
    final wins = t.wins;
    final losses = t.losses;
    final gespeeld = t.gespeeld;
    final pct = gespeeld > 0 ? (wins * 100 ~/ gespeeld) : 0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _kSurf,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _kBorder),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Series badge
            Container(
              width: 4,
              height: 50,
              decoration: BoxDecoration(
                color: _seriesKleur,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(t.title,
                          style: const TextStyle(color: _kText, fontSize: 13, fontWeight: FontWeight.w600),
                          overflow: TextOverflow.ellipsis),
                      ),
                      const SizedBox(width: 8),
                      if (t.isInterclub)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E88E5).withAlpha(30),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text('IC', style: TextStyle(color: Color(0xFF1E88E5), fontSize: 9, fontWeight: FontWeight.bold)),
                        )
                      else
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: _seriesKleur.withAlpha(30),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(t.series,
                            style: TextStyle(color: _seriesKleur, fontSize: 9, fontWeight: FontWeight.bold)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(t.subtitle, style: const TextStyle(color: _kSub, fontSize: 11)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text('$wins W  $losses L',
                        style: const TextStyle(color: _kText, fontSize: 12, fontWeight: FontWeight.w500)),
                      const Spacer(),
                      Text('$pct%',
                        style: TextStyle(
                          color: pct >= 60 ? _kAccent : pct >= 40 ? _kText : Colors.redAccent,
                          fontSize: 13, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
