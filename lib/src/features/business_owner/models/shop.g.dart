// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Shop _$ShopFromJson(Map<String, dynamic> json) => Shop(
  id: json['id'] as String,
  ownerId: json['ownerId'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  location: json['location'] as String,
  phone: json['phone'] as String,
  imageUrl: json['imageUrl'] as String? ?? '',
  isActive: json['isActive'] as bool? ?? true,
  createdAt: Shop._fromJson(json['createdAt']),
  updatedAt: Shop._fromJson(json['updatedAt']),
);

Map<String, dynamic> _$ShopToJson(Shop instance) => <String, dynamic>{
  'id': instance.id,
  'ownerId': instance.ownerId,
  'name': instance.name,
  'description': instance.description,
  'location': instance.location,
  'phone': instance.phone,
  'imageUrl': instance.imageUrl,
  'isActive': instance.isActive,
  'createdAt': Shop._toJson(instance.createdAt),
  'updatedAt': Shop._toJson(instance.updatedAt),
};
