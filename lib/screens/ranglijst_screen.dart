// ============================================================
// PadelVerse — Ranglijst scherm
// ============================================================

import 'package:flutter/material.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

class RanglijstScreen extends StatefulWidget {
  const RanglijstScreen({super.key});

  @override
  State<RanglijstScreen> createState() => _RanglijstScreenState();
}

class _RanglijstScreenState extends State<RanglijstScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _categorieen = ['Dames', 'P400', 'P500', 'P700'];

  @override
  void initState() {
    super.initState();
    // Standaard tab is P400 (index 1)
    _tabController = TabController(
      length: _categorieen.length,
      vsync: this,
      initialIndex: 1,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: cs.primary,
        title: const Text(
          'Ranglijst',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          isScrollable: false,
          tabs: _categorieen
              .map((cat) => Tab(text: cat))
              .toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _categorieen
            .map((cat) => _RanglijstTab(
                  categorie: cat,
                  spelers: ranglijst[cat] ?? [],
                  rankingKleur: _rankingKleur(cat),
                ))
            .toList(),
      ),
    );
  }
}

class _RanglijstTab extends StatelessWidget {
  final String categorie;
  final List<RanglijstSpeler> spelers;
  final Color rankingKleur;

  const _RanglijstTab({
    required this.categorie,
    required this.spelers,
    required this.rankingKleur,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    if (spelers.isEmpty) {
      return Center(
        child: Text(
          'Geen spelers in $categorie',
          style: TextStyle(color: cs.onSurfaceVariant),
        ),
      );
    }

    return CustomScrollView(
      slivers: [
        // ---- Podium (top 3) ----
        if (spelers.length >= 3)
          SliverToBoxAdapter(
            child: _Podium(
              spelers: spelers.take(3).toList(),
              rankingKleur: rankingKleur,
            ),
          ),

        // ---- Statistieken header ----
        SliverToBoxAdapter(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const SizedBox(width: 36),
                const SizedBox(width: 12),
                const Expanded(child: Text('#  Speler')),
                SizedBox(
                  width: 50,
                  child: Text(
                    'Pts',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: cs.onSurfaceVariant,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Text(
                    'W/G',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: cs.onSurfaceVariant,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // ---- Lijst ----
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final speler = spelers[index];
              final isHuidig = speler.isHuidigeGebruiker;
              final winRate = speler.gespeeld > 0
                  ? '${(speler.gewonnen / speler.gespeeld * 100).round()}%'
                  : '0%';

              return Container(
                margin: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 3),
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: isHuidig
                      ? rankingKleur.withAlpha(25)
                      : cs.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isHuidig
                        ? rankingKleur.withAlpha(120)
                        : cs.outlineVariant.withAlpha(80),
                    width: isHuidig ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    // Positie badge
                    SizedBox(
                      width: 36,
                      child: _PosietieBadge(
                        positie: speler.positie,
                        rankingKleur: rankingKleur,
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Avatar
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: rankingKleur.withAlpha(30),
                      child: Text(
                        speler.initialen,
                        style: TextStyle(
                          color: rankingKleur,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Naam
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                speler.naam,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: isHuidig
                                      ? rankingKleur
                                      : cs.onSurface,
                                ),
                              ),
                              if (isHuidig) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 1),
                                  decoration: BoxDecoration(
                                    color: rankingKleur,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text(
                                    'Jij',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          Text(
                            speler.club,
                            style: TextStyle(
                              color: cs.onSurfaceVariant,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Punten
                    SizedBox(
                      width: 50,
                      child: Text(
                        '${speler.punten}',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: rankingKleur,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    // Win rate
                    SizedBox(
                      width: 50,
                      child: Text(
                        winRate,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: cs.onSurfaceVariant,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            childCount: spelers.length,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }
}

// ---- Podium widget ----
class _Podium extends StatelessWidget {
  final List<RanglijstSpeler> spelers;
  final Color rankingKleur;

  const _Podium({required this.spelers, required this.rankingKleur});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            rankingKleur.withAlpha(30),
            rankingKleur.withAlpha(10),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: rankingKleur.withAlpha(60)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2e plek
          _PodiumSpeler(
            speler: spelers[1],
            hoogte: 70,
            medailleKleur: Colors.grey[400]!,
            rankingKleur: rankingKleur,
          ),
          // 1e plek
          _PodiumSpeler(
            speler: spelers[0],
            hoogte: 95,
            medailleKleur: Colors.amber,
            rankingKleur: rankingKleur,
            isWinnaar: true,
          ),
          // 3e plek
          _PodiumSpeler(
            speler: spelers[2],
            hoogte: 55,
            medailleKleur: Colors.brown[400]!,
            rankingKleur: rankingKleur,
          ),
        ],
      ),
    );
  }
}

class _PodiumSpeler extends StatelessWidget {
  final RanglijstSpeler speler;
  final double hoogte;
  final Color medailleKleur;
  final Color rankingKleur;
  final bool isWinnaar;

  const _PodiumSpeler({
    required this.speler,
    required this.hoogte,
    required this.medailleKleur,
    required this.rankingKleur,
    this.isWinnaar = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isWinnaar)
          Icon(Icons.emoji_events, color: Colors.amber[700], size: 28),
        CircleAvatar(
          radius: isWinnaar ? 26 : 20,
          backgroundColor: rankingKleur.withAlpha(40),
          child: Text(
            speler.initialen,
            style: TextStyle(
              color: rankingKleur,
              fontWeight: FontWeight.bold,
              fontSize: isWinnaar ? 16 : 13,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          speler.naam.split(' ').first,
          style: TextStyle(
            fontWeight: isWinnaar ? FontWeight.bold : FontWeight.normal,
            fontSize: isWinnaar ? 13 : 12,
          ),
        ),
        Text(
          '${speler.punten} pts',
          style: TextStyle(
            color: rankingKleur,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: isWinnaar ? 70 : 60,
          height: hoogte,
          decoration: BoxDecoration(
            color: medailleKleur.withAlpha(60),
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(8)),
            border: Border.all(color: medailleKleur.withAlpha(100)),
          ),
          child: Center(
            child: Text(
              '#${speler.positie}',
              style: TextStyle(
                color: medailleKleur.withAlpha(200),
                fontWeight: FontWeight.bold,
                fontSize: isWinnaar ? 22 : 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---- Positie badge ----
class _PosietieBadge extends StatelessWidget {
  final int positie;
  final Color rankingKleur;

  const _PosietieBadge({required this.positie, required this.rankingKleur});

  @override
  Widget build(BuildContext context) {
    if (positie <= 3) {
      final kleuren = [Colors.amber, Colors.grey[400]!, Colors.brown[400]!];
      return Icon(
        Icons.emoji_events,
        color: kleuren[positie - 1],
        size: 22,
      );
    }
    return Text(
      '$positie',
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: rankingKleur.withAlpha(150),
        fontSize: 14,
      ),
      textAlign: TextAlign.center,
    );
  }
}
