// ============================================================
// PadelVerse — Events scherm (fixed: mutable state + aanmeld-logica)
// ============================================================
import 'package:flutter/material.dart';

const _kBg     = Color(0xFF001F3F);
const _kSurf   = Color(0xFF002855);
const _kCard   = Color(0xFF003366);
const _kAccent = Color(0xFFA6FF00);
const _kText   = Color(0xFFFFFFFF);
const _kSub    = Color(0xFF8090A4);
const _kBorder = Color(0xFF1A3A5C);

class _Event {
  final String naam;
  final String datum;
  final String locatie;
  final String type;
  final int maxDeelnemers;
  int aangemeld;
  final bool open;
  bool isAangemeld;

  // ignore: unused_element
  _Event({
    required this.naam,
    required this.datum,
    required this.locatie,
    required this.type,
    required this.maxDeelnemers,
    required this.aangemeld,
    required this.open,
    this.isAangemeld = false,
  });
}

final _kEvents = [
  _Event(naam: 'SOLTO Open P300/P400',         datum: '12 apr 2026', locatie: 'SOLTO Padel Club',   type: 'PD3', maxDeelnemers: 32, aangemeld: 28, open: true),
  _Event(naam: 'Balls and More Lubbeek',        datum: '19 apr 2026', locatie: 'Balls & More',       type: 'PD5', maxDeelnemers: 48, aangemeld: 31, open: true),
  _Event(naam: 'Interclub Halve Finale',        datum: '26 apr 2026', locatie: 'Divers',             type: 'IC',  maxDeelnemers: 64, aangemeld: 64, open: false),
  _Event(naam: 'PadelVerse Club Cup',           datum: '3 mei 2026',  locatie: 'SOLTO Padel Club',   type: 'PD2', maxDeelnemers: 24, aangemeld: 12, open: true),
  _Event(naam: 'Nationaal Kampioenschap P500',  datum: '10 mei 2026', locatie: 'Brussel',            type: 'PD1', maxDeelnemers: 64, aangemeld: 58, open: true),
  _Event(naam: 'Zomertoernooi Gemengd',         datum: '24 mei 2026', locatie: 'SOLTO Padel Club',   type: 'PD4', maxDeelnemers: 32, aangemeld: 8,  open: true),
];

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});
  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  String _filter = 'alle';

  List<_Event> get _gefilterd {
    if (_filter == 'alle') return _kEvents;
    if (_filter == 'open') return _kEvents.where((e) => e.open && e.aangemeld < e.maxDeelnemers).toList();
    if (_filter == 'IC')   return _kEvents.where((e) => e.type == 'IC').toList();
    return _kEvents.where((e) => e.type.startsWith('PD')).toList();
  }

  Color _typeKleur(String type) {
    if (type == 'IC') return const Color(0xFF1E88E5);
    switch (type) {
      case 'PD1': return const Color(0xFFE53935);
      case 'PD2': return const Color(0xFFFF8F00);
      case 'PD3': return const Color(0xFF43A047);
      case 'PD4': return const Color(0xFF8E24AA);
      case 'PD5': return const Color(0xFF78909C);
      default:    return _kSub;
    }
  }

  void _toggleAanmelden(_Event event) {
    setState(() {
      if (event.isAangemeld) {
        event.aangemeld--;
        event.isAangemeld = false;
      } else {
        event.aangemeld++;
        event.isAangemeld = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final events = _gefilterd;
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        title: const Text('Events', style: TextStyle(color: _kText, fontWeight: FontWeight.bold, fontSize: 20)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: _kAccent),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Event aanmaken — binnenkort beschikbaar'))),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: _kSurf,
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final entry in const {
                    'alle':  'Alle',
                    'open':  'Beschikbaar',
                    'IC':    'Interclub',
                    'PD':    'Toernooien',
                  }.entries)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () => setState(() => _filter = entry.key),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: _filter == entry.key ? _kAccent.withAlpha(40) : _kCard,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: _filter == entry.key ? _kAccent : _kBorder),
                          ),
                          child: Text(entry.value,
                            style: TextStyle(
                              color: _filter == entry.key ? _kAccent : _kText,
                              fontSize: 13, fontWeight: FontWeight.w500)),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: events.isEmpty
              ? const Center(child: Text('Geen events gevonden', style: TextStyle(color: _kSub)))
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: events.length,
                  itemBuilder: (ctx, i) => _EventKaart(
                    event: events[i],
                    typeKleur: _typeKleur(events[i].type),
                    onAanmelden: () => _toggleAanmelden(events[i]),
                  ),
                ),
          ),
        ],
      ),
    );
  }
}

class _EventKaart extends StatelessWidget {
  final _Event event;
  final Color typeKleur;
  final VoidCallback onAanmelden;

  const _EventKaart({required this.event, required this.typeKleur, required this.onAanmelden});

  @override
  Widget build(BuildContext context) {
    final bezetting = event.maxDeelnemers > 0
      ? event.aangemeld / event.maxDeelnemers : 0.0;
    final vol = event.aangemeld >= event.maxDeelnemers;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: event.isAangemeld
            ? _kAccent.withAlpha(120)
            : event.open && !vol ? _kAccent.withAlpha(40) : _kBorder,
          width: event.isAangemeld ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: _kBorder)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: typeKleur.withAlpha(30),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(event.type,
                      style: TextStyle(color: typeKleur, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(event.naam,
                        style: const TextStyle(color: _kText, fontSize: 14, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis),
                      Text(event.locatie,
                        style: const TextStyle(color: _kSub, fontSize: 12)),
                    ],
                  ),
                ),
                if (event.isAangemeld)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _kAccent.withAlpha(30),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text('Aangemeld ✓', style: TextStyle(color: _kAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                  )
                else if (!event.open)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _kSub.withAlpha(30),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text('Gesloten', style: TextStyle(color: _kSub, fontSize: 10)),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.calendar_today, color: _kSub, size: 14),
                    const SizedBox(width: 6),
                    Text(event.datum, style: const TextStyle(color: _kSub, fontSize: 13)),
                    const Spacer(),
                    Text('${event.aangemeld}/${event.maxDeelnemers}',
                      style: TextStyle(
                        color: vol ? Colors.redAccent : _kText,
                        fontSize: 13, fontWeight: FontWeight.w600)),
                    const SizedBox(width: 4),
                    const Text('deeln.', style: TextStyle(color: _kSub, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: bezetting.clamp(0.0, 1.0),
                    backgroundColor: _kSurf,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      vol ? Colors.redAccent : bezetting > 0.8 ? Colors.orangeAccent : _kAccent),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: (event.open && !vol) || event.isAangemeld
                      ? onAanmelden
                      : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: event.isAangemeld ? _kSurf : _kAccent,
                      foregroundColor: event.isAangemeld ? _kAccent : _kBg,
                      disabledBackgroundColor: _kSurf,
                      disabledForegroundColor: _kSub,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      side: event.isAangemeld ? const BorderSide(color: _kAccent) : null,
                    ),
                    child: Text(
                      vol && !event.isAangemeld ? 'Volzet'
                        : event.isAangemeld ? '✓ Afmelden'
                        : event.open ? 'Aanmelden'
                        : 'Gesloten',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
