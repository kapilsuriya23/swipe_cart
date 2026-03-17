import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';

/// Manages the cart with per-user SharedPreferences persistence.
///
/// Storage key: sr_cart_<userId>
/// Call loadForUser(userId) on login, clearForSession() on logout.
class CartProvider extends ChangeNotifier {
  final List<CartItem> _cartItems = [];
  String? _currentUserId;

  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  int get itemCount => _cartItems.length;

  double get totalPrice => _cartItems.fold(
      0.0, (sum, item) => sum + item.product.price * item.quantity);

  // ── Persistence helpers ───────────────────────────────────────────────────

  String _key(String userId) => 'sr_cart_$userId';

  /// Load this user's cart from SharedPreferences.
  /// Called right after login / auto-login.
  Future<void> loadForUser(String userId) async {
    _currentUserId = userId;
    _cartItems.clear();
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key(userId));
      if (raw != null) {
        final List<dynamic> list = jsonDecode(raw);
        _cartItems.addAll(
            list.map((e) => CartItem.fromJson(e as Map<String, dynamic>)));
      }
    } catch (_) {
      // If prefs fail just start with empty cart
    }
    notifyListeners();
  }

  /// Clear in-memory list on logout (data stays on disk for next login).
  void clearForSession() {
    _currentUserId = null;
    _cartItems.clear();
    notifyListeners();
  }

  Future<void> _save() async {
    if (_currentUserId == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(_cartItems.map((i) => i.toJson()).toList());
      await prefs.setString(_key(_currentUserId!), encoded);
    } catch (_) {}
  }

  // ── Public API ────────────────────────────────────────────────────────────

  bool isInCart(Product product) =>
      _cartItems.any((item) => item.product.id == product.id);

  Future<void> addToCart(Product product) async {
    final idx = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (idx != -1) {
      _cartItems[idx].quantity++;
    } else {
      _cartItems.add(CartItem(product: product));
    }
    notifyListeners();
    await _save();
  }

  Future<void> removeFromCart(Product product) async {
    _cartItems.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
    await _save();
  }

  Future<void> incrementQuantity(Product product) async {
    final item = _cartItems.firstWhere((item) => item.product.id == product.id);
    item.quantity++;
    notifyListeners();
    await _save();
  }

  Future<void> decrementQuantity(Product product) async {
    final idx = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (idx != -1) {
      if (_cartItems[idx].quantity > 1) {
        _cartItems[idx].quantity--;
      } else {
        _cartItems.removeAt(idx);
      }
      notifyListeners();
      await _save();
    }
  }

  Future<void> clearCart() async {
    _cartItems.clear();
    notifyListeners();
    await _save();
  }
}
