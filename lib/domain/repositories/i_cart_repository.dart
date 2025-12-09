import '../entities/cart.dart';
import '../entities/product.dart';

abstract class ICartRepository {
  Future<Cart> getCart();
  Future<void> addToCart(Product product);
  Future<void> removeFromCart(String productId);
  Future<void> updateQuantity(String productId, int quantity);
  Future<void> clearCart();
}
