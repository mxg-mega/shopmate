import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/category.dart';
import 'product_repository.dart';

part 'category_repository.g.dart';

class CategoryRepository {
  final FirebaseFirestore _firestore;

  CategoryRepository(this._firestore);

  CollectionReference<Map<String, dynamic>> get _categories =>
      _firestore.collection('categories');

  /// Fetches a list of all active categories
  Future<List<Category>> getCategories() async {
    final snapshot = await _categories.where('isActive', isEqualTo: true).get();
    return snapshot.docs
        .map((doc) => Category.fromFirestore(doc.data(), doc.id))
        .toList();
  }

  /// Streams a list of all active categories
  Stream<List<Category>> watchCategories() {
    return _categories.where('isActive', isEqualTo: true).snapshots().map(
      (snapshot) => snapshot.docs
          .map((doc) => Category.fromFirestore(doc.data(), doc.id))
          .toList(),
    );
  }

  /// Creates a new category
  Future<void> createCategory(Category category) async {
    await _categories.doc(category.id).set(category.toFirestore());
  }

  /// Updates an existing category
  Future<void> updateCategory(Category category) async {
    await _categories.doc(category.id).update({
      'name': category.name,
      'description': category.description,
      'isActive': category.isActive,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Deletes a category (soft delete by setting isActive to false)
  Future<void> deleteCategory(String categoryId) async {
    await _categories.doc(categoryId).update({
      'isActive': false,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Fetches a single category by its ID
  Future<Category?> getCategoryById(String id) async {
    final doc = await _categories.doc(id).get();
    if (doc.exists && doc.data() != null) {
      return Category.fromFirestore(doc.data()!, doc.id);
    }
    return null;
  }
}

/// Provider for CategoryRepository
@riverpod
CategoryRepository categoryRepository(Ref ref) {
  return CategoryRepository(ref.watch(firebaseFirestoreProvider));
}
