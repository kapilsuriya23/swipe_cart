import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../providers/product_provider.dart';
import '../providers/wishlist_provider.dart';
import '../providers/cart_provider.dart';
import '../core/theme/app_theme.dart';
import 'product_card.dart';

/// Swipe direction enum for clarity.
enum SwipeDirection { left, right, up, down, none }

/// The core swipe-card stack widget.
/// Renders up to 4 stacked product cards with Tinder-style swipe gestures.
class SwipeCardStack extends StatefulWidget {
  final VoidCallback? onSwipeRight;
  final VoidCallback? onSwipeLeft;
  final VoidCallback? onSwipeDown;
  final VoidCallback? onSwipeUp;

  const SwipeCardStack({
    super.key,
    this.onSwipeRight,
    this.onSwipeLeft,
    this.onSwipeDown,
    this.onSwipeUp,
  });

  @override
  State<SwipeCardStack> createState() => _SwipeCardStackState();
}

class _SwipeCardStackState extends State<SwipeCardStack>
    with TickerProviderStateMixin {
  // Drag tracking
  Offset _dragOffset = Offset.zero;
  bool _isDragging = false;

  // Fly-out animation
  late AnimationController _flyOutController;
  late Animation<Offset> _flyOutAnimation;
  SwipeDirection _activeSwipeDir = SwipeDirection.none;

  // Overlay feedback (scale pulse)
  late AnimationController _feedbackController;

  static const double _swipeThreshold = 80.0;
  static const double _verticalSwipeThreshold = 80.0;

  @override
  void initState() {
    super.initState();

    _flyOutController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _feedbackController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  @override
  void dispose() {
    _flyOutController.dispose();
    _feedbackController.dispose();
    super.dispose();
  }

  // ── Gesture handlers ──────────────────────────────────────

  void _onPanStart(DragStartDetails details) {
    if (_flyOutController.isAnimating) return;
    setState(() {
      _isDragging = true;
      _dragOffset = Offset.zero;
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (!_isDragging || _flyOutController.isAnimating) return;
    setState(() {
      _dragOffset += details.delta;
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (!_isDragging) return;
    _isDragging = false;

    final dx = _dragOffset.dx;
    final dy = _dragOffset.dy;

    // Determine dominant direction
    if (dx.abs() > dy.abs()) {
      // Horizontal swipe
      if (dx > _swipeThreshold) {
        _flyOut(SwipeDirection.right);
      } else if (dx < -_swipeThreshold) {
        _flyOut(SwipeDirection.left);
      } else {
        _snapBack();
      }
    } else {
      // Vertical swipe
      if (dy > _verticalSwipeThreshold) {
        _flyOut(SwipeDirection.down);
      } else if (dy < -_verticalSwipeThreshold) {
        _flyOut(SwipeDirection.up);
      } else {
        _snapBack();
      }
    }
  }

  /// Animate the card flying off screen in the given direction.
  void _flyOut(SwipeDirection direction) {
    final screenSize = MediaQuery.of(context).size;
    Offset target;

    switch (direction) {
      case SwipeDirection.right:
        target = Offset(screenSize.width * 1.5, _dragOffset.dy * 0.5);
        break;
      case SwipeDirection.left:
        target = Offset(-screenSize.width * 1.5, _dragOffset.dy * 0.5);
        break;
      case SwipeDirection.down:
        target = Offset(_dragOffset.dx * 0.5, screenSize.height * 1.5);
        break;
      case SwipeDirection.up:
        target = Offset(_dragOffset.dx * 0.5, -screenSize.height * 1.5);
        break;
      case SwipeDirection.none:
        _snapBack();
        return;
    }

    _flyOutAnimation = Tween<Offset>(
      begin: _dragOffset,
      end: target,
    ).animate(CurvedAnimation(parent: _flyOutController, curve: Curves.easeInCubic));

    setState(() => _activeSwipeDir = direction);

    _flyOutController.forward(from: 0).then((_) {
      _handleSwipeAction(direction);
      _resetCard();
    });
  }

  /// Handle the business logic for each swipe direction.
  void _handleSwipeAction(SwipeDirection direction) {
    final productProv = context.read<ProductProvider>();
    final wishlist = context.read<WishlistProvider>();
    final cart = context.read<CartProvider>();
    final topCard = productProv.topCard;

    if (topCard == null) return;

    switch (direction) {
      case SwipeDirection.right:
        wishlist.addToWishlist(topCard);
        productProv.removeTopCard();
        widget.onSwipeRight?.call();
        _showSnackbar('❤️ Added to Wishlist', AppTheme.wishlistColor);
        break;
      case SwipeDirection.left:
        productProv.removeTopCard();
        widget.onSwipeLeft?.call();
        break;
      case SwipeDirection.down:
        cart.addToCart(topCard);
        productProv.removeTopCard();
        widget.onSwipeDown?.call();
        _showSnackbar('🛒 Added to Cart', AppTheme.cartColor);
        break;
      case SwipeDirection.up:
        productProv.loadNextBatch();
        widget.onSwipeUp?.call();
        _showSnackbar('🔄 Next Products', AppTheme.white);
        break;
      case SwipeDirection.none:
        break;
    }
  }

  void _showSnackbar(String message, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(color: AppTheme.black, fontWeight: FontWeight.w700),
        ),
        backgroundColor: color,
        duration: const Duration(milliseconds: 1500),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void _snapBack() {
    // Animate back to center using a spring-like effect
    final snapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    final snapAnim = Tween<Offset>(
      begin: _dragOffset,
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: snapController, curve: Curves.elasticOut));

    snapAnim.addListener(() {
      setState(() => _dragOffset = snapAnim.value);
    });
    snapController.forward().then((_) {
      snapController.dispose();
      setState(() => _dragOffset = Offset.zero);
    });
  }

  void _resetCard() {
    setState(() {
      _dragOffset = Offset.zero;
      _activeSwipeDir = SwipeDirection.none;
    });
    _flyOutController.reset();
  }

  // ── Computed properties ────────────────────────────────────

  Offset get _currentOffset {
    if (_flyOutController.isAnimating) {
      return _flyOutAnimation.value;
    }
    return _dragOffset;
  }

  double get _rotation {
    // Tilt based on horizontal drag
    return (_currentOffset.dx / 400).clamp(-0.3, 0.3);
  }

  double get _horizontalProgress {
    return (_currentOffset.dx / 200).clamp(-1.0, 1.0);
  }

  double get _verticalProgress {
    return (_currentOffset.dy / 200).clamp(-1.0, 1.0);
  }

  // ── Build ──────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, productProvider, _) {
        final batch = productProvider.currentBatch;

        if (batch.isEmpty) {
          return _buildEmptyState();
        }

        return SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background cards (3rd, 2nd from back) – static, scaled down
              for (int i = batch.length - 1; i > 0; i--)
                _buildBackgroundCard(batch[i], i),

              // Top card – draggable
              if (batch.isNotEmpty) _buildTopCard(batch.first),
            ],
          ),
        );
      },
    );
  }

  /// Background stacked cards (scaled and offset for depth effect).
  Widget _buildBackgroundCard(Product product, int stackIndex) {
    final scale = 1.0 - (stackIndex * 0.05);
    final verticalOffset = stackIndex * 14.0;

    return Positioned(
      left: 16,
      right: 16,
      top: verticalOffset,
      bottom: -verticalOffset,
      child: Transform.scale(
        scale: scale,
        child: Opacity(
          opacity: 1.0 - (stackIndex * 0.15),
          child: ProductCard(product: product),
        ),
      ),
    );
  }

  /// Top interactive card with gesture detection.
  Widget _buildTopCard(Product product) {
    final offset = _currentOffset;
    final rotation = _rotation;

    return Positioned(
      left: 16,
      right: 16,
      top: 0,
      bottom: 0,
      child: GestureDetector(
        onPanStart: _onPanStart,
        onPanUpdate: _onPanUpdate,
        onPanEnd: _onPanEnd,
        child: AnimatedBuilder(
          animation: _flyOutController,
          builder: (context, child) {
            return Transform.translate(
              offset: _currentOffset,
              child: Transform.rotate(
                angle: _rotation,
                child: child,
              ),
            );
          },
          child: ProductCard(
            product: product,
            rotation: rotation,
            swipeProgress: _horizontalProgress,
            verticalProgress: _verticalProgress,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('✦', style: TextStyle(color: AppTheme.grey, fontSize: 48)),
          const SizedBox(height: 16),
          const Text(
            'You\'ve seen everything',
            style: TextStyle(
              color: AppTheme.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Swipe up to reload products',
            style: TextStyle(color: AppTheme.grey, fontSize: 14),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => context.read<ProductProvider>().loadNextBatch(),
            child: const Text('Reload'),
          ),
        ],
      ),
    );
  }
}
