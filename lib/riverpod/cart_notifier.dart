import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api_client.dart';
import '../models/product_model.dart';

class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() => [];

  Future<void> loadForUser(String userId) async {
    try {
      final data = await ApiClient.get('/cart');
      state = _parseItems(data);
    } catch (_) {
      state = [];
    }
  }

  void clearForSession() => state = [];

  bool isInCart(Product product) =>
      state.any((item) => item.product.id == product.id);

  Future<void> addToCart(Product product) async {
    try {
      final data = await ApiClient.post(
          '/cart', {'productId': product.id, 'quantity': 1});
      state = _parseItems(data);
    } catch (_) {
      final idx = state.indexWhere((i) => i.product.id == product.id);
      if (idx != -1) {
        final updated = List<CartItem>.from(state);
        updated[idx] = CartItem(
            product: state[idx].product, quantity: state[idx].quantity + 1);
        state = updated;
      } else {
        state = [...state, CartItem(product: product)];
      }
    }
  }

  Future<void> removeFromCart(Product product) async {
    try {
      final data = await ApiClient.delete('/cart/${product.id}');
      state = _parseItems(data);
    } catch (_) {
      state = state.where((i) => i.product.id != product.id).toList();
    }
  }

  Future<void> incrementQuantity(Product product) async {
    final idx = state.indexWhere((i) => i.product.id == product.id);
    if (idx == -1) return;
    final newQty = state[idx].quantity + 1;
    try {
      final data =
          await ApiClient.put('/cart/${product.id}', {'quantity': newQty});
      state = _parseItems(data);
    } catch (_) {
      final updated = List<CartItem>.from(state);
      updated[idx] = CartItem(product: state[idx].product, quantity: newQty);
      state = updated;
    }
  }

  Future<void> decrementQuantity(Product product) async {
    final idx = state.indexWhere((i) => i.product.id == product.id);
    if (idx == -1) return;
    if (state[idx].quantity > 1) {
      final newQty = state[idx].quantity - 1;
      try {
        final data =
            await ApiClient.put('/cart/${product.id}', {'quantity': newQty});
        state = _parseItems(data);
      } catch (_) {
        final updated = List<CartItem>.from(state);
        updated[idx] = CartItem(product: state[idx].product, quantity: newQty);
        state = updated;
      }
    } else {
      await removeFromCart(product);
    }
  }

  Future<void> clearCart() async {
    try {
      await ApiClient.delete('/cart');
    } catch (_) {}
    state = [];
  }

  List<CartItem> _parseItems(Map<String, dynamic> data) {
    final items = data['items'] as List<dynamic>? ?? [];
    return items
        .map((e) => CartItem.fromApiJson(e as Map<String, dynamic>))
        .toList();
  }
}

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(
  CartNotifier.new,
);

final cartItemCountProvider =
    Provider<int>((ref) => ref.watch(cartProvider).length);

final cartTotalPriceProvider = Provider<double>((ref) => ref
    .watch(cartProvider)
    .fold(0.0, (sum, item) => sum + item.product.price * item.quantity));
