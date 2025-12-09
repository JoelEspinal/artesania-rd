import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'presentation/screens/main_scaffold.dart';
import 'presentation/screens/catalog_screen.dart';

void main() {
  runApp(const ProviderScope(child: ArtesaniaApp()));
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainScaffold(child: child);
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const CatalogScreen(),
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
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF002D62), // Dominican Blue
          secondary: const Color(0xFFCE1126), // Dominican Red
        ),
        textTheme: GoogleFonts.outfitTextTheme(),
      ),
      routerConfig: _router,
    );
  }
}
