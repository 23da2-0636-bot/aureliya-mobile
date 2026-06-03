import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/models.dart';

class ProductService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Stream all products
  Stream<List<Product>> getProducts() {
    return _db.collection('products').snapshots().map(
          (snap) => snap.docs.map((d) => Product.fromFirestore(d)).toList(),
        );
  }

  // Stream products filtered by category
  Stream<List<Product>> getProductsByCategory(String categoryId) {
    return _db
        .collection('products')
        .where('categoryId', isEqualTo: categoryId)
        .where('isAvailable', isEqualTo: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Product.fromFirestore(d)).toList());
  }

  // Stream all categories ordered
  Stream<List<Category>> getCategories() {
    return _db
        .collection('categories')
        .orderBy('order')
        .snapshots()
        .map((snap) => snap.docs.map((d) => Category.fromFirestore(d)).toList());
  }

  // Seed database: batch write products and categories
  Future<void> seedDatabase(
    List<Category> categories,
    List<Product> products,
  ) async {
    final batch = _db.batch();

    // Seed categories
    for (final cat in categories) {
      final ref = _db.collection('categories').doc(cat.id);
      batch.set(ref, cat.toMap());
    }

    // Seed products
    for (final product in products) {
      final ref = _db.collection('products').doc(product.id);
      batch.set(ref, product.toMap());
    }

    await batch.commit();
  }

  // Check if database already seeded
  Future<bool> isDatabaseSeeded() async {
    final snap = await _db.collection('products').limit(1).get();
    return snap.docs.isNotEmpty;
  }
}
