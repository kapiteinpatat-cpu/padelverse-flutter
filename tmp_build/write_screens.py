#!/usr/bin/env python3
"""Schrijft alle Flutter bestanden voor de PadelVerse app."""
import os

BASE = os.path.expanduser('~/Documents/padelapp/lib')
SCREENS = os.path.join(BASE, 'screens')

# ─── leaderboard_screen.dart ─────────────────────────────────────────────────
LEADERBOARD = r"""import 'package:flutter/material.dart';
import '../main.dart';
import '../data/spelers_data.dart';
import '../data/duos_data.dart';
import 'speler_detail_screen.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});
  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _zoek = '';
  String _sortKey = 'ranking';
  final Set<int> _niveauFilter = {};
  int _minWinPct = 0;
  int _minGespeeld = 0;
  bool _filterOpen = false;
  String _duoZoek = '';
  String _duoCat = 'alle';
  int _duoMinGespeeld = 3;
  String _duoSort = 'winpct';
  static const List<int> kNiveaus = [50, 100, 200, 300, 400, 500, 700, 1000];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 0);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Speler> _filterSort(List<Speler> pool) {
    var r = pool.toList();
    if (_zoek.isNotEmpty) r = r.where((s) => s.naam.toLowerCase().contains(_zoek.toLowerCase())).toList();
    if (_niveauFilter.isNotEmpty) r = r.where((s) => s.ranking != null && _niveauFilter.contains(s.ranking)).toList();
    if (_minWinPct > 0) r = r.where((s) => s.gespeeld > 0 && s.winPct >= _minWinPct).toList();
    if (_minGespeeld > 0) r = r.where((s) => s.gespeeld >= _minGespeeld).toList();
    r.sort((a, b) {
      switch (_sortKey) {
        case 'naam':      return a.naam.compareTo(b.naam);
        case 'verwacht':  return (a.verwachtRanking ?? 9999).compareTo(b.verwachtRanking ?? 9999);
        case 'winpct':    return b.winPct.compareTo(a.winPct);
        case 'wins':      return b.wins.compareTo(a.wins);
        case 'gespeeld':  return b.gespeeld.compareTo(a.gespeeld);
        default:          return (a.ranking ?? 9999).compareTo(b.ranking ?? 9999);
      }
    });
    return r;
  }

  List<Duo> _filterSortDuos() {
    var r = kSoltoDuos.toList();
    if (_duoZoek.isNotEmpty) r = r.where((d) => d.spelerA.toLowerCase().contains(_duoZoek.toLowerCase()) || d.spelerB.toLowerCase().contains(_duoZoek.toLowerCase())).toList();
    if (_duoCat != 'alle') r = r.where((d) => d.cat == _duoCat).toList();
    r = r.where((d) => d.gespeeld >= _duoMinGespeeld).toList();
    r.sort((a, b) {
      switch (_duoSort) {
        case 'wins':       return b.wins.compareTo(a.wins);
        case 'gespeeld':   return b.gespeeld.compareTo(a.gespeeld);
        case 'toernooien': return b.toernooien.compareTo(a.toernooien);
        default:           return b.pct.compareTo(a.pct);
      }
    });
    return r;
  }

  @override
  Widget build(BuildContext context) {
    final heren = _filterSort(kHeren);
    final dames = _filterSort(kDames);
    final alle  = _filterSort(kAlleSpelers);
    final duos  = _filterSortDuos();
    final isDuoTab = _tabController.index == 3;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ranglijst'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: [
            Tab(text: 'Heren (${kHeren.length})'),
            Tab(text: 'Dames (${kDames.length})'),
            Tab(text: 'Alle (${kAlleSpelers.length})'),
            Tab(text: "Duo's (${kSoltoDuos.length})"),
          ],
        ),
      ),
      body: Column(
        children: [
          isDuoTab ? _buildDuoFilterBar() : _buildFilterBar(alle.length),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _SpelersLijst(spelers: heren),
                _SpelersLijst(spelers: dames),
                _SpelersLijst(spelers: alle),
                _DuoLijst(duos: duos),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBar(int shown) {
    final activeCount = (_niveauFilter.isNotEmpty ? 1 : 0) + (_minWinPct > 0 ? 1 : 0) + (_minGespeeld > 0 ? 1 : 0);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  style: const TextStyle(color: kText, fontSize: 14),
                  decoration: const InputDecoration(
                    hintText: 'Zoek speler...',
                    prefixIcon: Icon(Icons.search, color: kTextSub, size: 20),
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                  ),
                  onChanged: (v) => setState(() => _zoek = v),
                ),
              Expanded(
                child: TextField(
                  style: const TextStyle(color: kText, fontSize: 14),
                  decoration: const InputDecoration(
                    hintText: 'Zoek speler...',
                    prefixIcon: Icon(Icons.search, color: kTextSub, size: 20),
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                  ),
                  onChanged: (v) => setState(() => _zoek = v),
                ),
                ],
            ),
          ],
        ),
        if (_filterOpen) _buildFilterPanel(shown),
      ],
    );
  }
}

final int shown = alle.length;

EOF