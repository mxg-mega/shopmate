import 'package:json_annotation/json_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'product_listing.g.dart';

enum ListingStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('approved')
  approved,
  @JsonValue('rejected')
  rejected,
}

extension ListingStatusExtension on ListingStatus {
  String get displayName {
    switch (this) {
      case ListingStatus.pending:
        return 'Pending Review';
      case ListingStatus.approved:
        return 'Approved';
      case ListingStatus.rejected:
        return 'Rejected';
    }
  }
}

@JsonSerializable(explicitToJson: true)
class ProductListing {
  @JsonKey(includeFromJson: true, includeToJson: false)
  final String id;
  final String productName;
  final String description;
  final double marketBasePrice;
  final double retailPrice;
  final double wholesalePrice;
  final int wholesaleThreshold;
  final String imageUrl;
  final String category;
  final String ownerId;
  final String ownerName;
  final ListingStatus status;
  final String? rejectionReason;
  final DateTime createdAt;
  final DateTime? reviewedAt;

  const ProductListing({
    this.id = '',
    required this.productName,
    required this.description,
    required this.marketBasePrice,
    required this.retailPrice,
    required this.wholesalePrice,
    this.wholesaleThreshold = 5,
    this.imageUrl = '',
    this.category = 'Uncategorized',
    required this.ownerId,
    required this.ownerName,
    this.status = ListingStatus.pending,
    this.rejectionReason,
    required this.createdAt,
    this.reviewedAt,
  });

  factory ProductListing.fromJson(Map<String, dynamic> json) =>
      _$ProductListingFromJson(json);

  Map<String, dynamic> toJson() => _$ProductListingToJson(this);

  factory ProductListing.fromFirestore(Map<String, dynamic> data, String id) {
    final json = Map<String, dynamic>.from(data);
    json['id'] = id;
    json['wholesaleThreshold'] ??= 5;
    json['category'] ??= 'Uncategorized';
    json['imageUrl'] ??= '';
    
    if (json['createdAt'] != null && json['createdAt'] is Timestamp) {
      json['createdAt'] = (json['createdAt'] as Timestamp).toDate().toIso8601String();
    }
    if (json['reviewedAt'] != null && json['reviewedAt'] is Timestamp) {
      json['reviewedAt'] = (json['reviewedAt'] as Timestamp).toDate().toIso8601String();
    }
    
    return ProductListing.fromJson(json);
  }

  Map<String, dynamic> toFirestore() {
    final data = toJson();
    data.remove('id');
    return data;
  }

  ProductListing copyWith({
    String? id,
    String? productName,
    String? description,
    double? marketBasePrice,
    double? retailPrice,
    double? wholesalePrice,
    int? wholesaleThreshold,
    String? imageUrl,
    String? category,
    String? ownerId,
    String? ownerName,
    ListingStatus? status,
    String? rejectionReason,
    DateTime? createdAt,
    DateTime? reviewedAt,
  }) {
    return ProductListing(
      id: id ?? this.id,
      productName: productName ?? this.productName,
      description: description ?? this.description,
      marketBasePrice: marketBasePrice ?? this.marketBasePrice,
      retailPrice: retailPrice ?? this.retailPrice,
      wholesalePrice: wholesalePrice ?? this.wholesalePrice,
      wholesaleThreshold: wholesaleThreshold ?? this.wholesaleThreshold,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      ownerId: ownerId ?? this.ownerId,
      ownerName: ownerName ?? this.ownerName,
      status: status ?? this.status,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      createdAt: createdAt ?? this.createdAt,
      reviewedAt: reviewedAt ?? this.reviewedAt,
    );
  }
}
