import 'dart:async';
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/product_service.dart';
import '../data/seed_data.dart';

class ProductProvider with ChangeNotifier {
  final ProductService _service = ProductService();

  List<Product> _products = [];
  List<Category> _categories = [];
  String? _selectedCategoryId;
  bool _isLoading = false;
  bool _isSeeding = false;
  String? _errorMessage;

  StreamSubscription<List<Product>>? _productsSub;
  StreamSubscription<List<Category>>? _categoriesSub;

  List<Product> get products {
    if (_selectedCategoryId == null) return _products;
    return _products
        .where((p) => p.categoryId == _selectedCategoryId)
        .toList();
  }

  List<Category> get categories => _categories;
  String? get selectedCategoryId => _selectedCategoryId;
  bool get isLoading => _isLoading;
  bool get isSeeding => _isSeeding;
  String? get errorMessage => _errorMessage;
  bool get hasProducts => _products.isNotEmpty;

  void init() {
    _isLoading = true;
    notifyListeners();

    _categoriesSub = _service.getCategories().listen(
      (cats) {
        _categories = cats;
        notifyListeners();
      },
      onError: (e) {
        _errorMessage = 'Failed to load categories.';
        notifyListeners();
      },
    );

    _productsSub = _service.getProducts().listen(
      (prods) {
        _products = prods;
        _isLoading = false;
        notifyListeners();
      },
      onError: (e) {
        _isLoading = false;
        _errorMessage = 'Failed to load products.';
        notifyListeners();
      },
    );
  }

  void setCategory(String? categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  Future<bool> seedDatabase() async {
    _isSeeding = true;
    notifyListeners();
    try {
      await _service.seedDatabase(seedCategories, seedProducts);
      _isSeeding = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isSeeding = false;
      _errorMessage = 'Seeding failed: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> isDatabaseSeeded() => _service.isDatabaseSeeded();

  @override
  void dispose() {
    _productsSub?.cancel();
    _categoriesSub?.cancel();
    super.dispose();
  }
}
