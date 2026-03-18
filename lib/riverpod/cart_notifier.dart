import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';

// ── Notifier ──────────────────────────────────────────────────────────────────

class CartNotifier extends Notifier<List<CartItem>> {
  String? _userId;

  @override
  List<CartItem> build() => [];

  String _key(String uid) => 'sr_cart_$uid';

  // ── Load / clear per user ─────────────────────────────────────────────────

  Future<void> loadForUser(String userId) async {
    _userId = userId;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key(userId));
      if (raw != null) {
        final list = jsonDecode(raw) as List<dynamic>;
        state = list
            .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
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
      final encoded = jsonEncode(state.map((i) => i.toJson()).toList());
      await prefs.setString(_key(_userId!), encoded);
    } catch (_) {}
  }

  // ── Public API ────────────────────────────────────────────────────────────

  bool isInCart(Product product) =>
      state.any((item) => item.product.id == product.id);

  int get itemCount => state.length;

  double get totalPrice =>
      state.fold(0.0, (sum, item) => sum + item.product.price * item.quantity);

  Future<void> addToCart(Product product) async {
    final idx = state.indexWhere((item) => item.product.id == product.id);
    if (idx != -1) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == idx)
            CartItem(product: state[i].product, quantity: state[i].quantity + 1)
          else
            state[i],
      ];
    } else {
      state = [...state, CartItem(product: product)];
    }
    await _save();
  }

  Future<void> removeFromCart(Product product) async {
    state = state.where((item) => item.product.id != product.id).toList();
    await _save();
  }

  Future<void> incrementQuantity(Product product) async {
    state = [
      for (final item in state)
        if (item.product.id == product.id)
          CartItem(product: item.product, quantity: item.quantity + 1)
        else
          item,
    ];
    await _save();
  }

  Future<void> decrementQuantity(Product product) async {
    final idx = state.indexWhere((item) => item.product.id == product.id);
    if (idx == -1) return;
    if (state[idx].quantity > 1) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == idx)
            CartItem(product: state[i].product, quantity: state[i].quantity - 1)
          else
            state[i],
      ];
    } else {
      state = state.where((item) => item.product.id != product.id).toList();
    }
    await _save();
  }

  Future<void> clearCart() async {
    state = [];
    await _save();
  }
}

// ── Provider ──────────────────────────────────────────────────────────────────

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(
  CartNotifier.new,
);

// Derived providers for convenience
final cartItemCountProvider = Provider<int>((ref) {
  return ref.watch(cartProvider).length;
});

final cartTotalPriceProvider = Provider<double>((ref) {
  return ref.watch(cartProvider).fold(
        0.0,
        (sum, item) => sum + item.product.price * item.quantity,
      );
});
