// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  marketBasePrice: (json['marketBasePrice'] as num).toDouble(),
  retailPrice: (json['retailPrice'] as num).toDouble(),
  wholesalePrice: (json['wholesalePrice'] as num).toDouble(),
  wholesaleThreshold: (json['wholesaleThreshold'] as num).toInt(),
  category: json['category'] as String? ?? 'Uncategorized',
  imageUrl: json['imageUrl'] as String? ?? '',
  isAvailable: json['isAvailable'] as bool? ?? true,
);

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'marketBasePrice': instance.marketBasePrice,
  'retailPrice': instance.retailPrice,
  'wholesalePrice': instance.wholesalePrice,
  'wholesaleThreshold': instance.wholesaleThreshold,
  'imageUrl': instance.imageUrl,
  'category': instance.category,
  'isAvailable': instance.isAvailable,
};
