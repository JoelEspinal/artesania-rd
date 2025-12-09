import '../entities/product.dart';

abstract class IProductRepository {
  Future<List<Product>> fetchProducts();
  Future<List<Product>> fetchSimilarProducts(String productId);
}
