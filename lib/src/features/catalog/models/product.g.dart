// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
  id: json['id'] as String,
  shopId: json['shopId'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  category: json['category'] as String? ?? 'Uncategorized',
  images:
      (json['images'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  marketPrice: (json['marketPrice'] as num).toDouble(),
  retailPrice: (json['retailPrice'] as num).toDouble(),
  wholesalePrice: (json['wholesalePrice'] as num).toDouble(),
  wholesaleThreshold: (json['wholesaleThreshold'] as num?)?.toInt() ?? 5,
  unit: json['unit'] as String? ?? 'piece',
  stock: (json['stock'] as num?)?.toInt() ?? 0,
  isAvailable: json['isAvailable'] as bool? ?? true,
  isFeatured: json['isFeatured'] as bool? ?? false,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
  reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
  'id': instance.id,
  'shopId': instance.shopId,
  'name': instance.name,
  'description': instance.description,
  'category': instance.category,
  'images': instance.images,
  'marketPrice': instance.marketPrice,
  'retailPrice': instance.retailPrice,
  'wholesalePrice': instance.wholesalePrice,
  'wholesaleThreshold': instance.wholesaleThreshold,
  'unit': instance.unit,
  'stock': instance.stock,
  'isAvailable': instance.isAvailable,
  'isFeatured': instance.isFeatured,
  'tags': instance.tags,
  'rating': instance.rating,
  'reviewCount': instance.reviewCount,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
