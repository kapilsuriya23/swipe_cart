import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../data/dummy_products.dart';

/// Manages the product deck – 4 products shown at a time in a 2×2 grid.
class ProductProvider extends ChangeNotifier {
  final List<Product> _allProducts = List.from(dummyProducts);
  int _currentBatchIndex = 0;
  static const int _batchSize = 4;

  List<Product> _currentBatch = [];

  ProductProvider() {
    _loadNextBatch();
  }

  List<Product> get currentBatch => List.from(_currentBatch);
  bool get hasMore => _currentBatchIndex < _allProducts.length;
  int get totalProducts => _allProducts.length;

  /// Load the next 4 products.
  void _loadNextBatch() {
    if (_currentBatchIndex >= _allProducts.length) {
      _currentBatchIndex = 0; // loop back
    }
    final end = (_currentBatchIndex + _batchSize).clamp(0, _allProducts.length);
    _currentBatch = _allProducts.sublist(_currentBatchIndex, end);
    _currentBatchIndex = end;
    notifyListeners();
  }

  /// Public: force-load next batch (swipe down / refresh).
  void loadNextBatch() {
    _loadNextBatch();
  }

  /// Remove the card at a specific grid index after a swipe action.
  /// Used when individual cards are swiped left/right/up.
  void removeCardAtIndex(int index) {
    if (index >= 0 && index < _currentBatch.length) {
      _currentBatch.removeAt(index);
      notifyListeners();
    }
  }

  /// Remove the top (first) card.
  void removeTopCard() {
    if (_currentBatch.isNotEmpty) {
      _currentBatch.removeAt(0);
      if (_currentBatch.isEmpty) {
        _loadNextBatch();
      } else {
        notifyListeners();
      }
    }
  }

  Product? get topCard => _currentBatch.isNotEmpty ? _currentBatch.first : null;
}
