import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';

/// Manages the wishlist with per-user SharedPreferences persistence.
///
/// Storage key: sr_wishlist_<userId>
/// Call loadForUser(userId) on login, clearForSession() on logout.
class WishlistProvider extends ChangeNotifier {
  final List<Product> _wishlist = [];
  String? _currentUserId;

  List<Product> get wishlist => List.unmodifiable(_wishlist);
  int get count => _wishlist.length;

  // ── Persistence helpers ───────────────────────────────────────────────────

  String _key(String userId) => 'sr_wishlist_$userId';

  /// Load this user's wishlist from SharedPreferences.
  /// Called right after login / auto-login.
  Future<void> loadForUser(String userId) async {
    _currentUserId = userId;
    _wishlist.clear();
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key(userId));
      if (raw != null) {
        final List<dynamic> list = jsonDecode(raw);
        _wishlist.addAll(
            list.map((e) => Product.fromJson(e as Map<String, dynamic>)));
      }
    } catch (_) {
      // If prefs fail just start with empty list
    }
    notifyListeners();
  }

  /// Clear in-memory list on logout (data stays on disk for next login).
  void clearForSession() {
    _currentUserId = null;
    _wishlist.clear();
    notifyListeners();
  }

  Future<void> _save() async {
    if (_currentUserId == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(_wishlist.map((p) => p.toJson()).toList());
      await prefs.setString(_key(_currentUserId!), encoded);
    } catch (_) {}
  }

  // ── Public API ────────────────────────────────────────────────────────────

  bool isInWishlist(Product product) =>
      _wishlist.any((p) => p.id == product.id);

  Future<void> addToWishlist(Product product) async {
    if (!isInWishlist(product)) {
      _wishlist.add(product);
      notifyListeners();
      await _save();
    }
  }

  Future<void> removeFromWishlist(Product product) async {
    _wishlist.removeWhere((p) => p.id == product.id);
    notifyListeners();
    await _save();
  }

  Future<void> clearWishlist() async {
    _wishlist.clear();
    notifyListeners();
    await _save();
  }
}
