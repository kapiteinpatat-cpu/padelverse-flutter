// ============================================================
// PadelVerse — Home / Feed scherm
// ============================================================

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../data/mock_data.dart';
import '../services/vervanger_service.dart';
import '../utils/ranking_utils.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  final _berichtController = TextEditingController();

  String _tijdGeleden(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes} min geleden';
    if (diff.inHours < 24) return '${diff.inHours} uur geleden';
    if (diff.inDays < 7) return '${diff.inDays} dag${diff.inDays == 1 ? '' : 'en'} geleden';
    return DateFormat('d MMM', 'nl').format(dt);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _berichtController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // ---- App Bar ----
          SliverAppBar(
            expandedHeight: 110,
            floating: true,
            snap: true,
            backgroundColor: const Color(0xFF001F3F),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        'PV',
                        style: TextStyle(
                          color: cs.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'PadelVerse',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Geen nieuwe meldingen')),
                  );
                },
              ),
              const SizedBox(width: 8),
            ],
          ),

          // ---- Welkomst banner ----
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [const Color(0xFF002855), const Color(0xFF001F3F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.white.withAlpha(50),
                    child: Text(
                      huidigeProfiel.initialen,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welkom terug, ${huidigeProfiel.naam.split(' ').last}!',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Ranking: ${huidigeProfiel.ranking}  •  ${huidigeProfiel.gewonnen}/${huidigeProfiel.gespeeld} gewonnen',
                          style: TextStyle(
                            color: Colors.white.withAlpha(200),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(50),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      huidigeProfiel.ranking,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ---- Urgente vervanger banner ----
          const _UrgenteVervangerBanner(),

          // ---- Sectietitel ----
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Text(
                'Community feed',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: cs.onSurface,
                ),
              ),
            ),
          ),

          // ---- Posts ----
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final post = feedPosts[index];
                return _PostCard(
                  post: post,
                  tijdLabel: _tijdGeleden(post.tijdstip),
                  onLike: () {
                    setState(() {
                      if (post.isLiked) {
                        post.likes--;
                        post.isLiked = false;
                      } else {
                        post.likes++;
                        post.isLiked = true;
                      }
                    });
                  },
                );
              },
              childCount: feedPosts.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _toonBerichtDialog(context);
        },
        backgroundColor: cs.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.edit_outlined),
        label: const Text('Bericht plaatsen'),
      ),
    );
  }

  void _toonBerichtDialog(BuildContext context) {
    _berichtController.clear();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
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
                const CircleAvatar(
                  radius: 18,
                  child: Text('GB', style: TextStyle(fontSize: 12)),
                ),
                const SizedBox(width: 10),
                const Text('Gerben Branders',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _berichtController,
              autofocus: true,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Wat wil je delen met de community?',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (_berichtController.text.trim().isNotEmpty) {
                    setState(() {
                      feedPosts.insert(
                        0,
                        Post(
                          id: 'post_new',
                          auteurNaam: 'Gerben Branders',
                          auteurInitialen: 'GB',
                          auteurRanking: 'P400',
                          inhoud: _berichtController.text.trim(),
                          tijdstip: DateTime.now(),
                          likes: 0,
                          isLiked: false,
                          type: PostType.bericht,
                        ),
                      );
                    });
                    Navigator.pop(ctx);
                  }
                },
                child: const Text('Plaatsen'),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ---- Post kaart widget ----
class _PostCard extends StatelessWidget {
  final Post post;
  final String tijdLabel;
  final VoidCallback onLike;

  const _PostCard({
    required this.post,
    required this.tijdLabel,
    required this.onLike,
  });

