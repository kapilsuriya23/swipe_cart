import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api_client.dart';
import '../models/product_model.dart';
import '../data/dummy_products.dart';

class ProductState {
  final List<Product> currentBatch;
  final int batchIndex;
  final String? selectedSection;
  final bool isLoading;

  const ProductState({
    required this.currentBatch,
    required this.batchIndex,
    this.selectedSection,
    this.isLoading = false,
  });
}

class ProductNotifier extends Notifier<ProductState> {
  static const _batchSize = 4;
  List<Product> _all = [];
  bool _apiLoaded = false;

  List<Product> _pool(String? section) {
    final source = _apiLoaded ? _all : dummyProducts;
    if (section == null) return source;
    return source.where((p) => p.section == section).toList();
  }

  @override
  ProductState build() {
    // Show loading state, fetch from API immediately
    _fetchFromApi();
    return const ProductState(
      currentBatch: [],
      batchIndex: 0,
      isLoading: true,
    );
  }

  Future<void> _fetchFromApi() async {
    try {
      final data = await ApiClient.get('/products', auth: false);
      final list = data['products'] as List<dynamic>? ?? [];
      final products = list
          .map((e) => Product.fromApiJson(e as Map<String, dynamic>))
          .toList();

      if (products.isNotEmpty) {
        _all = products;
        _apiLoaded = true;
        final section = state.selectedSection;
        final pool = _pool(section);
        final end = _batchSize.clamp(0, pool.length);
        state = ProductState(
          currentBatch: List<Product>.from(pool.sublist(0, end)),
          batchIndex: end,
          selectedSection: section,
          isLoading: false,
        );
      } else {
        // API returned empty — fall back to dummy
        _useDummyData();
      }
    } catch (e) {
      print('[ProductNotifier] API load failed: $e — using local data');
      _useDummyData();
    }
  }

  void _useDummyData() {
    _all = List<Product>.from(dummyProducts);
    _apiLoaded = false;
    final pool = _pool(null);
    final end = _batchSize.clamp(0, pool.length);
    state = ProductState(
      currentBatch: List<Product>.from(pool.sublist(0, end)),
      batchIndex: end,
      isLoading: false,
    );
  }

  void filterBySection(String section) {
    final pool = _pool(section);
    final end = _batchSize.clamp(0, pool.length);
    state = ProductState(
      currentBatch: List<Product>.from(pool.sublist(0, end)),
      batchIndex: end,
      selectedSection: section,
      isLoading: false,
    );
  }

  void clearFilter() {
    final pool = _pool(null);
    final end = _batchSize.clamp(0, pool.length);
    state = ProductState(
      currentBatch: List<Product>.from(pool.sublist(0, end)),
      batchIndex: end,
      isLoading: false,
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
      isLoading: false,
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
        isLoading: false,
      );
    }
  }

  bool get isApiLoaded => _apiLoaded;
  List<Product> getAllProducts() =>
      List<Product>.unmodifiable(_apiLoaded ? _all : dummyProducts);
  List<Product> get currentBatch => state.currentBatch;
  String? get selectedSection => state.selectedSection;
}

final productProvider = NotifierProvider<ProductNotifier, ProductState>(
  ProductNotifier.new,
);
