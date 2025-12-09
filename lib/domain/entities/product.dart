import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';
part 'product.g.dart';

enum ProductCategory { souvenir, jewelry, clothing, art, food, other }

@freezed
abstract class Product with _$Product {
  const Product._(); // Needed for custom getters

  const factory Product({
    required String id,
    required String name,
    required String crafterName,
    required String description,
    required List<String> images,
    required double basePrice,
    required int stock,
    required bool isUnique,
    required ProductCategory category,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  double get finalPrice {
    final now = DateTime.now();
    final isIndependenceDay = now.month == 2 && now.day == 27;

    if (isIndependenceDay && category == ProductCategory.souvenir) {
      return basePrice * 0.85; // 15% discount
    }
    return basePrice;
  }
}
