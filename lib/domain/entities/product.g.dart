// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductImpl _$$ProductImplFromJson(Map<String, dynamic> json) =>
    _$ProductImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      crafterName: json['crafterName'] as String,
      description: json['description'] as String,
      images: (json['images'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      basePrice: (json['basePrice'] as num).toDouble(),
      stock: (json['stock'] as num).toInt(),
      isUnique: json['isUnique'] as bool,
      category: $enumDecode(_$ProductCategoryEnumMap, json['category']),
    );

Map<String, dynamic> _$$ProductImplToJson(_$ProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'crafterName': instance.crafterName,
      'description': instance.description,
      'images': instance.images,
      'basePrice': instance.basePrice,
      'stock': instance.stock,
      'isUnique': instance.isUnique,
      'category': _$ProductCategoryEnumMap[instance.category]!,
    };

const _$ProductCategoryEnumMap = {
  ProductCategory.souvenir: 'souvenir',
  ProductCategory.jewelry: 'jewelry',
  ProductCategory.clothing: 'clothing',
  ProductCategory.art: 'art',
  ProductCategory.food: 'food',
  ProductCategory.other: 'other',
};
