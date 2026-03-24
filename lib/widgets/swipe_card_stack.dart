import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product_model.dart';
import '../riverpod/product_notifier.dart';
import '../riverpod/wishlist_notifier.dart';
import '../riverpod/cart_notifier.dart';
import '../core/theme/app_theme.dart';
import '../screens/product_detail_sheet.dart';
import 'product_card.dart';

enum SwipeDirection { left, right, up, down, none }

class SwipeCardStack extends ConsumerStatefulWidget {
  const SwipeCardStack({super.key});

  @override
  ConsumerState<SwipeCardStack> createState() => _SwipeCardStackState();
}

class _SwipeCardStackState extends ConsumerState<SwipeCardStack>
    with TickerProviderStateMixin {
  // ── Card slots ───────────────────────────────────────────────────────────
  // Each slot holds one product (or null = empty, waiting for replacement).
  // Max 4 slots matching the 2×2 grid.
  static const _slotCount = 4;

  final List<Product?> _slots = List.filled(_slotCount, null);
  final List<Offset> _offsets = List.filled(_slotCount, Offset.zero);
  final List<bool> _dismissed = List.filled(_slotCount, false);

  late final List<AnimationController> _flyControllers;
  final List<Animation<Offset>?> _flyAnims = List.filled(_slotCount, null);

  // Tracks which products are currently visible so we don't repeat them
  // when pulling a replacement.
  final Set<String> _visibleIds = {};

  // Full pool for the current filter — used to draw replacements from
  List<Product> _pool = [];

  // Index into _pool for the next replacement card
  int _poolIndex = 0;

  // Tracks the last selectedSection so we can detect category changes
  String? _lastSection;

  static const double _swipeThreshold = 65.0;

  @override
  void initState() {
    super.initState();
    _flyControllers = List.generate(
      _slotCount,
      (_) => AnimationController(
          vsync: this, duration: const Duration(milliseconds: 320)),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncWithProvider(initial: _pool.isEmpty);
  }

  // ── Sync slots with provider ──────────────────────────────────────────────

  /// Called on first load and whenever the provider state changes.
  /// [initial] = true means first time setup.
  void _syncWithProvider({bool initial = false}) {
    final providerState = ref.read(productProvider);
    final section = providerState.selectedSection;

    // Detect category change — full reset needed
    final categoryChanged = section != _lastSection;
    _lastSection = section;

    if (initial || categoryChanged) {
      _rebuildPool(section);
      _fillAllSlots();
    }
  }

  /// Rebuild _pool from all products matching the section filter.
  void _rebuildPool(String? section) {
    from(p) => section == null || p.section == section;
    // Import dummyProducts locally via provider's pool knowledge
    final all = ref.read(productProvider.notifier).getAllProducts();
    _pool = all.where(from).toList();
    _poolIndex = 0;
  }

  /// Fill all 4 slots with fresh products from _pool.
  /// [advance] = true skips past all currently visible products first,
  /// so swipe-down refresh always shows new cards.
  void _fillAllSlots({bool advance = false}) {
    // If advancing (refresh), move _poolIndex past every currently visible id
    if (advance && _pool.isNotEmpty) {
      // Find the furthest index in _pool that is currently visible
      // and set _poolIndex just after it so the next products are fresh.
      int ahead = _poolIndex;
      for (int attempt = 0; attempt < _pool.length; attempt++) {
        final candidate = _pool[ahead % _pool.length];
        if (!_visibleIds.contains(candidate.id)) break;
        ahead++;
      }
      _poolIndex = ahead % _pool.length;
    }

    _visibleIds.clear();
    for (final c in _flyControllers) c.reset();

    for (int i = 0; i < _slotCount; i++) {
      _slots[i] = null;
      _offsets[i] = Offset.zero;
      _dismissed[i] = false;
      _flyAnims[i] = null;
    }

    for (int i = 0; i < _slotCount; i++) {
      final p = _nextProduct();
      _slots[i] = p;
      if (p != null) _visibleIds.add(p.id);
    }
  }

  /// Returns the next product from _pool that isn't already visible,
  /// cycling back to start if needed.
  Product? _nextProduct() {
    if (_pool.isEmpty) return null;

    final start = _poolIndex;
    do {
      final p = _pool[_poolIndex % _pool.length];
      _poolIndex = (_poolIndex + 1) % _pool.length;
      if (!_visibleIds.contains(p.id)) return p;
    } while (_poolIndex != start);

    // All products are visible (pool smaller than slots) — just return next
    final p = _pool[_poolIndex % _pool.length];
    _poolIndex = (_poolIndex + 1) % _pool.length;
    return p;
  }

  @override
  void dispose() {
    for (final c in _flyControllers) c.dispose();
    super.dispose();
  }

  // ── Gesture handlers ──────────────────────────────────────────────────────

  void _onPanStart(int idx, DragStartDetails _) {
    if (_flyControllers[idx].isAnimating || _dismissed[idx]) return;
    setState(() => _offsets[idx] = Offset.zero);
  }

  void _onPanUpdate(int idx, DragUpdateDetails d) {
    if (_flyControllers[idx].isAnimating || _dismissed[idx]) return;
    setState(() => _offsets[idx] += d.delta);
  }

  void _onPanEnd(int idx, DragEndDetails _) {
    if (_dismissed[idx]) return;
    final dx = _offsets[idx].dx;
    final dy = _offsets[idx].dy;

    if (dx.abs() > dy.abs()) {
      if (dx > _swipeThreshold) {
        _flyOut(idx, SwipeDirection.right);
      } else if (dx < -_swipeThreshold)
        // ignore: curly_braces_in_flow_control_structures
        _flyOut(idx, SwipeDirection.left);
      else
        // ignore: curly_braces_in_flow_control_structures
        _snapBack(idx);
    } else {
      if (dy < -_swipeThreshold) {
        _flyOut(idx, SwipeDirection.up);
      } else if (dy > _swipeThreshold)
        // ignore: curly_braces_in_flow_control_structures
        _flyOut(idx, SwipeDirection.down);
      else
        // ignore: curly_braces_in_flow_control_structures
        _snapBack(idx);
    }
  }

  // ── Animation ─────────────────────────────────────────────────────────────

  void _flyOut(int idx, SwipeDirection dir) {
    final size = MediaQuery.of(context).size;
    final Offset target;
    switch (dir) {
      case SwipeDirection.right:
        target = Offset(size.width * 1.8, _offsets[idx].dy * 0.3);
        break;
      case SwipeDirection.left:
        target = Offset(-size.width * 1.8, _offsets[idx].dy * 0.3);
        break;
      case SwipeDirection.up:
        target = Offset(_offsets[idx].dx * 0.3, -size.height * 1.5);
        break;
      case SwipeDirection.down:
        target = Offset(_offsets[idx].dx * 0.3, size.height * 1.5);
        break;
      case SwipeDirection.none:
        _snapBack(idx);
        return;
    }

    _flyAnims[idx] = Tween<Offset>(begin: _offsets[idx], end: target).animate(
        CurvedAnimation(
            parent: _flyControllers[idx], curve: Curves.easeInCubic));

    _flyControllers[idx].forward(from: 0).then((_) => _handleAction(idx, dir));
  }

  void _snapBack(int idx) {
    final start = _offsets[idx];
    final ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    final anim = Tween<Offset>(begin: start, end: Offset.zero)
        .animate(CurvedAnimation(parent: ctrl, curve: Curves.elasticOut));
    anim.addListener(() {
      if (mounted) setState(() => _offsets[idx] = anim.value);
    });
    ctrl.forward().then((_) {
      ctrl.dispose();
      if (mounted) setState(() => _offsets[idx] = Offset.zero);
    });
  }

  // ── Business logic ────────────────────────────────────────────────────────

  void _handleAction(int idx, SwipeDirection dir) {
    if (!mounted) return;
    final product = _slots[idx];
    if (product == null) return;

    final wishlist = ref.read(wishlistProvider.notifier);
    final cart = ref.read(cartProvider.notifier);

    switch (dir) {
      case SwipeDirection.left:
      case SwipeDirection.right:
        wishlist.addToWishlist(product);
        _showSnackbar('❤️  Added to Wishlist', AppTheme.wishlistColor);
        break;
      case SwipeDirection.up:
        cart.addToCart(product);
        _showSnackbar('🛒  Added to Cart', AppTheme.cartColor);
        break;
      case SwipeDirection.down:
        // Refresh — advance past current cards and fill with new ones
        _showSnackbar('🔄  New Products Loaded', AppTheme.white);
        setState(() => _fillAllSlots(advance: true));
        return;
      case SwipeDirection.none:
        return;
    }

    // ── Replace this slot instantly with a new product ────────────────────
    _visibleIds.remove(product.id);
    final replacement = _nextProduct();

    setState(() {
      _dismissed[idx] = false;
      _offsets[idx] = Offset.zero;
      _flyAnims[idx] = null;
      _slots[idx] = replacement;
      if (replacement != null) _visibleIds.add(replacement.id);
    });
    _flyControllers[idx].reset();
  }

  void _showSnackbar(String msg, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg,
          style: const TextStyle(
              color: AppTheme.black, fontWeight: FontWeight.w700)),
      backgroundColor: color,
      duration: const Duration(milliseconds: 1400),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
    ));
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    // Watch provider — react to category filter changes AND loading state
    final providerState = ref.watch(productProvider);
    final section = providerState.selectedSection;

    // Show loading while fetching from API
    if (providerState.isLoading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: AppTheme.white, strokeWidth: 2),
            SizedBox(height: 16),
            Text('Loading products...'),
          ],
        ),
      );
    }

    // If category changed externally (from category screen), resync
    if (section != _lastSection) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _syncWithProvider();
          setState(() {});
        }
      });
    }

    // If pool is empty but provider now has products, reload
    if (_pool.isEmpty && providerState.currentBatch.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _syncWithProvider(initial: true);
          setState(() {});
        }
      });
    }

    final activeSlots = _slots.where((s) => s != null).length;
    if (activeSlots == 0 && _pool.isEmpty) return _buildEmptyState();

    return LayoutBuilder(builder: (context, constraints) {
      const gap = 10.0;
      final cardW = (constraints.maxWidth - gap) / 2;
      final cardH = (constraints.maxHeight - gap) / 2;

      return Stack(
        clipBehavior: Clip.none,
        children: [
          for (int i = 0; i < _slotCount; i++)
            if (_slots[i] != null && !_dismissed[i])
              _buildCard(i, _slots[i]!, cardW, cardH, gap),
        ],
      );
    });
  }

  Widget _buildCard(
      int idx, Product product, double cardW, double cardH, double gap) {
    final col = idx % 2;
    final row = idx ~/ 2;
    final baseLeft = col * (cardW + gap);
    final baseTop = row * (cardH + gap);

    return AnimatedBuilder(
      animation: _flyControllers[idx],
      builder: (context, _) {
        final offset =
            (_flyControllers[idx].isAnimating && _flyAnims[idx] != null)
                ? _flyAnims[idx]!.value
                : _offsets[idx];

        final dx = offset.dx;
        final dy = offset.dy;
        final rotation = (dx / 500).clamp(-0.25, 0.25);

        return Positioned(
          left: baseLeft + dx,
          top: baseTop + dy,
          width: cardW,
          height: cardH,
          child: GestureDetector(
            onTap: () => ProductDetailSheet.show(context, product),
            onPanStart: (d) => _onPanStart(idx, d),
            onPanUpdate: (d) => _onPanUpdate(idx, d),
            onPanEnd: (d) => _onPanEnd(idx, d),
            child: Transform.rotate(
              angle: rotation,
              child: ProductCard(
                product: product,
                swipeProgress: (dx / 100).clamp(-1.0, 1.0),
                verticalProgress: (dy / 100).clamp(-1.0, 1.0),
                compact: true,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('✦', style: TextStyle(color: AppTheme.grey, fontSize: 48)),
          const SizedBox(height: 16),
          const Text('All caught up!',
              style: TextStyle(
                  color: AppTheme.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text('Swipe down to refresh',
              style: TextStyle(color: AppTheme.grey, fontSize: 13)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              if (mounted) setState(() => _fillAllSlots(advance: true));
            },
            child: const Text('Load More'),
          ),
        ],
      ),
    );
  }
}
