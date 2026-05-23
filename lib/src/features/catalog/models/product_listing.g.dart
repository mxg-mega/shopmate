// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_listing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductListing _$ProductListingFromJson(Map<String, dynamic> json) =>
    ProductListing(
      id: json['id'] as String? ?? '',
      productName: json['productName'] as String,
      description: json['description'] as String,
      marketBasePrice: (json['marketBasePrice'] as num).toDouble(),
      retailPrice: (json['retailPrice'] as num).toDouble(),
      wholesalePrice: (json['wholesalePrice'] as num).toDouble(),
      wholesaleThreshold: (json['wholesaleThreshold'] as num?)?.toInt() ?? 5,
      imageUrl: json['imageUrl'] as String? ?? '',
      category: json['category'] as String? ?? 'Uncategorized',
      ownerId: json['ownerId'] as String,
      ownerName: json['ownerName'] as String,
      status:
          $enumDecodeNullable(_$ListingStatusEnumMap, json['status']) ??
          ListingStatus.pending,
      rejectionReason: json['rejectionReason'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      reviewedAt: json['reviewedAt'] == null
          ? null
          : DateTime.parse(json['reviewedAt'] as String),
    );

Map<String, dynamic> _$ProductListingToJson(ProductListing instance) =>
    <String, dynamic>{
      'productName': instance.productName,
      'description': instance.description,
      'marketBasePrice': instance.marketBasePrice,
      'retailPrice': instance.retailPrice,
      'wholesalePrice': instance.wholesalePrice,
      'wholesaleThreshold': instance.wholesaleThreshold,
      'imageUrl': instance.imageUrl,
      'category': instance.category,
      'ownerId': instance.ownerId,
      'ownerName': instance.ownerName,
      'status': _$ListingStatusEnumMap[instance.status]!,
      'rejectionReason': instance.rejectionReason,
      'createdAt': instance.createdAt.toIso8601String(),
      'reviewedAt': instance.reviewedAt?.toIso8601String(),
    };

const _$ListingStatusEnumMap = {
  ListingStatus.pending: 'pending',
  ListingStatus.approved: 'approved',
  ListingStatus.rejected: 'rejected',
};
