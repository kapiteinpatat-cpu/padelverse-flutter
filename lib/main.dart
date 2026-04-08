// ============================================================
// PadelVerse Flutter App � Dark Theme #001F3F / #A6FF00
// ============================================================
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'screens/home_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/matchmaking_screen.dart';
import 'screens/events_screen.dart';
import 'screens/profiel_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('nl', null);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const PadelVerseApp());
}

// ??? Kleuren ??????????????????????????????????????????????????????????????????
const kBgColor    = Color(0xFF001F3F);  // donker blauw
const kSurface    = Color(0xFF002855);  // iets lichter
const kCard       = Color(0xFF003366);  // kaart achtergrond
const kAccent     = Color(0xFFA6FF00);  // lime groen
const kAccentDark = Color(0xFF7ACC00);  // donkerder groen
const kText       = Color(0xFFFFFFFF);
const kTextSub    = Color(0xFF8090A4);
const kBorder     = Color(0xFF1A3A5C);

class PadelVerseApp extends StatelessWidget {
  const PadelVerseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PadelVerse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBgColor,
        colorScheme: const ColorScheme.dark(
          primary: kAccent,
          onPrimary: kBgColor,
          secondary: kAccentDark,
          surface: kSurface,
          onSurface: kText,
          outline: kBorder,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kBgColor,
          foregroundColor: kText,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: kText,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        cardTheme: CardThemeData(
          color: kCard,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: kBorder),
          ),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: kSurface,
          selectedColor: kAccent.withAlpha(40),
          labelStyle: const TextStyle(color: kText, fontSize: 12),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: kSurface,
          indicatorColor: kAccent.withAlpha(40),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: kAccent, size: 24);
            }
            return const IconThemeData(color: kTextSub, size: 24);
          }),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(color: kAccent, fontSize: 11, fontWeight: FontWeight.bold);
            }
            return const TextStyle(color: kTextSub, fontSize: 11);
          }),
        ),
        tabBarTheme: const TabBarThemeData(
          labelColor: kAccent,
          unselectedLabelColor: kTextSub,
          indicatorColor: kAccent,
          dividerColor: kBorder,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(color: kText, fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(color: kText, fontWeight: FontWeight.bold),
          titleLarge: TextStyle(color: kText, fontWeight: FontWeight.bold),
          titleMedium: TextStyle(color: kText),
          bodyLarge: TextStyle(color: kText),
          bodyMedium: TextStyle(color: kTextSub),
          labelLarge: TextStyle(color: kText),
        ),
        dividerTheme: const DividerThemeData(color: kBorder),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kSurface,
          hintStyle: const TextStyle(color: kTextSub),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kAccent),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      home: const MainScaffold(),
    );
  }
}

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});
  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _index = 0;

  static const List<Widget> _screens = [
    HomeScreen(),
    LeaderboardScreen(),
    MatchmakingScreen(),
    EventsScreen(),
    ProfielScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: kBorder)),
        ),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          height: 68,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Feed',
            ),
            NavigationDestination(
              icon: Icon(Icons.leaderboard_outlined),
              selectedIcon: Icon(Icons.leaderboard),
              label: 'Ranglijst',
            ),
            NavigationDestination(
              icon: Icon(Icons.sports_tennis_outlined),
              selectedIcon: Icon(Icons.sports_tennis),
              label: 'Match',
            ),
            NavigationDestination(
              icon: Icon(Icons.event_outlined),
              selectedIcon: Icon(Icons.event),
              label: 'Events',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profiel',
            ),
          ],
        ),
      ),
    );
  }
}
