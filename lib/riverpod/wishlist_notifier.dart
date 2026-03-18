import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';

// ── Notifier ──────────────────────────────────────────────────────────────────

class WishlistNotifier extends Notifier<List<Product>> {
  String? _userId;

  @override
  List<Product> build() => [];

  String _key(String uid) => 'sr_wishlist_$uid';

  // ── Load / clear per user ─────────────────────────────────────────────────

  Future<void> loadForUser(String userId) async {
    _userId = userId;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key(userId));
      if (raw != null) {
        final list = jsonDecode(raw) as List<dynamic>;
        state = list
            .map((e) => Product.fromJson(e as Map<String, dynamic>))
            .toList();
        return;
      }
    } catch (_) {}
    state = [];
  }

  void clearForSession() {
    _userId = null;
    state = [];
  }

  Future<void> _save() async {
    if (_userId == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(state.map((p) => p.toJson()).toList());
      await prefs.setString(_key(_userId!), encoded);
    } catch (_) {}
  }

  // ── Public API ────────────────────────────────────────────────────────────

  bool isInWishlist(Product product) => state.any((p) => p.id == product.id);

  int get count => state.length;

  Future<void> addToWishlist(Product product) async {
    if (isInWishlist(product)) return;
    state = [...state, product];
    await _save();
  }

  Future<void> removeFromWishlist(Product product) async {
    state = state.where((p) => p.id != product.id).toList();
    await _save();
  }

  Future<void> clearWishlist() async {
    state = [];
    await _save();
  }
}

// ── Provider ──────────────────────────────────────────────────────────────────

final wishlistProvider = NotifierProvider<WishlistNotifier, List<Product>>(
  WishlistNotifier.new,
);

// Derived provider
final wishlistCountProvider = Provider<int>((ref) {
  return ref.watch(wishlistProvider).length;
});
