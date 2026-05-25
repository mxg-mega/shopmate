import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/shop.dart';
import '../../catalog/data/product_repository.dart';

part 'shop_repository.g.dart';

class ShopRepository {
  final FirebaseFirestore _firestore;

  ShopRepository(this._firestore);

  CollectionReference<Map<String, dynamic>> get _shops =>
      _firestore.collection('shops');

  /// Creates a new shop profile
  Future<void> createShop(Shop shop) async {
    await _shops.doc(shop.id).set(shop.toFirestore());
  }

  /// Updates an existing shop profile
  Future<void> updateShop(Shop shop) async {
    await _shops.doc(shop.id).update({
      'name': shop.name,
      'description': shop.description,
      'location': shop.location,
      'phone': shop.phone,
      'imageUrl': shop.imageUrl,
      'isActive': shop.isActive,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Fetches a shop by owner ID
  Future<Shop?> getShopByOwnerId(String ownerId) async {
    final snapshot = await _shops.where('ownerId', isEqualTo: ownerId).limit(1).get();
    if (snapshot.docs.isEmpty) return null;
    final doc = snapshot.docs.first;
    return Shop.fromFirestore(doc.data(), doc.id);
  }

  /// Streams a shop by owner ID
  Stream<Shop?> watchShopByOwnerId(String ownerId) {
    return _shops.where('ownerId', isEqualTo: ownerId).limit(1).snapshots().map(
      (snapshot) {
        if (snapshot.docs.isEmpty) return null;
        final doc = snapshot.docs.first;
        return Shop.fromFirestore(doc.data(), doc.id);
      },
    );
  }

  /// Fetches a single shop by its ID
  Future<Shop?> getShopById(String id) async {
    final doc = await _shops.doc(id).get();
    if (doc.exists && doc.data() != null) {
      return Shop.fromFirestore(doc.data()!, doc.id);
    }
    return null;
  }

  /// Streams a single shop by its ID
  Stream<Shop?> watchShopById(String id) {
    return _shops.doc(id).snapshots().map(
      (snapshot) {
        if (!snapshot.exists) return null;
        final data = snapshot.data();
        if (data == null) return null;
        return Shop.fromFirestore(data, snapshot.id);
      },
    );
  }
}
