import 'package:json_annotation/json_annotation.dart';
import '../../../core/utils/currency_formatter.dart';

part 'product.g.dart';

@JsonSerializable()
class Product {
  final String id;
  final String shopId;
  final String name;
  final String description;
  final String category;
  final List<String> images;
  final double marketPrice;
  final double retailPrice;
  final double wholesalePrice;
  final int wholesaleThreshold;
  final String unit;
  final int stock;
  final bool isAvailable;
  final bool isFeatured;
  final List<String> tags;
  final double rating;
  final int reviewCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Product({
    required this.id,
    required this.shopId,
    required this.name,
    required this.description,
    this.category = 'Uncategorized',
    this.images = const [],
    required this.marketPrice,
    required this.retailPrice,
    required this.wholesalePrice,
    this.wholesaleThreshold = 5,
    this.unit = 'piece',
    this.stock = 0,
    this.isAvailable = true,
    this.isFeatured = false,
    this.tags = const [],
    this.rating = 0.0,
    this.reviewCount = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Factory constructor to create a Product from a JSON object
  factory Product.fromJson(Map<String, dynamic> json) => 
      _$ProductFromJson(json);

  /// Factory constructor to create a Product from a Firestore document
  factory Product.fromFirestore(Map<String, dynamic> data, String id) {
    final json = Map<String, dynamic>.from(data);
    json['id'] = id;
    json['wholesaleThreshold'] ??= 5;
    json['category'] ??= 'Uncategorized';
    json['images'] ??= [];
    json['unit'] ??= 'piece';
    json['stock'] ??= 0;
    json['isAvailable'] ??= true;
    json['isFeatured'] ??= false;
    json['tags'] ??= [];
    json['rating'] ??= 0.0;
    json['reviewCount'] ??= 0;
    
    // Handle timestamp conversion
    if (json['createdAt'] != null && json['createdAt'] is! DateTime) {
      json['createdAt'] = DateTime.now().toIso8601String();
    }
    if (json['updatedAt'] != null && json['updatedAt'] is! DateTime) {
      json['updatedAt'] = DateTime.now().toIso8601String();
    }
    
    return Product.fromJson(json);
  }

  /// Convert Product to a Map for JSON
  Map<String, dynamic> toJson() => _$ProductToJson(this);

  /// Convert Product to a Map for Firestore
  Map<String, dynamic> toFirestore() {
    final data = toJson();
    data.remove('id');
    return data;
  }

  /// Get the applicable price based on the desired quantity
  double getPriceForQuantity(int quantity) {
    if (quantity >= wholesaleThreshold) {
      return wholesalePrice;
    }
    return retailPrice;
  }

  /// Get the first image URL or empty string
  String get imageUrl => images.isNotEmpty ? images.first : '';

  /// Get the formatted retail price in NGN
  String get formattedRetailPrice => formatNaira(retailPrice);

  /// Get the formatted wholesale price in NGN
  String get formattedWholesalePrice => formatNaira(wholesalePrice);

  /// Get the formatted market price in NGN
  String get formattedMarketPrice => formatNaira(marketPrice);

  Product copyWith({
    String? id,
    String? shopId,
    String? name,
    String? description,
    String? category,
    List<String>? images,
    double? marketPrice,
    double? retailPrice,
    double? wholesalePrice,
    int? wholesaleThreshold,
    String? unit,
    int? stock,
    bool? isAvailable,
    bool? isFeatured,
    List<String>? tags,
    double? rating,
    int? reviewCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Product(
      id: id ?? this.id,
      shopId: shopId ?? this.shopId,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      images: images ?? this.images,
      marketPrice: marketPrice ?? this.marketPrice,
      retailPrice: retailPrice ?? this.retailPrice,
      wholesalePrice: wholesalePrice ?? this.wholesalePrice,
      wholesaleThreshold: wholesaleThreshold ?? this.wholesaleThreshold,
      unit: unit ?? this.unit,
      stock: stock ?? this.stock,
      isAvailable: isAvailable ?? this.isAvailable,
      isFeatured: isFeatured ?? this.isFeatured,
      tags: tags ?? this.tags,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
