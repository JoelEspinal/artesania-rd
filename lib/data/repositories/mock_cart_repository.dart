import '../../domain/entities/cart.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/i_cart_repository.dart';

class MockCartRepository implements ICartRepository {
  // In-memory storage
  Cart _currentCart = const Cart();

  @override
  Future<Cart> getCart() async {
    return _currentCart;
  }

  @override
  Future<void> addToCart(Product product) async {
    final currentItems = List<CartItem>.from(_currentCart.items);
    final index = currentItems.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      // Item exists, increment quantity
      final existingItem = currentItems[index];
      // Check stock limit
      if (existingItem.quantity < product.stock) {
        currentItems[index] = existingItem.copyWith(quantity: existingItem.quantity + 1);
      }
    } else {
      // New item
      if (product.stock > 0) {
        currentItems.add(CartItem(product: product, quantity: 1));
      }
    }

    _currentCart = _currentCart.copyWith(items: currentItems);
  }

  @override
  Future<void> removeFromCart(String productId) async {
    final currentItems = List<CartItem>.from(_currentCart.items);
    currentItems.removeWhere((item) => item.product.id == productId);
    _currentCart = _currentCart.copyWith(items: currentItems);
  }

  @override
  Future<void> updateQuantity(String productId, int quantity) async {
    if (quantity <= 0) {
      await removeFromCart(productId);
      return;
    }

    final currentItems = List<CartItem>.from(_currentCart.items);
    final index = currentItems.indexWhere((item) => item.product.id == productId);

    if (index != -1) {
      final item = currentItems[index];
      // Basic check against stock (should ideally be done in domain/usecase or here)
      if (quantity <= item.product.stock) {
        currentItems[index] = item.copyWith(quantity: quantity);
        _currentCart = _currentCart.copyWith(items: currentItems);
      }
    }
  }

  @override
  Future<void> clearCart() async {
    _currentCart = const Cart();
  }
}
