import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../providers/product_provider.dart';
import '../providers/wishlist_provider.dart';
import '../providers/cart_provider.dart';
import '../core/theme/app_theme.dart';
import 'product_card.dart';

/// Swipe direction enum.
enum SwipeDirection { left, right, up, down, none }

// ─────────────────────────────────────────────────────────────────────────────
/// 2×2 grid of 4 independently swipeable product cards.
///
/// Gesture mapping:
///   LEFT  → Add to Wishlist ❤️
///   RIGHT → Add to Wishlist ❤️
///   UP    → Add to Cart 🛒
///   DOWN  → Refresh: load next 4 products 🔄
// ─────────────────────────────────────────────────────────────────────────────
class SwipeCardStack extends StatefulWidget {
  const SwipeCardStack({super.key});

  @override
  State<SwipeCardStack> createState() => _SwipeCardStackState();
}

class _SwipeCardStackState extends State<SwipeCardStack>
    with TickerProviderStateMixin {
  // Per-card drag offsets and state
  final List<Offset> _offsets = List.filled(4, Offset.zero);
  final List<bool> _dismissed = List.filled(4, false);

  // Per-card fly-out animation controllers (created in initState)
  late final List<AnimationController> _flyControllers;
  final List<Animation<Offset>?> _flyAnims = List.filled(4, null);

  static const double _swipeThreshold = 65.0;

  @override
  void initState() {
    super.initState();
    _flyControllers = List.generate(
      4,
      (_) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 320),
      ),
    );
  }

  @override
  void dispose() {
    for (final c in _flyControllers) {
      c.dispose();
    }
    super.dispose();
  }

  // ── Gesture handlers ─────────────────────────────────────────────────────

  void _onPanStart(int idx, DragStartDetails _) {
    if (_flyControllers[idx].isAnimating || _dismissed[idx]) return;
    setState(() => _offsets[idx] = Offset.zero);
  }

  void _onPanUpdate(int idx, DragUpdateDetails details) {
    if (_flyControllers[idx].isAnimating || _dismissed[idx]) return;
    setState(() => _offsets[idx] += details.delta);
  }

  void _onPanEnd(int idx, DragEndDetails _) {
    if (_dismissed[idx]) return;

    final dx = _offsets[idx].dx;
    final dy = _offsets[idx].dy;

    if (dx.abs() > dy.abs()) {
      // Horizontal dominant
      if (dx > _swipeThreshold) {
        _flyOut(idx, SwipeDirection.right);
      } else if (dx < -_swipeThreshold) {
        _flyOut(idx, SwipeDirection.left);
      } else {
        _snapBack(idx);
      }
    } else {
      // Vertical dominant
      if (dy < -_swipeThreshold) {
        _flyOut(idx, SwipeDirection.up);
      } else if (dy > _swipeThreshold) {
        _flyOut(idx, SwipeDirection.down);
      } else {
        _snapBack(idx);
      }
    }
  }

  // ── Animation helpers ─────────────────────────────────────────────────────

  void _flyOut(int idx, SwipeDirection dir) {
    final size = MediaQuery.of(context).size;
    Offset target;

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

    _flyAnims[idx] = Tween<Offset>(
      begin: _offsets[idx],
      end: target,
    ).animate(CurvedAnimation(
        parent: _flyControllers[idx], curve: Curves.easeInCubic));

    _flyControllers[idx].forward(from: 0).then((_) {
      _handleAction(idx, dir);
    });
  }

  void _snapBack(int idx) {
    final start = _offsets[idx];
    final ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    final anim = Tween<Offset>(begin: start, end: Offset.zero)
        .animate(CurvedAnimation(parent: ctrl, curve: Curves.elasticOut));
    anim.addListener(() => setState(() => _offsets[idx] = anim.value));
    ctrl.forward().then((_) {
      ctrl.dispose();
      if (mounted) setState(() => _offsets[idx] = Offset.zero);
    });
  }

  // ── Business logic ────────────────────────────────────────────────────────

  void _handleAction(int idx, SwipeDirection dir) {
    if (!mounted) return;

    final productProv = context.read<ProductProvider>();
    final wishlist = context.read<WishlistProvider>();
    final cart = context.read<CartProvider>();
    final batch = productProv.currentBatch;

    if (idx >= batch.length) return;
    final product = batch[idx];

    switch (dir) {
      // ← LEFT or → RIGHT → Wishlist
      case SwipeDirection.left:
      case SwipeDirection.right:
        wishlist.addToWishlist(product);
        productProv.removeCardAtIndex(idx);
        _showSnackbar('❤️  Added to Wishlist', AppTheme.wishlistColor);
        setState(() => _dismissed[idx] = true);
        break;

      // ↑ UP → Cart
      case SwipeDirection.up:
        cart.addToCart(product);
        productProv.removeCardAtIndex(idx);
        _showSnackbar('🛒  Added to Cart', AppTheme.cartColor);
        setState(() => _dismissed[idx] = true);
        break;

      // ↓ DOWN → Refresh all 4 cards
      case SwipeDirection.down:
        productProv.loadNextBatch();
        _showSnackbar('🔄  New Products Loaded', AppTheme.white);
        _resetAll();
        return;

      case SwipeDirection.none:
        break;
    }

    // Auto-refresh if all slots cleared
    if (productProv.currentBatch.isEmpty) {
      productProv.loadNextBatch();
      _resetAll();
    }
  }

  void _resetAll() {
    for (final c in _flyControllers) {
      c.reset();
    }
    if (mounted) {
      setState(() {
        for (int i = 0; i < 4; i++) {
          _offsets[i] = Offset.zero;
          _dismissed[i] = false;
          _flyAnims[i] = null;
        }
      });
    }
  }

  void _showSnackbar(String msg, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg,
            style: const TextStyle(
                color: AppTheme.black, fontWeight: FontWeight.w700)),
        backgroundColor: color,
        duration: const Duration(milliseconds: 1400),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, provider, _) {
        final batch = provider.currentBatch;
        if (batch.isEmpty) return _buildEmptyState();

        return LayoutBuilder(builder: (context, constraints) {
          const gap = 10.0;
          final cardW = (constraints.maxWidth - gap) / 2;
          final cardH = (constraints.maxHeight - gap) / 2;

          return Stack(
            clipBehavior: Clip.none,
            children: [
              for (int i = 0; i < 4; i++)
                if (i < batch.length && !_dismissed[i])
                  _buildCard(i, batch[i], cardW, cardH, gap),
            ],
          );
        });
      },
    );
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
        // Resolve current offset
        Offset currentOffset;
        if (_flyControllers[idx].isAnimating && _flyAnims[idx] != null) {
          currentOffset = _flyAnims[idx]!.value;
        } else {
          currentOffset = _offsets[idx];
        }

        final dx = currentOffset.dx;
        final dy = currentOffset.dy;
        final rotation = (dx / 500).clamp(-0.25, 0.25);
        final horizProgress = (dx / 100).clamp(-1.0, 1.0);
        final vertProgress = (dy / 100).clamp(-1.0, 1.0);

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
                swipeProgress: horizProgress,
                verticalProgress: vertProgress,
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
              context.read<ProductProvider>().loadNextBatch();
              _resetAll();
            },
            child: const Text('Load More'),
          ),
        ],
      ),
    );
  }
}
