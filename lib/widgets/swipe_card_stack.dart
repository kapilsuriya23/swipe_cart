import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product_model.dart';
import '../riverpod/product_notifier.dart';
import '../riverpod/wishlist_notifier.dart';
import '../riverpod/cart_notifier.dart';
import '../core/theme/app_theme.dart';
import 'product_card.dart';

enum SwipeDirection { left, right, up, down, none }

class SwipeCardStack extends ConsumerStatefulWidget {
  const SwipeCardStack({super.key});

  @override
  ConsumerState<SwipeCardStack> createState() => _SwipeCardStackState();
}

class _SwipeCardStackState extends ConsumerState<SwipeCardStack>
    with TickerProviderStateMixin {
  List<Product> _batchSnapshot = [];
  final List<Offset> _offsets = List.filled(4, Offset.zero);
  final List<bool> _dismissed = List.filled(4, false);

  late final List<AnimationController> _flyControllers;
  final List<Animation<Offset>?> _flyAnims = List.filled(4, null);

  static const double _swipeThreshold = 65.0;

  @override
  void initState() {
    super.initState();
    _flyControllers = List.generate(
      4,
      (_) => AnimationController(
          vsync: this, duration: const Duration(milliseconds: 320)),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_batchSnapshot.isEmpty) {
      _batchSnapshot = List.from(ref.read(productProvider).currentBatch);
    }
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
    if (idx >= _batchSnapshot.length) return;

    final product = _batchSnapshot[idx];
    final wishlist = ref.read(wishlistProvider.notifier);
    final cart = ref.read(cartProvider.notifier);
    final products = ref.read(productProvider.notifier);

    switch (dir) {
      case SwipeDirection.left:
      case SwipeDirection.right:
        setState(() => _dismissed[idx] = true);
        wishlist.addToWishlist(product);
        break;
      case SwipeDirection.up:
        setState(() => _dismissed[idx] = true);
        cart.addToCart(product);
        break;
      case SwipeDirection.down:
        products.loadNextBatch();
        _resetAll(newBatch: ref.read(productProvider).currentBatch);
        return;
      case SwipeDirection.none:
        return;
    }

    if (_dismissed.every((d) => d)) {
      products.loadNextBatch();
      _resetAll(newBatch: ref.read(productProvider).currentBatch);
    }
  }

  void _resetAll({List<Product>? newBatch}) {
    for (final c in _flyControllers) c.reset();
    if (mounted) {
      setState(() {
        if (newBatch != null) _batchSnapshot = List.from(newBatch);
        for (int i = 0; i < 4; i++) {
          _offsets[i] = Offset.zero;
          _dismissed[i] = false;
          _flyAnims[i] = null;
        }
      });
    }
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    // Watch product state to react to batch reloads
    ref.watch(productProvider);

    if (_batchSnapshot.isEmpty) return _buildEmptyState();

    return LayoutBuilder(builder: (context, constraints) {
      const gap = 10.0;
      final cardW = (constraints.maxWidth - gap) / 2;
      final cardH = (constraints.maxHeight - gap) / 2;

      return Stack(
        clipBehavior: Clip.none,
        children: [
          for (int i = 0; i < _batchSnapshot.length; i++)
            if (!_dismissed[i])
              _buildCard(i, _batchSnapshot[i], cardW, cardH, gap),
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
              ref.read(productProvider.notifier).loadNextBatch();
              _resetAll(newBatch: ref.read(productProvider).currentBatch);
            },
            child: const Text('Load More'),
          ),
        ],
      ),
    );
  }
}
