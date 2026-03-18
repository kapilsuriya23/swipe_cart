import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product_model.dart';
import '../data/dummy_products.dart';

// ── State ─────────────────────────────────────────────────────────────────────

class ProductState {
  final List<Product> currentBatch;
  final int batchIndex;

  /// null = show all products (default home), non-null = filtered by section
  final String? selectedSection;

  const ProductState({
    required this.currentBatch,
    required this.batchIndex,
    this.selectedSection,
  });
}

// ── Notifier ──────────────────────────────────────────────────────────────────

class ProductNotifier extends Notifier<ProductState> {
  static const _batchSize = 4;
  final List<Product> _all = List.from(dummyProducts);

  /// Returns the filtered pool based on the selected section.
  List<Product> _pool(String? section) =>
      section == null ? _all : _all.where((p) => p.section == section).toList();

  @override
  ProductState build() {
    final pool = _pool(null);
    final batch = pool.sublist(0, _batchSize.clamp(0, pool.length));
    return ProductState(currentBatch: batch, batchIndex: batch.length);
  }

  /// Called from the category screen — filters all products by section
  /// and resets the batch to the first 4 from that section.
  void filterBySection(String section) {
    final pool = _pool(section);
    final end = _batchSize.clamp(0, pool.length);
    state = ProductState(
      currentBatch: List.from(pool.sublist(0, end)),
      batchIndex: end,
      selectedSection: section,
    );
  }

  /// Clear the filter — go back to all products.
  void clearFilter() {
    final pool = _pool(null);
    final end = _batchSize.clamp(0, pool.length);
    state = ProductState(
      currentBatch: List.from(pool.sublist(0, end)),
      batchIndex: end,
      selectedSection: null,
    );
  }

  void loadNextBatch() {
    final pool = _pool(state.selectedSection);
    var idx = state.batchIndex;
    if (idx >= pool.length) idx = 0;
    final end = (idx + _batchSize).clamp(0, pool.length);
    state = ProductState(
      currentBatch: List.from(pool.sublist(idx, end)),
      batchIndex: end,
      selectedSection: state.selectedSection,
    );
  }

  void removeCardAtIndex(int index) {
    final updated = List<Product>.from(state.currentBatch);
    if (index >= 0 && index < updated.length) {
      updated.removeAt(index);
      state = ProductState(
        currentBatch: updated,
        batchIndex: state.batchIndex,
        selectedSection: state.selectedSection,
      );
    }
  }

  List<Product> get currentBatch => state.currentBatch;
  Product? get topCard =>
      state.currentBatch.isNotEmpty ? state.currentBatch.first : null;
  String? get selectedSection => state.selectedSection;

  /// Returns the full product list — used by SwipeCardStack to build its own pool.
  List<Product> getAllProducts() => List.unmodifiable(_all);
}

// ── Provider ──────────────────────────────────────────────────────────────────

final productProvider = NotifierProvider<ProductNotifier, ProductState>(
  ProductNotifier.new,
);
