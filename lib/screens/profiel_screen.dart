// ============================================================
// PadelVerse — Mijn Profiel scherm
// ============================================================

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

class ProfielScreen extends StatelessWidget {
  const ProfielScreen({super.key});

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
    final profiel = huidigeProfiel;
    final winRate = profiel.gespeeld > 0
        ? (profiel.gewonnen / profiel.gespeeld * 100).round()
        : 0;

    return Scaffold(
      backgroundColor: cs.surface,
      body: CustomScrollView(
        slivers: [
          // ---- Header ----
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: cs.primary,
            actions: [
              IconButton(
                icon: const Icon(Icons.settings_outlined, color: Colors.white),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [cs.primary, cs.primary.withAlpha(200)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 16),
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.white.withAlpha(50),
                        child: Text(
                          profiel.initialen,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        profiel.naam,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.location_on,
                              size: 14, color: Colors.white.withAlpha(180)),
                          const SizedBox(width: 4),
                          Text(
                            '${profiel.club} · ${profiel.stad ?? ''}',
                            style: TextStyle(
                              color: Colors.white.withAlpha(180),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ---- Ranking badge ----
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -20),
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: _rankingKleur(profiel.ranking),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: _rankingKleur(profiel.ranking).withAlpha(80),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.emoji_events,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        '${profiel.ranking} · ${profiel.rankingPunten} punten',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ---- Stats ----
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                children: [
                  _StatCard(
                    label: 'Gespeeld',
                    waarde: '${profiel.gespeeld}',
                    icoon: Icons.sports_tennis,
                    kleur: cs.primary,
                  ),
                  const SizedBox(width: 10),
                  _StatCard(
                    label: 'Gewonnen',
                    waarde: '${profiel.gewonnen}',
                    icoon: Icons.check_circle_outline,
                    kleur: Colors.green,
                  ),
                  const SizedBox(width: 10),
                  _StatCard(
                    label: 'Win %',
                    waarde: '$winRate%',
                    icoon: Icons.trending_up,
                    kleur: Colors.orange,
                  ),
                ],
              ),
            ),
          ),

          // ---- Badges ----
          SliverToBoxAdapter(
            child: _Sectie(
              titel: 'Badges',
              icoon: Icons.military_tech,
              child: SizedBox(
                height: 90,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: profiel.badges.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: cs.primaryContainer.withAlpha(80),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: cs.primary.withAlpha(40)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            profiel.badges[index].split(' ')[0],
                            style: const TextStyle(fontSize: 22),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            profiel.badges[index]
                                .split(' ')
                                .skip(1)
                                .join(' '),
                            style: TextStyle(
                              fontSize: 11,
                              color: cs.onSurface,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // ---- Match geschiedenis ----
          SliverToBoxAdapter(
            child: _Sectie(
              titel: 'Recente wedstrijden',
              icoon: Icons.history,
              child: ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: matchGeschiedenis.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final match = matchGeschiedenis[index];
                  return _MatchHistoryTile(match: match);
                },
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

// ---- Stat kaart ----
class _StatCard extends StatelessWidget {
  final String label;
  final String waarde;
  final IconData icoon;
  final Color kleur;

  const _StatCard({
    required this.label,
    required this.waarde,
    required this.icoon,
    required this.kleur,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: kleur.withAlpha(20),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: kleur.withAlpha(40)),
        ),
        child: Column(
          children: [
            Icon(icoon, color: kleur, size: 22),
            const SizedBox(height: 6),
            Text(
              waarde,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: kleur,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ---- Sectie wrapper ----
class _Sectie extends StatelessWidget {
  final String titel;
  final IconData icoon;
  final Widget child;

  const _Sectie({
    required this.titel,
    required this.icoon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(
              children: [
                Icon(icoon, size: 20, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  titel,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          child,
        ],
      ),
    );
  }
}

// ---- Match history tile ----
class _MatchHistoryTile extends StatelessWidget {
  final MatchGeschiedenis match;

  const _MatchHistoryTile({required this.match});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final datumStr =
        DateFormat('d MMM', 'nl_NL').format(match.datum);

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        radius: 18,
        backgroundColor:
            match.gewonnen ? Colors.green.withAlpha(30) : Colors.red.withAlpha(30),
        child: Icon(
          match.gewonnen ? Icons.check : Icons.close,
          color: match.gewonnen ? Colors.green : Colors.red,
          size: 18,
        ),
      ),
      title: Text(
        '${match.tegenstander1} & ${match.tegenstander2}',
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        '$datumStr · ${match.niveau}',
        style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            match.score,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: match.gewonnen ? Colors.green[700] : Colors.red[700],
              fontSize: 14,
            ),
          ),
          Text(
            match.gewonnen ? 'Gewonnen' : 'Verloren',
            style: TextStyle(
              fontSize: 11,
              color: match.gewonnen ? Colors.green[700] : Colors.red[700],
            ),
          ),
        ],
      ),
    );
  }
}
