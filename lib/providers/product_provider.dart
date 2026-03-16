import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../data/dummy_products.dart';

/// Manages the product deck – a paginated view of 4 products at a time.
class ProductProvider extends ChangeNotifier {
  final List<Product> _allProducts = List.from(dummyProducts);
  
  // Current page offset
  int _currentBatchIndex = 0;
  static const int _batchSize = 4;

  // Active stack of cards (max 4 at a time)
  List<Product> _currentBatch = [];

  ProductProvider() {
    _loadNextBatch();
  }

  List<Product> get currentBatch => List.from(_currentBatch);
  bool get hasMore => _currentBatchIndex < _allProducts.length;
  int get totalProducts => _allProducts.length;

  /// Load the next 4 products into the active stack.
  void _loadNextBatch() {
    if (_currentBatchIndex >= _allProducts.length) {
      // Loop back to beginning
      _currentBatchIndex = 0;
    }
    final end = (_currentBatchIndex + _batchSize).clamp(0, _allProducts.length);
    _currentBatch = _allProducts.sublist(_currentBatchIndex, end);
    _currentBatchIndex = end;
    notifyListeners();
  }

  /// Remove the top card (index 0) after a swipe action.
  void removeTopCard() {
    if (_currentBatch.isNotEmpty) {
      _currentBatch.removeAt(0);
      // When all 4 cards are consumed, load next batch
      if (_currentBatch.isEmpty) {
        _loadNextBatch();
      } else {
        notifyListeners();
      }
    }
  }

  /// Force-load next batch (swipe up action).
  void loadNextBatch() {
    _loadNextBatch();
  }

  /// Peek at the current top card without removing.
  Product? get topCard => _currentBatch.isNotEmpty ? _currentBatch.first : null;
}
