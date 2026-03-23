import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api_client.dart';
import '../models/product_model.dart';
import '../data/dummy_products.dart';

class ProductState {
  final List<Product> currentBatch;
  final int batchIndex;
  final String? selectedSection;

  const ProductState({
    required this.currentBatch,
    required this.batchIndex,
    this.selectedSection,
  });
}

class ProductNotifier extends Notifier<ProductState> {
  static const _batchSize = 4;
  List<Product> _all = List<Product>.from(dummyProducts);

  List<Product> _pool(String? section) {
    if (section == null) return _all;
    return _all.where((p) => p.section == section).toList();
  }

  @override
  ProductState build() {
    _loadFromApi();
    final pool = _pool(null);
    final end = _batchSize.clamp(0, pool.length);
    return ProductState(
      currentBatch: List<Product>.from(pool.sublist(0, end)),
      batchIndex: end,
    );
  }

  Future<void> _loadFromApi() async {
    try {
      final data = await ApiClient.get('/products', auth: false);
      final list = data['products'] as List<dynamic>? ?? [];
      final products = list
          .map((e) => Product.fromApiJson(e as Map<String, dynamic>))
          .toList();

      if (products.isNotEmpty) {
        _all = products;
        final section = state.selectedSection;
        final pool = _pool(section);
        final end = _batchSize.clamp(0, pool.length);
        state = ProductState(
          currentBatch: List<Product>.from(pool.sublist(0, end)),
          batchIndex: end,
          selectedSection: section,
        );
      }
    } catch (_) {}
  }

  void filterBySection(String section) {
    final pool = _pool(section);
    final end = _batchSize.clamp(0, pool.length);
    state = ProductState(
      currentBatch: List<Product>.from(pool.sublist(0, end)),
      batchIndex: end,
      selectedSection: section,
    );
  }

  void clearFilter() {
    final pool = _pool(null);
    final end = _batchSize.clamp(0, pool.length);
    state = ProductState(
      currentBatch: List<Product>.from(pool.sublist(0, end)),
      batchIndex: end,
    );
  }

  void loadNextBatch() {
    final pool = _pool(state.selectedSection);
    var idx = state.batchIndex;
    if (idx >= pool.length) idx = 0;
    final end = (idx + _batchSize).clamp(0, pool.length);
    state = ProductState(
      currentBatch: List<Product>.from(pool.sublist(idx, end)),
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

  List<Product> getAllProducts() => List<Product>.unmodifiable(_all);
  List<Product> get currentBatch => state.currentBatch;
  String? get selectedSection => state.selectedSection;
}

final productProvider = NotifierProvider<ProductNotifier, ProductState>(
  ProductNotifier.new,
);
