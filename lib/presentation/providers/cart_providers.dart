import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/cart.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/i_cart_repository.dart';
import '../../data/repositories/mock_cart_repository.dart';

part 'cart_providers.g.dart';

// Single instance of repository
final _cartRepository = MockCartRepository();

@riverpod
ICartRepository cartRepository(Ref ref) {
  return _cartRepository;
}

@riverpod
class CartController extends _$CartController {
  @override
  Future<Cart> build() async {
    final repository = ref.watch(cartRepositoryProvider);
    return repository.getCart();
  }

  Future<void> addToCart(Product product) async {
    final repository = ref.read(cartRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await repository.addToCart(product);
      return repository.getCart();
    });
  }

  Future<void> removeFromCart(String productId) async {
    final repository = ref.read(cartRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await repository.removeFromCart(productId);
      return repository.getCart();
    });
  }

  Future<void> updateQuantity(String productId, int quantity) async {
    final repository = ref.read(cartRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await repository.updateQuantity(productId, quantity);
      return repository.getCart();
    });
  }
}
