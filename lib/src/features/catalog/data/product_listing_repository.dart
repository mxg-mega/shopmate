import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/product_listing.dart';

part 'product_listing_repository.g.dart';

class ProductListingRepository {
  final FirebaseFirestore _firestore;

  ProductListingRepository(this._firestore);

  CollectionReference<Map<String, dynamic>> get _listings =>
      _firestore.collection('product_listings');

  CollectionReference<Map<String, dynamic>> get _products =>
      _firestore.collection('products');

  /// Create a new product listing (by business owner)
  Future<String> createListing(ProductListing listing) async {
    final data = listing.toFirestore();
    data['createdAt'] = FieldValue.serverTimestamp();
    final docRef = await _listings.add(data);
    return docRef.id;
  }

  /// Update an existing listing
  Future<void> updateListing(ProductListing listing) async {
    if (listing.id.isEmpty) return;
    await _listings.doc(listing.id).update(listing.toFirestore());
  }

  /// Delete a listing
  Future<void> deleteListing(String listingId) async {
    if (listingId.isEmpty) return;
    await _listings.doc(listingId).delete();
  }

  /// Stream listings for a specific business owner
  Stream<List<ProductListing>> watchOwnerListings(String ownerId) {
    return _listings
        .where('ownerId', isEqualTo: ownerId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductListing.fromFirestore(doc.data(), doc.id))
            .toList());
  }

  /// Stream all pending listings (for admin review)
  Stream<List<ProductListing>> watchPendingListings() {
    return _listings
        .where('status', isEqualTo: 'pending')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductListing.fromFirestore(doc.data(), doc.id))
            .toList());
  }

  /// Stream all listings (for admin)
  Stream<List<ProductListing>> watchAllListings() {
    return _listings
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductListing.fromFirestore(doc.data(), doc.id))
            .toList());
  }

  /// Approve a listing and create the product
  Future<void> approveListing(String listingId) async {
    final listingDoc = await _listings.doc(listingId).get();
    if (!listingDoc.exists) return;

    final listing = ProductListing.fromFirestore(listingDoc.data()!, listingDoc.id);

    // Create product in products collection
    await _products.add({
      'name': listing.productName,
      'description': listing.description,
      'marketBasePrice': listing.marketBasePrice,
      'retailPrice': listing.retailPrice,
      'wholesalePrice': listing.wholesalePrice,
      'wholesaleThreshold': listing.wholesaleThreshold,
      'imageUrl': listing.imageUrl,
      'category': listing.category,
      'isAvailable': true,
      'ownerId': listing.ownerId,
      'listingId': listingId,
      'createdAt': FieldValue.serverTimestamp(),
    });

    // Update listing status
    await _listings.doc(listingId).update({
      'status': 'approved',
      'reviewedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Reject a listing with a reason
  Future<void> rejectListing(String listingId, String reason) async {
    await _listings.doc(listingId).update({
      'status': 'rejected',
      'rejectionReason': reason,
      'reviewedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Get a single listing by ID
  Future<ProductListing?> getListingById(String id) async {
    final doc = await _listings.doc(id).get();
    if (doc.exists && doc.data() != null) {
      return ProductListing.fromFirestore(doc.data()!, doc.id);
    }
    return null;
  }
}

@riverpod
ProductListingRepository productListingRepository(Ref ref) {
  return ProductListingRepository(FirebaseFirestore.instance);
}
