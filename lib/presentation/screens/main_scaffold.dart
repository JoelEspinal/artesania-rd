import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:go_router/go_router.dart';

class MainScaffold extends ConsumerWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ScreenTypeLayout.builder(
      mobile: (context) => _MobileLayout(child: child),
      tablet: (context) => _DesktopLayout(child: child),
      desktop: (context) => _DesktopLayout(child: child),
    );
  }
}

class _MobileLayout extends StatelessWidget {
  final Widget child;
  const _MobileLayout({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Artesanía DR',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(child: child),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0, // In a real app, bind to current internal route
        backgroundColor: Colors.white,
        indicatorColor: Theme.of(
          context,
        ).colorScheme.primary.withValues(alpha: 25),
        onDestinationSelected: (index) {
          if (index == 0) context.go('/');
          // Add other routes
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.store_outlined),
            selectedIcon: Icon(Icons.store),
            label: 'Tienda',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Carrito',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  final Widget child;
  const _DesktopLayout({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Desktop Header
          LayoutBuilder(
            builder: (context, constraints) {
              final isCompact = constraints.maxWidth < 1000;

              return Container(
                height: 80,
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 48),
                child: Row(
                  children: [
                    // Logo
                    InkWell(
                      onTap: () => context.go('/'),
                      child: Text(
                        'Artesanía DR',
                        style: Theme.of(
                          context,
                        ).textTheme.displayLarge?.copyWith(fontSize: 28),
                      ),
                    ),

                    if (!isCompact) ...[
                      const Spacer(flex: 1),
                      // Navigation Links
                      Row(
                        children: [
                          _NavLink(
                            label: 'INICIO',
                            onTap: () => context.go('/'),
                          ),
                          _NavLink(
                            label: 'TIENDA',
                            onTap: () => context.go('/'),
                          ),
                          _NavLink(
                            label: 'PULSERAS',
                            onTap: () {},
                          ), // Filter logic would go here
                          _NavLink(label: 'COLEARES', onTap: () {}),
                          _NavLink(
                            label: 'NOSOTROS',
                            onTap: () => context.go('/about'),
                          ),
                        ],
                      ),
                      const Spacer(flex: 1),
                    ] else
                      const Spacer(),

                    // Utilities
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.search),
                          onPressed: () {},
                          color: Colors.grey[800],
                        ),
                        IconButton(
                          icon: const Icon(Icons.person_outline),
                          onPressed: () {},
                          color: Colors.grey[800],
                        ),
                        // Always visible Cart
                        IconButton(
                          icon: const Icon(Icons.shopping_bag_outlined),
                          onPressed: () {},
                          color: Colors.grey[800],
                        ),
                        // Menu icon for compact mode
                        if (isCompact)
                          IconButton(
                            icon: const Icon(Icons.menu),
                            onPressed: () {
                              // Open drawer or modal
                            },
                            color: Colors.grey[800],
                          ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          const Divider(height: 1),
          // Scrollable Content
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _NavLink({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
            color: Colors.grey[800],
          ),
        ),
      ),
    );
  }
}
