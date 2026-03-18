import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product_model.dart';
import '../core/theme/app_theme.dart';

/// A single swipeable product card.
/// [compact] = true renders a smaller layout for the 2×2 grid.
class ProductCard extends StatelessWidget {
  final Product product;
  final double rotation;
  final double swipeProgress; // -1.0 (left)  →  1.0 (right)
  final double verticalProgress; // -1.0 (up)    →  1.0 (down)
  final bool compact;

  const ProductCard({
    super.key,
    required this.product,
    this.rotation = 0.0,
    this.swipeProgress = 0.0,
    this.verticalProgress = 0.0,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final radius = compact ? 16.0 : 24.0;
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkGrey,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppTheme.cardBorder, width: 1),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.5),
            blurRadius: compact ? 10 : 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            _buildImage(),
            _buildGradientOverlay(),
            compact ? _buildCompactInfo() : _buildFullInfo(),
            // Swipe overlays
            // if (swipeProgress > 0.12)
            //   _buildSwipeLabel('WISHLIST ❤️', AppTheme.wishlistColor,
            //       Alignment.topLeft, swipeProgress.abs()),
            // if (swipeProgress < -0.12)
            //   _buildSwipeLabel('WISHLIST ❤️', AppTheme.wishlistColor,
            //       Alignment.topRight, swipeProgress.abs()),
            // if (verticalProgress < -0.12)
            //   _buildSwipeLabel('CART 🛒', AppTheme.cartColor,
            //       Alignment.topCenter, verticalProgress.abs()),
            // if (verticalProgress > 0.12)
            //   _buildSwipeLabel('REFRESH 🔄', AppTheme.white,
            //       Alignment.bottomCenter, verticalProgress.abs()),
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
        child: const Icon(Icons.image_not_supported,
            color: AppTheme.grey, size: 40),
      ),
      loadingBuilder: (_, child, progress) {
        if (progress == null) return child;
        return Container(
          color: AppTheme.lightGrey,
          child: const Center(
            child:
                CircularProgressIndicator(color: AppTheme.grey, strokeWidth: 2),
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
      height: compact ? 120 : 260,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              // ignore: deprecated_member_use
              Colors.black.withOpacity(0.95),
              // ignore: deprecated_member_use
              Colors.black.withOpacity(0.55),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }

  /// Compact info for 2×2 grid cards.
  Widget _buildCompactInfo() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              product.name,
              style: GoogleFonts.dmSans(
                color: AppTheme.white,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 3),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: GoogleFonts.dmSans(
                color: AppTheme.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Full info for single large card layout.
  Widget _buildFullInfo() {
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
                // ignore: deprecated_member_use
                color: AppTheme.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                // ignore: deprecated_member_use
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
            Text(
              product.category,
              style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13),
            ),
            const SizedBox(height: 12),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: GoogleFonts.dmSans(
                color: AppTheme.white,
                fontSize: 26,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

//   Widget _buildSwipeLabel(
//       String text, Color color, Alignment alignment, double opacity) {
//     return Positioned.fill(
//       child: Padding(
//         padding: const EdgeInsets.all(8),
//         child: Align(
//           alignment: alignment,
//           child: Opacity(
//             opacity: opacity.clamp(0.0, 1.0),
//             child: Container(
//               padding: EdgeInsets.symmetric(
//                   horizontal: compact ? 8 : 12, vertical: compact ? 4 : 8),
//               decoration: BoxDecoration(
//                 border: Border.all(color: color, width: 2),
//                 borderRadius: BorderRadius.circular(8),
//                 color: color.withOpacity(0.15),
//               ),
//               child: Text(
//                 text,
//                 style: GoogleFonts.dmSans(
//                   color: color,
//                   fontSize: compact ? 10 : 14,
//                   fontWeight: FontWeight.w800,
//                   letterSpacing: 1,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
}
