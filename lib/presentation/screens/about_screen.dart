import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Sobre Nosotros',
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(height: 16),
              Text(
                'Conectando Artesanos con el Mundo',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 48),
              // Story Section
              Text(
                'Artesanía DR nació con una misión simple: llevar la belleza y la cultura de la República Dominicana a cada rincón del mundo. Trabajamos directamente con artesanos locales, asegurando precios justos y preservando técnicas tradicionales que han pasado de generación en generación.',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(height: 1.8, fontSize: 18),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              // Values Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  return Wrap(
                    spacing: 32,
                    runSpacing: 32,
                    alignment: WrapAlignment.center,
                    children: const [
                      _ValueCard(
                        icon: Icons.handshake_outlined,
                        title: 'Comercio Justo',
                        description:
                            'Apoyamos directamente a las comunidades locales.',
                      ),
                      _ValueCard(
                        icon: Icons.diamond_outlined,
                        title: 'Calidad Premium',
                        description:
                            'Cada pieza es seleccionada y verificada a mano.',
                      ),
                      _ValueCard(
                        icon: Icons.eco_outlined,
                        title: 'Sostenible',
                        description:
                            'Materiales naturales y procesos respetuosos.',
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ValueCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _ValueCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Column(
        children: [
          Icon(icon, size: 48, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}
