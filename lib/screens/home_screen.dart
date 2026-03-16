import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/product_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/wishlist_provider.dart';
import '../core/theme/app_theme.dart';
import '../widgets/swipe_card_stack.dart';

/// Home screen – displays the swipeable product card stack.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            const SizedBox(height: 8),
            const Expanded(child: _SwipeArea()),
            _buildActionButtons(context),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final cartCount = context.watch<CartProvider>().itemCount;
    final wishCount = context.watch<WishlistProvider>().count;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SWIPE RIGHT',
                style: GoogleFonts.dmMono(
                  color: AppTheme.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                ),
              ),
              Text(
                'Discover your style',
                style: GoogleFonts.dmSans(
                  color: AppTheme.grey,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Quick stats
          _StatBadge(icon: '❤️', count: wishCount),
          const SizedBox(width: 12),
          _StatBadge(icon: '🛒', count: cartCount),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    final productProv = context.read<ProductProvider>();
    final wishlist = context.read<WishlistProvider>();
    final cart = context.read<CartProvider>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 48),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Skip
          _ActionButton(
            icon: Icons.close,
            color: AppTheme.grey,
            size: 52,
            onTap: () {
              final top = productProv.topCard;
              if (top != null) productProv.removeTopCard();
            },
          ),
          // Cart
          _ActionButton(
            icon: Icons.shopping_bag_outlined,
            color: AppTheme.cartColor,
            size: 48,
            onTap: () {
              final top = productProv.topCard;
              if (top != null) {
                cart.addToCart(top);
                productProv.removeTopCard();
                ScaffoldMessenger.of(context)
                  ..clearSnackBars()
                  ..showSnackBar(SnackBar(
                    content: const Text('🛒 Added to Cart',
                        style: TextStyle(
                            color: AppTheme.black,
                            fontWeight: FontWeight.w700)),
                    backgroundColor: AppTheme.cartColor,
                    duration: const Duration(milliseconds: 1200),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    margin: const EdgeInsets.all(16),
                  ));
              }
            },
          ),
          // Wishlist
          _ActionButton(
            icon: Icons.favorite_border,
            color: AppTheme.wishlistColor,
            size: 52,
            onTap: () {
              final top = productProv.topCard;
              if (top != null) {
                wishlist.addToWishlist(top);
                productProv.removeTopCard();
                ScaffoldMessenger.of(context)
                  ..clearSnackBars()
                  ..showSnackBar(SnackBar(
                    content: const Text('❤️ Added to Wishlist',
                        style: TextStyle(
                            color: AppTheme.black,
                            fontWeight: FontWeight.w700)),
                    backgroundColor: AppTheme.wishlistColor,
                    duration: const Duration(milliseconds: 1200),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    margin: const EdgeInsets.all(16),
                  ));
              }
            },
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ────────────────────────────────────────────────────────────

class _SwipeArea extends StatelessWidget {
  const _SwipeArea();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: SwipeCardStack(),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String icon;
  final int count;
  const _StatBadge({required this.icon, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.darkGrey,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.cardBorder),
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 4),
          Text(
            '$count',
            style: GoogleFonts.dmSans(
              color: AppTheme.white,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _Hint extends StatelessWidget {
  final String icon;
  final String label;
  final Color color;
  const _Hint({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(icon,
            style: TextStyle(
                color: color, fontSize: 14, fontWeight: FontWeight.w700)),
        const SizedBox(width: 4),
        Text(
          label,
          style: GoogleFonts.dmMono(
              color: color.withOpacity(0.8), fontSize: 10, letterSpacing: 1),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final VoidCallback onTap;
  const _ActionButton({
    required this.icon,
    required this.color,
    required this.size,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 2),
          color: color.withOpacity(0.1),
        ),
        child: Icon(icon, color: color, size: size * 0.45),
      ),
    );
  }
}
