import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class MainScaffold extends StatelessWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => _MobileLayout(child: child),
      tablet: (context) => _DesktopLayout(
          child: child), // Tablet & Desktop share logic usually or split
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
      appBar: AppBar(title: const Text('Artesanía DR')),
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0, // Mock index
        onDestinationSelected: (index) {
          // generic routing logic
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.store), label: 'Catalog'),
          NavigationDestination(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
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
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: 0, // Mock index
            onDestinationSelected: (index) {},
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                  icon: Icon(Icons.store), label: Text('Catalog')),
              NavigationRailDestination(
                  icon: Icon(Icons.shopping_cart), label: Text('Cart')),
              NavigationRailDestination(
                  icon: Icon(Icons.person), label: Text('Profile')),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }
}
