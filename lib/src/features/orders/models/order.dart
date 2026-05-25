import 'package:json_annotation/json_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../cart/models/cart_item.dart';

part 'order.g.dart';

enum OrderStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('confirmed')
  confirmed,
  @JsonValue('preparing')
  preparing,
  @JsonValue('ready')
  ready,
  @JsonValue('out_for_delivery')
  outForDelivery,
  @JsonValue('delivered')
  delivered,
  @JsonValue('cancelled')
  cancelled,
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
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.ready:
        return 'Ready';
      case OrderStatus.outForDelivery:
        return 'Out for Delivery';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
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
  final String userId;
  final List<CartItem> items;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final String deliveryMethod;
  final String? deliveryAddress;
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AppOrder({
    this.id = '',
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.deliveryMethod,
    this.deliveryAddress,
    this.status = OrderStatus.pending,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AppOrder.fromJson(Map<String, dynamic> json) =>
      _$AppOrderFromJson(json);

  Map<String, dynamic> toJson() => _$AppOrderToJson(this);

  factory AppOrder.fromFirestore(Map<String, dynamic> data, String id) {
    final json = Map<String, dynamic>.from(data);
    json['id'] = id;

    // Ensure status is handled if it's a string in Firestore
    if (json['status'] != null && json['status'] is String) {
      final String statusStr = json['status'];
      json['status'] = OrderStatus.values
          .firstWhere(
            (e) => e.displayTitle == statusStr,
            orElse: () => OrderStatus.pending,
          )
          .displayTitle;
    }

    // Convert Firestore Timestamp to DateTime string if necessary
    if (json['createdAt'] != null &&
        json['createdAt'] is! String &&
        json['createdAt'] is Timestamp) {
      json['createdAt'] = json['createdAt'].toDate().toIso8601String();
    }

    if (json['updatedAt'] != null &&
        json['updatedAt'] is! String &&
        json['updatedAt'] is Timestamp) {
      json['updatedAt'] = json['updatedAt'].toDate().toIso8601String();
    }

    return AppOrder.fromJson(json);
  }

  Map<String, dynamic> toFirestore() {
    final data = toJson();
    data.remove('id');
    return data;
  }

  AppOrder copyWith({
    String? id,
    String? userId,
    OrderStatus? status,
    String? deliveryAddress,
    DateTime? updatedAt,
  }) {
    return AppOrder(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items,
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      total: total,
      deliveryMethod: deliveryMethod,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      status: status ?? this.status,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
