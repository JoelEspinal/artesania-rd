import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'presentation/screens/main_scaffold.dart';
import 'presentation/screens/catalog_screen.dart';
import 'presentation/screens/product_details_screen.dart';
import 'presentation/screens/about_screen.dart';

void main() {
  runApp(const ProviderScope(child: ArtesaniaApp()));
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => MainScaffold(child: child),
      routes: [
        GoRoute(path: '/', builder: (context, state) => const CatalogScreen()),
        GoRoute(
          path: '/product/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return ProductDetailsScreen(productId: id);
          },
        ),
        GoRoute(
          path: '/about',
          builder: (context, state) => const AboutScreen(),
        ),
      ],
    ),
  ],
);

class ArtesaniaApp extends StatelessWidget {
  const ArtesaniaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Artesanía DR',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF9F9F9),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE91E63), // Pink/Magenta base
          primary: const Color(0xFFE91E63),
          secondary: const Color(0xFF9C27B0), // Purple accent
          surface: const Color(0xFFFFFFFF),
          onSurface: const Color(0xFF1A1A1A), // Dark text
        ),
        textTheme: GoogleFonts.latoTextTheme(
          Theme.of(context).textTheme.copyWith(
            displayLarge: GoogleFonts.playfairDisplay(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1A1A1A),
            ),
            headlineMedium: GoogleFonts.playfairDisplay(
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1A1A1A),
            ),
            titleLarge: GoogleFonts.playfairDisplay(
              fontWeight: FontWeight.w600,
            ),
            titleMedium: GoogleFonts.playfairDisplay(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            textStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        cardTheme: CardTheme(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade200),
          ),
        ).data,
      ),
      routerConfig: _router,
    );
  }
}
