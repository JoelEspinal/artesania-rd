import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../domain/entities/product.dart';
import '../providers/product_providers.dart';
import '../providers/cart_providers.dart';
import 'catalog_screen.dart';

class ProductDetailsScreen extends ConsumerWidget {
  final String productId;

  const ProductDetailsScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: productsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('Error: $err')),
          data: (products) {
            final product = products.firstWhere(
              (p) => p.id == productId,
              orElse: () => throw Exception('Product not found'),
            );
            return _ProductDetailsContent(product: product);
          },
        ),
      ),
    );
  }
}

class _ProductDetailsContent extends StatelessWidget {
  final Product product;

  const _ProductDetailsContent({required this.product});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => _MobileLayout(product: product),
      desktop: (context) => _DesktopLayout(product: product),
      tablet: (context) => _DesktopLayout(
        product: product,
      ), // Treat tablet as desktop for this view
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  final Product product;

  const _DesktopLayout({required this.product});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column: Image Gallery
              Expanded(
                flex: 1,
                child: _ProductImageGallery(images: product.images),
              ),
              const SizedBox(width: 48),
              // Right Column: Details
              Expanded(flex: 1, child: _ProductInfoSection(product: product)),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileLayout extends StatelessWidget {
  final Product product;

  const _MobileLayout({required this.product});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 400,
          pinned: true,
          stretch: true,
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black), // Ensure back button is visible
          flexibleSpace: FlexibleSpaceBar(
            stretchModes: const [StretchMode.zoomBackground],
            background: product.images.isNotEmpty
                ? Image.network(
                    product.images.first,
                    fit: BoxFit.cover,
                  )
                : Container(color: Colors.grey[200]),
          ),
        ),
        SliverToBoxAdapter(
          child: Container(
            transform: Matrix4.translationValues(0.0, -20.0, 0.0), // Negative overlap
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
            ),
            padding: const EdgeInsets.only(
              left: 24.0,
              right: 24.0,
              top: 32.0, // Extra top padding to account for overlap
              bottom: 24.0, 
            ),
            child: _ProductInfoSection(product: product, scrollable: false),
          ),
        ),
      ],
    );
  }
}

class _ProductImageGallery extends StatelessWidget {
  final List<String> images;
  final bool isMobile;

  const _ProductImageGallery({required this.images, this.isMobile = false});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: isMobile ? 1.0 : 0.8,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: Colors.grey[100],
          image: DecorationImage(
            image: NetworkImage(images.isNotEmpty ? images.first : ''),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class _ProductInfoSection extends ConsumerWidget {
  final Product product;
  final bool scrollable;

  const _ProductInfoSection({required this.product, this.scrollable = true});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final hasDiscount = product.finalPrice < product.basePrice;

    Widget content = Column( // Remove SingleChildScrollView here
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          if (hasDiscount)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: theme.colorScheme.secondary.withAlpha(10),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'OFERTA ESPECIAL',
                style: TextStyle(
                  color: theme.colorScheme.secondary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          Text(
            product.name,
            style: theme.textTheme.displayLarge?.copyWith(fontSize: 32),
          ),
          const SizedBox(height: 8),
          Text(
            'Por ${product.crafterName}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${product.finalPrice.toStringAsFixed(2)}',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (hasDiscount) ...[
                const SizedBox(width: 12),
                Text(
                  '\$${product.basePrice.toStringAsFixed(2)}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    decoration: TextDecoration.lineThrough,
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 24),
          Text(
            product.description,
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.6,
              color: Colors.grey[800],
            ),
          ),
          const SizedBox(height: 32),
          // Stock Status
          if (product.stock > 0)
            Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'En Stock (${product.stock} disponibles)',
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            )
          else
            Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Agotado',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          const SizedBox(height: 32),
          // Add to Cart Button (Full Width)
          SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton.icon(
              onPressed: product.stock > 0
                  ? () {
                      ref
                          .read(cartControllerProvider.notifier)
                          .addToCart(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${product.name} añadido al carrito'),
                        ),
                      );
                    }
                  : null,
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text('AÑADIR AL CARRITO'),
              style: FilledButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 24),

          const SizedBox(height: 48),
          // Similar Products Section
          Text(
            'Productos Similares',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            padding: const EdgeInsets.all(2),
            scrollDirection: Axis.horizontal,
            child: _SimilarProductsList(productId: product.id),
          ),
        ],
      );
      
    return scrollable ? SingleChildScrollView(child: content) : content;
  }
}

class _SimilarProductsList extends ConsumerWidget {
  final String productId;
  const _SimilarProductsList({required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final similarAsync = ref.watch(similarProductsProvider(productId));

    return similarAsync.when(
      data: (products) {
        if (products.isEmpty) return const SizedBox.shrink();

        return SizedBox(
          height: 280, // Height for card + text
          child: ListView.separated(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              // Reuse ProductCard but maybe smaller?
              // For now standard size is fine, just constrained by height/width
              return SizedBox(
                width: 200,
                child: ProductCard(product: products[index]),
              );
            },
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

class _USPItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _USPItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.grey[600], size: 28),
        const SizedBox(height: 8),
        Text(text, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }
}
