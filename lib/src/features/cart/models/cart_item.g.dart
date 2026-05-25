// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartItem _$CartItemFromJson(Map<String, dynamic> json) => CartItem(
  product: Product.fromJson(json['product'] as Map<String, dynamic>),
  quantity: (json['quantity'] as num).toInt(),
  priceAtAdd: (json['priceAtAdd'] as num).toDouble(),
  addedAt: DateTime.parse(json['addedAt'] as String),
);

Map<String, dynamic> _$CartItemToJson(CartItem instance) => <String, dynamic>{
  'product': instance.product.toJson(),
  'quantity': instance.quantity,
  'priceAtAdd': instance.priceAtAdd,
  'addedAt': instance.addedAt.toIso8601String(),
};
