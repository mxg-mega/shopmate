import 'package:json_annotation/json_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../cart/models/cart_item.dart';

part 'order.g.dart';

enum OrderStatus {
  @JsonValue('Pending')
  pending,
  @JsonValue('Sourcing at Market')
  sourcingAtMarket,
  @JsonValue('In Transit')
  inTransit,
  @JsonValue('Arrived/Ready for Pickup')
  readyForPickup,
}

// Helper extension for UI display
extension OrderStatusExtension on OrderStatus {
  String get displayTitle {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.sourcingAtMarket:
        return 'Sourcing at Market';
      case OrderStatus.inTransit:
        return 'In Transit';
      case OrderStatus.readyForPickup:
        return 'Arrived/Ready for Pickup';
    }
  }
}

@JsonSerializable(explicitToJson: true)
class AppOrder {
  @JsonKey(includeFromJson: true, includeToJson: false)
  final String id;
  final List<CartItem> items;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final String deliveryMethod;
  final OrderStatus
  status; // Revert to enum as requested, will fix g.dart via run
  final DateTime createdAt;

  const AppOrder({
    this.id = '',
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.deliveryMethod,
    this.status = OrderStatus.pending,
    required this.createdAt,
  });

  factory AppOrder.fromJson(Map<String, dynamic> json) =>
      _$AppOrderFromJson(json);

  Map<String, dynamic> toJson() => _$AppOrderToJson(this);

  factory AppOrder.fromFirestore(Map<String, dynamic> data, String id) {
    // Explicitly handle string-to-enum transition in fromFirestore to bypass json_serializable strictly-typed string mapping issues
    final json = Map<String, dynamic>.from(data);
    json['id'] = id;

    // Ensure status is handled if it's a string in Firestore
    if (json['status'] != null && json['status'] is String) {
      // Find the enum which matches the JsonValue string
      final String statusStr = json['status'];
      json['status'] = OrderStatus.values
          .firstWhere(
            (e) => e.displayTitle == statusStr,
            orElse: () => OrderStatus.pending,
          )
          .displayTitle; // Use displayTitle to match @JsonValue (e.g., 'Pending')
    }

    // Convert Firestore Timestamp to DateTime string if necessary
    if (json['createdAt'] != null &&
        json['createdAt'] is! String &&
        json['createdAt'] is Timestamp) {
      json['createdAt'] = json['createdAt'].toDate().toIso8601String();
    }

    return AppOrder.fromJson(json);
  }

  Map<String, dynamic> toFirestore() {
    final data = toJson();
    data.remove('id');
    return data;
  }

  AppOrder copyWith({String? id, OrderStatus? status}) {
    return AppOrder(
      id: id ?? this.id,
      items: items,
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      total: total,
      deliveryMethod: deliveryMethod,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }
}
