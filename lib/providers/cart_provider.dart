import 'package:flutter/material.dart';
import '../models/product_model.dart';

/// Manages the shopping cart (products swiped DOWN).
class CartProvider extends ChangeNotifier {
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  int get itemCount => _cartItems.length;

  double get totalPrice {
    return _cartItems.fold(0.0, (sum, item) => sum + item.product.price * item.quantity);
  }

  bool isInCart(Product product) {
    return _cartItems.any((item) => item.product.id == product.id);
  }

  /// Add product to cart (swipe down). If already in cart, increment qty.
  void addToCart(Product product) {
    final existing = _cartItems.where((item) => item.product.id == product.id);
    if (existing.isNotEmpty) {
      existing.first.quantity++;
    } else {
      _cartItems.add(CartItem(product: product));
    }
    notifyListeners();
  }

  /// Remove item entirely from cart.
  void removeFromCart(Product product) {
    _cartItems.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
  }

  /// Increment quantity.
  void incrementQuantity(Product product) {
    final item = _cartItems.firstWhere((item) => item.product.id == product.id);
    item.quantity++;
    notifyListeners();
  }

  /// Decrement quantity; remove if reaches 0.
  void decrementQuantity(Product product) {
    final idx = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (idx != -1) {
      if (_cartItems[idx].quantity > 1) {
        _cartItems[idx].quantity--;
      } else {
        _cartItems.removeAt(idx);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
