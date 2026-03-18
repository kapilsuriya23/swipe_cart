import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product_model.dart';
import '../data/dummy_products.dart';

// ── State ─────────────────────────────────────────────────────────────────────

class ProductState {
  final List<Product> currentBatch;
  final int batchIndex;

  const ProductState({required this.currentBatch, required this.batchIndex});
}

// ── Notifier ──────────────────────────────────────────────────────────────────

class ProductNotifier extends Notifier<ProductState> {
  static const _batchSize = 4;
  final List<Product> _all = List.from(dummyProducts);

  @override
  ProductState build() {
    final batch = _all.sublist(0, _batchSize.clamp(0, _all.length));
    return ProductState(currentBatch: batch, batchIndex: batch.length);
  }

  void loadNextBatch() {
    var idx = state.batchIndex;
    if (idx >= _all.length) idx = 0; // loop back
    final end = (idx + _batchSize).clamp(0, _all.length);
    state = ProductState(
        currentBatch: List.from(_all.sublist(idx, end)), batchIndex: end);
  }

  void removeCardAtIndex(int index) {
    final updated = List<Product>.from(state.currentBatch);
    if (index >= 0 && index < updated.length) {
      updated.removeAt(index);
      state = ProductState(currentBatch: updated, batchIndex: state.batchIndex);
    }
  }

  List<Product> get currentBatch => state.currentBatch;
  Product? get topCard =>
      state.currentBatch.isNotEmpty ? state.currentBatch.first : null;
}

// ── Provider ──────────────────────────────────────────────────────────────────

final productProvider = NotifierProvider<ProductNotifier, ProductState>(
  ProductNotifier.new,
);
