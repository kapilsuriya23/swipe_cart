import 'package:flutter/material.dart';
//import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
//import '../providers/cart_provider.dart';
//import '../providers/wishlist_provider.dart';
import '../core/theme/app_theme.dart';
import '../widgets/swipe_card_stack.dart';

/// Home screen – 2×2 swipeable product card grid.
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
            _buildSwipeHints(),
            const SizedBox(height: 8),
            const Expanded(child: _SwipeArea()),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    //final cartCount = context.watch<CartProvider>().itemCount;
    //final wishCount = context.watch<WishlistProvider>().count;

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
          // const Spacer(),
          // _StatBadge(icon: '❤️', count: wishCount),
          // const SizedBox(width: 12),
          // _StatBadge(icon: '🛒', count: cartCount),
        ],
      ),
    );
  }

  /// Gesture hint bar showing updated swipe mappings.
  Widget _buildSwipeHints() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _Hint(icon: '←', label: 'Wishlist', color: AppTheme.wishlistColor),
          _Hint(icon: '↑', label: 'Cart', color: AppTheme.cartColor),
          _Hint(icon: '↓', label: 'Refresh', color: AppTheme.grey),
          _Hint(icon: '→', label: 'Wishlist', color: AppTheme.wishlistColor),
        ],
      ),
    );
  }
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _SwipeArea extends StatelessWidget {
  const _SwipeArea();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: SwipeCardStack(),
    );
  }
}

// ignore: unused_element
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
              // ignore: deprecated_member_use
              color: color.withOpacity(0.8),
              fontSize: 10,
              letterSpacing: 1),
        ),
      ],
    );
  }
}