  Color rankingKleur(String ranking) {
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

  IconData _postTypeIcoon() {
    switch (post.type) {
      case PostType.wedstrijd:
        return Icons.sports_tennis;
      case PostType.training:
        return Icons.fitness_center;
      default:
        return Icons.chat_bubble_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: cs.outlineVariant.withAlpha(100)),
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
                  radius: 20,
                  backgroundColor: rankingKleur(post.auteurRanking).withAlpha(30),
                  child: Text(
                    post.auteurInitialen,
                    style: TextStyle(
                      color: rankingKleur(post.auteurRanking),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.auteurNaam,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          if (post.auteurRanking != 'Club') ...[
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 1),
                              decoration: BoxDecoration(
                                color: rankingKleur(post.auteurRanking)
                                    .withAlpha(25),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                post.auteurRanking,
                                style: TextStyle(
                                  color: rankingKleur(post.auteurRanking),
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                          ],
                          Text(
                            tijdLabel,
                            style: TextStyle(
                              color: cs.onSurfaceVariant,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(
                  _postTypeIcoon(),
                  size: 18,
                  color: cs.onSurfaceVariant,
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Tekst
            Text(post.inhoud),

            // Wedstrijd kaart
            if (post.wedstrijd != null) ...[
              const SizedBox(height: 12),
              _WedstrijdKaart(wedstrijd: post.wedstrijd!),
            ],

            const SizedBox(height: 12),

            // Acties
            Row(
              children: [
                GestureDetector(
                  onTap: onLike,
                  child: Row(
                    children: [
                      Icon(
                        post.isLiked ? Icons.favorite : Icons.favorite_border,
                        size: 20,
                        color: post.isLiked ? Colors.red : cs.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${post.likes}',
                        style: TextStyle(
                          color: post.isLiked ? Colors.red : cs.onSurfaceVariant,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Icon(Icons.chat_bubble_outline, size: 20, color: cs.onSurfaceVariant),
                const SizedBox(width: 4),
                Text(
                  'Reageren',
                  style: TextStyle(color: cs.onSurfaceVariant, fontSize: 14),
                ),
                const Spacer(),
                Icon(Icons.share_outlined, size: 20, color: cs.onSurfaceVariant),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---- Wedstrijd resultaat kaart ----
class _WedstrijdKaart extends StatelessWidget {
  final WedstrijdResultaat wedstrijd;

  const _WedstrijdKaart({required this.wedstrijd});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cs.primaryContainer.withAlpha(80),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.primary.withAlpha(60)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Text(
                  wedstrijd.team1Speler1,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 13),
                  textAlign: TextAlign.center,
                ),
                Text(
                  wedstrijd.team1Speler2,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 13),
                  textAlign: TextAlign.center,
                ),
                if (wedstrijd.team1Gewonnen)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Icon(Icons.emoji_events,
                        color: Colors.amber[700], size: 16),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                Text(
                  wedstrijd.score,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: cs.primary,
                    fontSize: 15,
                  ),
                ),
                Text(
                  'vs',
                  style: TextStyle(
                    color: cs.onSurfaceVariant,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  wedstrijd.team2Speler1,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: wedstrijd.team1Gewonnen
                        ? cs.onSurfaceVariant
                        : cs.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  wedstrijd.team2Speler2,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: wedstrijd.team1Gewonnen
                        ? cs.onSurfaceVariant
                        : cs.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (!wedstrijd.team1Gewonnen)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Icon(Icons.emoji_events,
                        color: Colors.amber[700], size: 16),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// Urgente Vervanger Banner — toont bovenaan de feed als er
// een dringende vervanger gezocht wordt op jouw niveau.
// ============================================================
class _UrgenteVervangerBanner extends StatefulWidget {
  const _UrgenteVervangerBanner();

  @override
  State<_UrgenteVervangerBanner> createState() => _UrgenteVervangerBannerState();
}

class _UrgenteVervangerBannerState extends State<_UrgenteVervangerBanner> {
  bool _verborgen = false;

  @override
  Widget build(BuildContext context) {
    if (_verborgen) return const SliverToBoxAdapter(child: SizedBox.shrink());

    final urgente = VervangerService.actieveAanvragen
        .where((a) => a.isUrgent)
        .toList();

    if (urgente.isEmpty) return const SliverToBoxAdapter(child: SizedBox.shrink());

    final aanvraag = urgente.first;
    final min = aanvraag.minutenTotWedstrijd();
    final kleur = rankingKleur(aanvraag.wedstrijd.niveau);

    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade800, Colors.orange.shade600],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withAlpha(80),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 40, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.warning_amber_rounded,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 6),
                      const Text(
                        'DRINGEND VERVANGER GEZOCHT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(40),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          aanvraag.wedstrijd.niveau,
                          style: TextStyle(
                            color: kleur,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${aanvraag.uitgevallenSpeler} is uitgevallen · over $min min',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    aanvraag.wedstrijd.locatie,
                    style: TextStyle(
                      color: Colors.white.withAlpha(210),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        VervangerService.accepteerVervanger(
                          aanvraagId: aanvraag.id,
                          vervangerNaam: 'Gerben Branders',
                        );
                        setState(() => _verborgen = true);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '🎾 Bevestigd! Jij vervangt ${aanvraag.uitgevallenSpeler}. Tot zo!',
                            ),
                            backgroundColor: Colors.green[700],
                            duration: const Duration(seconds: 4),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white, width: 1.5),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const Icon(Icons.sports_tennis, size: 16),
                      label: const Text(
                        'Ik spring bij!',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Sluit knop
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: () => setState(() => _verborgen = true),
                child: Icon(Icons.close, color: Colors.white.withAlpha(180), size: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
