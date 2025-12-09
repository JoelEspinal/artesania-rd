import 'package:freezed_annotation/freezed_annotation.dart';
import 'cart_item.dart';

part 'cart.freezed.dart';
part 'cart.g.dart';

@freezed
abstract class Cart with _$Cart {
  const Cart._();

  const factory Cart({
    @Default([]) List<CartItem> items,
  }) = _Cart;

  factory Cart.fromJson(Map<String, dynamic> json) => _$CartFromJson(json);

  double get totalPrice {
    return items.fold(
        0, (total, item) => total + (item.product.finalPrice * item.quantity));
  }

  int get totalItems {
    return items.fold(0, (total, item) => total + item.quantity);
  }
}
