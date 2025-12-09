import '../../domain/entities/product.dart';
import '../../domain/repositories/i_product_repository.dart';

class MockProductRepository implements IProductRepository {
  @override
  Future<List<Product>> fetchProducts() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    return [
      const Product(
        id: '1',
        name: 'Muñeca Limé Faceless Doll',
        crafterName: 'Maria Rodriguez',
        description: 'Traditional ceramic faceless doll representing the cultural mix of the Dominican Republic.',
        images: ['https://via.placeholder.com/300/FF0000/FFFFFF?text=Lime+Doll'],
        basePrice: 25.0,
        stock: 10,
        isUnique: false,
        category: ProductCategory.souvenir,
      ),
      const Product(
        id: '2',
        name: 'Larimar Silver Ring',
        crafterName: 'Santo Domingo Gems',
        description: 'Exquisite ring featuring the rare blue Larimar stone found only in DR.',
        images: ['https://via.placeholder.com/300/0000FF/FFFFFF?text=Larimar+Ring'],
        basePrice: 85.0,
        stock: 5,
        isUnique: false,
        category: ProductCategory.jewelry,
      ),
      const Product(
        id: '3',
        name: 'Hand-Rolled Siglo Cigar',
        crafterName: 'Don Pepin',
        description: 'Premium tobacco aged for 5 years, hand-rolled in Santiago.',
        images: ['https://via.placeholder.com/300/8B4513/FFFFFF?text=Cigar'],
        basePrice: 15.0,
        stock: 0, // Sold out test
        isUnique: false,
        category: ProductCategory.other,
      ),
      const Product(
        id: '4',
        name: 'Unique Amber Fossil',
        crafterName: 'Nature',
        description: 'A genuine piece of amber with a preserved insect. One of a kind.',
        images: ['https://via.placeholder.com/300/FFD700/000000?text=Amber+Fossil'],
        basePrice: 300.0,
        stock: 1,
        isUnique: true,
        category: ProductCategory.jewelry,
      ),
      const Product(
        id: '5',
        name: 'Wooden Guira',
        crafterName: 'Musica Raices',
        description: 'Traditional percussion instrument used in Merengue and Bachata.',
        images: ['https://via.placeholder.com/300/C0C0C0/000000?text=Guira'],
        basePrice: 20.0,
        stock: 15,
        isUnique: false,
        category: ProductCategory.souvenir, // Should trigger discount checks
      ),
      const Product(
        id: '6',
        name: 'Mama Juana Bottle',
        crafterName: 'Abuela Recetas',
        description: 'Herbal drink mix believed to have medicinal properties.',
        images: ['https://via.placeholder.com/300/550000/FFFFFF?text=Mama+Juana'],
        basePrice: 35.0,
        stock: 8,
        isUnique: false,
        category: ProductCategory.food,
      ),
    ];
  }

  @override
  Future<List<Product>> fetchSimilarProducts(String productId) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 600));
    
    // Get all products (in a real app, you'd filter differently)
    final allProducts = await fetchProducts();
    
    // Return products that are NOT the current one, taking up to 4
    return allProducts.where((p) => p.id != productId).take(4).toList();
  }
}
