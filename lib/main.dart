import 'package:flutter/material.dart';
import 'package:festival_nusantara_kel4/screens/favorite_screen.dart';
import 'package:festival_nusantara_kel4/screens/home_screen.dart';
import 'package:festival_nusantara_kel4/screens/profile_screen.dart';
import 'package:festival_nusantara_kel4/screens/search_screen.dart';
import 'package:festival_nusantara_kel4/screens/sign_in_screen.dart';
import 'package:festival_nusantara_kel4/screens/sign_up_screen.dart';

void main() => runApp(const FestivalNusantaraApp());

/// Aplikasi utama Festival Nusantara dengan tema Terakota-Krem-Emas dan 4 tab.
class FestivalNusantaraApp extends StatelessWidget {
  const FestivalNusantaraApp({super.key});

  static const Color _terracottaPrimary = Color(0xFFA84432);
  static const Color _goldAccent = Color(0xFFB8873F);
  static const Color _warmCreamSurface = Color(0xFFF7F5F0);
  static const Color _warmCardSurface = Color(0xFFFFFEFC);

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(seedColor: _terracottaPrimary)
        .copyWith(
          primary: _terracottaPrimary,
          secondary: _goldAccent,
          surface: _warmCreamSurface,
          surfaceContainerLow: _warmCardSurface,
          onSurface: const Color(0xFF292B28),
          onSurfaceVariant: const Color(0xFF696B66),
          outlineVariant: const Color(0xFFE5E1DA),
        );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Festival Nusantara',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: _warmCreamSurface,
        appBarTheme: AppBarTheme(
          backgroundColor: _warmCreamSurface,
          foregroundColor: _terracottaPrimary,
          iconTheme: const IconThemeData(color: _terracottaPrimary),
          elevation: 0,
          scrolledUnderElevation: 0,
          titleSpacing: 20,
          titleTextStyle: const TextStyle(
            color: _terracottaPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        cardTheme: CardThemeData(
          color: _warmCardSurface,
          elevation: 1,
          shadowColor: const Color(0x1A292B28),
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: Color(0xFFECE8E1)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: _warmCardSurface,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 15,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE5E1DA)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE5E1DA)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: _terracottaPrimary, width: 1.5),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 48),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(48, 48),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const MainScreen(),
      initialRoute: '/',
      routes: {
        '/homescreen': (context) => const HomeScreen(),
        '/signin': (context) => const SignInScreen(),
        '/signup': (context) => const SignUpScreen(),
      },
    );
  }
}

/// Layar induk dengan BottomNavigationBar 4 tab (Home, Search, Favorite, Profile).
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  static const List<Widget> _children = [
    HomeScreen(),
    SearchScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: _children[_currentIndex],
      bottomNavigationBar: NavigationBar(
        height: 72,
        backgroundColor: colorScheme.surfaceContainerLow,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.12),
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            selectedIcon: Icon(Icons.search_rounded),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
