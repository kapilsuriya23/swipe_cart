import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api_client.dart';
import '../models/product_model.dart';

class WishlistNotifier extends Notifier<List<Product>> {
  @override
  List<Product> build() => [];

  Future<void> loadForUser(String userId) async {
    try {
      final data = await ApiClient.get('/wishlist');
      state = _parseProducts(data);
    } catch (_) {
      state = [];
    }
  }

  void clearForSession() => state = [];

  bool isInWishlist(Product product) => state.any((p) => p.id == product.id);

  Future<void> addToWishlist(Product product) async {
    try {
      final data = await ApiClient.post('/wishlist', {'productId': product.id});
      state = _parseProducts(data);
    } catch (_) {
      if (!isInWishlist(product)) state = [...state, product];
    }
  }

  Future<void> removeFromWishlist(Product product) async {
    try {
      final data = await ApiClient.delete('/wishlist/${product.id}');
      state = _parseProducts(data);
    } catch (_) {
      state = state.where((p) => p.id != product.id).toList();
    }
  }

  Future<void> clearWishlist() async {
    try {
      await ApiClient.delete('/wishlist');
    } catch (_) {}
    state = [];
  }

  List<Product> _parseProducts(Map<String, dynamic> data) {
    final items = data['items'] as List<dynamic>? ?? [];
    return items.map((e) {
      final map = e as Map<String, dynamic>;
      final productMap = map['product'] as Map<String, dynamic>? ?? map;
      return Product.fromApiJson(productMap);
    }).toList();
  }
}

final wishlistProvider = NotifierProvider<WishlistNotifier, List<Product>>(
  WishlistNotifier.new,
);

final wishlistCountProvider =
    Provider<int>((ref) => ref.watch(wishlistProvider).length);
