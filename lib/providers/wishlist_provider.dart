import 'package:flutter/material.dart';
import '../models/product_model.dart';

/// Manages the user's wishlist (products swiped RIGHT).
class WishlistProvider extends ChangeNotifier {
  final List<Product> _wishlist = [];

  List<Product> get wishlist => List.unmodifiable(_wishlist);
  int get count => _wishlist.length;

  bool isInWishlist(Product product) {
    return _wishlist.any((p) => p.id == product.id);
  }

  /// Add product to wishlist (swipe right).
  void addToWishlist(Product product) {
    if (!isInWishlist(product)) {
      _wishlist.add(product);
      notifyListeners();
    }
  }

  /// Remove product from wishlist.
  void removeFromWishlist(Product product) {
    _wishlist.removeWhere((p) => p.id == product.id);
    notifyListeners();
  }

  void clearWishlist() {
    _wishlist.clear();
    notifyListeners();
  }
}
