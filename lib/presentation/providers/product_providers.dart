import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/i_product_repository.dart';
import '../../data/repositories/mock_product_repository.dart';

part 'product_providers.g.dart';

@riverpod
IProductRepository productRepository(Ref ref) {
  return MockProductRepository();
}

@riverpod
class ProductController extends _$ProductController {
  @override
  Future<List<Product>> build() async {
    final repository = ref.watch(productRepositoryProvider);
    return repository.fetchProducts();
  }
}

@riverpod
Future<List<Product>> similarProducts(Ref ref, String productId) {
  return ref.watch(productRepositoryProvider).fetchSimilarProducts(productId);
}
