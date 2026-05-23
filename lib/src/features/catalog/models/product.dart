import 'package:json_annotation/json_annotation.dart';
import '../../../core/utils/currency_formatter.dart';

part 'product.g.dart';

@JsonSerializable()
class Product {
  final String id;
  final String name;
  final String description;
  final double marketBasePrice;
  final double retailPrice;
  final double wholesalePrice;
  final int wholesaleThreshold;
  final String imageUrl;
  final String category;
  final bool isAvailable;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.marketBasePrice,
    required this.retailPrice,
    required this.wholesalePrice,
    required this.wholesaleThreshold,
    this.category = 'Uncategorized',
    this.imageUrl = '',
    this.isAvailable = true,
  });

  /// Factory constructor to create a Product from a JSON object
  factory Product.fromJson(Map<String, dynamic> json) => 
      _$ProductFromJson(json);

  /// Factory constructor to create a Product from a Firestore document
  factory Product.fromFirestore(Map<String, dynamic> data, String id) {
    final json = Map<String, dynamic>.from(data);
    json['id'] = id;
    json['wholesaleThreshold'] ??= 5; // default fallback
    json['category'] ??= 'Uncategorized';
    json['imageUrl'] ??= '';
    json['isAvailable'] ??= true;
    return Product.fromJson(json);
  }

  /// Convert Product to a Map for JSON
  Map<String, dynamic> toJson() => _$ProductToJson(this);

  /// Convert Product to a Map for Firestore
  Map<String, dynamic> toFirestore() {
    final data = toJson();
    data.remove('id'); // Remove id as it's the document key
    return data;
  }

  /// Get the applicable price based on the desired quantity
  double getPriceForQuantity(int quantity) {
    if (quantity >= wholesaleThreshold) {
      return wholesalePrice;
    }
    return retailPrice;
  }

  /// Get the formatted retail price in NGN
  String get formattedRetailPrice => formatNaira(retailPrice);

  /// Get the formatted wholesale price in NGN
  String get formattedWholesalePrice => formatNaira(wholesalePrice);

  /// Get the formatted market base price in NGN
  String get formattedMarketBasePrice => formatNaira(marketBasePrice);
}
