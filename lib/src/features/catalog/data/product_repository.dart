import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/product.dart';

part 'product_repository.g.dart';

class ProductRepository {
  final FirebaseFirestore _firestore;

  ProductRepository(this._firestore);

  CollectionReference<Map<String, dynamic>> get _products =>
      _firestore.collection('products');

  /// Fetches a list of all available products
  Future<List<Product>> getProducts() async {
    final snapshot = await _products.where('isAvailable', isEqualTo: true).get();
    return snapshot.docs
        .map((doc) => Product.fromFirestore(doc.data(), doc.id))
        .toList();
  }

  /// Fetches a single product by its ID
  Future<Product?> getProductById(String id) async {
    final doc = await _products.doc(id).get();
    if (doc.exists && doc.data() != null) {
      return Product.fromFirestore(doc.data()!, doc.id);
    }
    return null;
  }

  /// Streams a list of all available products
  Stream<List<Product>> watchProducts() {
    return _products.where('isAvailable', isEqualTo: true).snapshots().map(
      (snapshot) => snapshot.docs
          .map((doc) => Product.fromFirestore(doc.data(), doc.id))
          .toList(),
    );
  }

  /// Updates just the pricing fields using patch update for minimal data usage
  Future<void> updateProductPrices(
    String id, {
    required double marketBasePrice,
    required double retailPrice,
    required double wholesalePrice,
  }) async {
    await _products.doc(id).update({
      'marketBasePrice': marketBasePrice,
      'retailPrice': retailPrice,
      'wholesalePrice': wholesalePrice,
    });
  }
}

/// Provider for FirebaseFirestore instance
@riverpod
FirebaseFirestore firebaseFirestore(Ref ref) {
  return FirebaseFirestore.instance;
}

/// Provider for ProductRepository
@riverpod
ProductRepository productRepository(Ref ref) {
  return ProductRepository(ref.watch(firebaseFirestoreProvider));
}
