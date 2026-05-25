import 'package:json_annotation/json_annotation.dart';
import '../../catalog/models/product.dart';

part 'cart_item.g.dart';

@JsonSerializable(explicitToJson: true)
class CartItem {
  final Product product;
  final int quantity;
  final double priceAtAdd;
  final DateTime addedAt;

  const CartItem({
    required this.product,
    required this.quantity,
    required this.priceAtAdd,
    required this.addedAt,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => _$CartItemFromJson(json);
  Map<String, dynamic> toJson() => _$CartItemToJson(this);

  CartItem copyWith({
    Product? product,
    int? quantity,
    double? priceAtAdd,
    DateTime? addedAt,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      priceAtAdd: priceAtAdd ?? this.priceAtAdd,
      addedAt: addedAt ?? this.addedAt,
    );
  }
}
