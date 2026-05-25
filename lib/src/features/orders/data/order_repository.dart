import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/order.dart';

part 'order_repository.g.dart';

class OrderRepository {
  final FirebaseFirestore _firestore;

  OrderRepository(this._firestore);

  CollectionReference<Map<String, dynamic>> get _orders =>
      _firestore.collection('orders');

  /// Creates a new order document in the orders collection
  Future<void> createOrder(AppOrder order) async {
    final data = order.toFirestore();
    // Override the string date with a Firestore Timestamp for better querying inside the db
    data['createdAt'] = FieldValue.serverTimestamp();
    data['updatedAt'] = FieldValue.serverTimestamp();
    await _orders.add(data);
  }

  /// Gets a specific order by ID
  Future<AppOrder?> getOrderById(String orderId) async {
    final doc = await _orders.doc(orderId).get();
    if (!doc.exists) return null;
    return AppOrder.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
  }

  /// Streams orders for a specific user
  Stream<List<AppOrder>> watchUserOrders(String userId) {
    return _orders
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => AppOrder.fromFirestore(doc.data(), doc.id))
              .toList(),
        );
  }

  /// Streams all orders (for admin)
  Stream<List<AppOrder>> watchAllOrders() {
    return _orders
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => AppOrder.fromFirestore(doc.data(), doc.id))
              .toList(),
        );
  }

  /// Streams orders for a specific user or generally (depending on auth in the future)
  Stream<List<AppOrder>> watchOrders() {
    return _orders
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => AppOrder.fromFirestore(doc.data(), doc.id))
              .toList(),
        );
  }

  /// Updates the status of an existing order and triggers notifications
  Future<void> updateOrderStatus(String orderId, OrderStatus newStatus) async {
    if (orderId.isEmpty) return;

    await _orders.doc(orderId).update({
      'status': newStatus.displayTitle,
      'updatedAt': FieldValue.serverTimestamp(),
    });

    if (newStatus == OrderStatus.inTransit) {
      _sendPushNotification(orderId, 'Your order is now In Transit!');
    }
  }

  /// Cancels an order
  Future<void> cancelOrder(String orderId) async {
    if (orderId.isEmpty) return;
    await _orders.doc(orderId).update({
      'status': OrderStatus.cancelled.displayTitle,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // Push Notification Skeleton
  void _sendPushNotification(String orderId, String message) {
    debugPrint('🔔 [PUSH NOTIFICATION] Order $orderId: $message');
    // TODO: Integrate FirebaseMessaging.instance.sendMessage(...)
  }
}

/// Provider for OrderRepository
@riverpod
OrderRepository orderRepository(Ref ref) {
  return OrderRepository(FirebaseFirestore.instance);
}
