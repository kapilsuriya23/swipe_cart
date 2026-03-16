import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product_model.dart';
import '../core/theme/app_theme.dart';

/// A single swipeable product card displayed in the home stack.
class ProductCard extends StatelessWidget {
  final Product product;
  final double rotation;
  final double swipeProgress; // -1.0 (left) to 1.0 (right), vertical for up/down
  final double verticalProgress;

  const ProductCard({
    super.key,
    required this.product,
    this.rotation = 0.0,
    this.swipeProgress = 0.0,
    this.verticalProgress = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkGrey,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.cardBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ── Product Image ──────────────────────────────
            _buildImage(),

            // ── Gradient overlay at bottom ─────────────────
            _buildGradientOverlay(),

            // ── Product info ───────────────────────────────
            _buildProductInfo(),

            // ── Swipe indicator overlays ───────────────────
            if (swipeProgress > 0.1) _buildSwipeLabel('WISHLIST ❤️', AppTheme.wishlistColor, Alignment.topLeft),
            if (swipeProgress < -0.1) _buildSwipeLabel('SKIP ✕', AppTheme.skipColor, Alignment.topRight),
            if (verticalProgress > 0.1) _buildSwipeLabel('CART 🛒', AppTheme.cartColor, Alignment.bottomCenter),
            if (verticalProgress < -0.1) _buildSwipeLabel('NEXT ↑', AppTheme.white, Alignment.topCenter),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Image.network(
      product.imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        color: AppTheme.lightGrey,
        child: const Icon(Icons.image_not_supported, color: AppTheme.grey, size: 64),
      ),
      loadingBuilder: (_, child, progress) {
        if (progress == null) return child;
        return Container(
          color: AppTheme.lightGrey,
          child: const Center(
            child: CircularProgressIndicator(color: AppTheme.grey, strokeWidth: 2),
          ),
        );
      },
    );
  }

  Widget _buildGradientOverlay() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      height: 260,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Colors.black.withOpacity(0.95),
              Colors.black.withOpacity(0.7),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductInfo() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Brand tag
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.white.withOpacity(0.3)),
              ),
              child: Text(
                product.brand.toUpperCase(),
                style: GoogleFonts.dmMono(
                  color: AppTheme.grey,
                  fontSize: 10,
                  letterSpacing: 2,
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Product name
            Text(
              product.name,
              style: GoogleFonts.dmSans(
                color: AppTheme.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 4),
            // Category
            Text(
              product.category,
              style: GoogleFonts.dmSans(
                color: AppTheme.grey,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 12),
            // Price + swipe hints
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: GoogleFonts.dmSans(
                    color: AppTheme.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                // Mini action hints
                Row(
                  children: [
                    _miniHint('←', 'skip', AppTheme.grey),
                    const SizedBox(width: 8),
                    _miniHint('↓', 'cart', AppTheme.cartColor),
                    const SizedBox(width: 8),
                    _miniHint('→', 'wish', AppTheme.wishlistColor),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _miniHint(String arrow, String label, Color color) {
    return Column(
      children: [
        Text(arrow, style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.w700)),
        Text(label, style: GoogleFonts.dmMono(color: color.withOpacity(0.7), fontSize: 8, letterSpacing: 1)),
      ],
    );
  }

  Widget _buildSwipeLabel(String text, Color color, Alignment alignment) {
    double opacity;
    if (alignment == Alignment.topLeft || alignment == Alignment.topRight) {
      opacity = (swipeProgress.abs()).clamp(0.0, 1.0);
    } else {
      opacity = (verticalProgress.abs()).clamp(0.0, 1.0);
    }

    return Positioned.fill(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Align(
          alignment: alignment,
          child: Opacity(
            opacity: opacity,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                border: Border.all(color: color, width: 3),
                borderRadius: BorderRadius.circular(12),
                color: color.withOpacity(0.15),
              ),
              child: Text(
                text,
                style: GoogleFonts.dmSans(
                  color: color,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
