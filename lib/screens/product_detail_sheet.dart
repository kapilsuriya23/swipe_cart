import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_theme.dart';
import '../models/product_model.dart';
import '../riverpod/cart_notifier.dart';
import '../riverpod/wishlist_notifier.dart';

/// Full-screen product detail popup.
/// Opened on long-press of a card.
/// Swipe down anywhere on the sheet to dismiss.
class ProductDetailSheet extends ConsumerStatefulWidget {
  final Product product;

  const ProductDetailSheet({super.key, required this.product});

  /// Show as a draggable bottom sheet that covers the full screen.
  static Future<void> show(BuildContext context, Product product) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.85),
      builder: (_) => ProductDetailSheet(product: product),
    );
  }

  @override
  ConsumerState<ProductDetailSheet> createState() => _ProductDetailSheetState();
}

class _ProductDetailSheetState extends ConsumerState<ProductDetailSheet> {
  int _currentImage = 0;
  String? _selectedColor;
  final PageController _pageCtrl = PageController();

  Product get p => widget.product;

  @override
  void initState() {
    super.initState();
    _selectedColor = p.colors.isNotEmpty ? p.colors.first : null;
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final inWishlist = ref.watch(wishlistProvider).any((x) => x.id == p.id);
    final inCart = ref.watch(cartProvider).any((x) => x.product.id == p.id);
    final images = p.allImages;

    return DraggableScrollableSheet(
      initialChildSize: 0.95,
      minChildSize: 0.5, // swipe down past 50% → sheet snaps shut
      maxChildSize: 0.95,
      snap: true,
      snapSizes: const [0.5, 0.95],
      builder: (context, scrollCtrl) {
        return Container(
          decoration: const BoxDecoration(
            color: AppTheme.black,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // ── Drag handle ───────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.grey.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              Expanded(
                child: ListView(
                  controller: scrollCtrl,
                  padding: EdgeInsets.zero,
                  children: [
                    // ── Image carousel ────────────────────────────────
                    SizedBox(
                      height: 380,
                      child: Stack(
                        children: [
                          PageView.builder(
                            controller: _pageCtrl,
                            itemCount: images.length,
                            onPageChanged: (i) =>
                                setState(() => _currentImage = i),
                            itemBuilder: (_, i) => Image.network(
                              images[i],
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: AppTheme.darkGrey,
                                child: const Icon(Icons.image_not_supported,
                                    color: AppTheme.grey, size: 48),
                              ),
                              loadingBuilder: (_, child, prog) {
                                if (prog == null) return child;
                                return Container(
                                  color: AppTheme.darkGrey,
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                        color: AppTheme.grey, strokeWidth: 2),
                                  ),
                                );
                              },
                            ),
                          ),

                          // Close button
                          Positioned(
                            top: 12,
                            right: 12,
                            child: GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.6),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.close,
                                    color: AppTheme.white, size: 18),
                              ),
                            ),
                          ),

                          // Dot indicators (only when >1 image)
                          if (images.length > 1)
                            Positioned(
                              bottom: 14,
                              left: 0,
                              right: 0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  images.length,
                                  (i) => AnimatedContainer(
                                    duration: const Duration(milliseconds: 250),
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 3),
                                    width: _currentImage == i ? 18 : 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: _currentImage == i
                                          ? AppTheme.white
                                          : AppTheme.grey,
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    // ── Thumbnail strip ───────────────────────────────
                    if (images.length > 1) ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 64,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          scrollDirection: Axis.horizontal,
                          itemCount: images.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (_, i) => GestureDetector(
                            onTap: () {
                              _pageCtrl.animateToPage(i,
                                  duration: const Duration(milliseconds: 280),
                                  curve: Curves.easeInOut);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: 58,
                              height: 64,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: _currentImage == i
                                      ? AppTheme.white
                                      : AppTheme.cardBorder,
                                  width: _currentImage == i ? 2 : 1,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(9),
                                child: Image.network(images[i],
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) =>
                                        Container(color: AppTheme.darkGrey)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],

                    // ── Product info ──────────────────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Brand + wishlist row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppTheme.lightGrey,
                                  borderRadius: BorderRadius.circular(20),
                                  border:
                                      Border.all(color: AppTheme.cardBorder),
                                ),
                                child: Text(p.brand.toUpperCase(),
                                    style: GoogleFonts.dmMono(
                                        color: AppTheme.grey,
                                        fontSize: 10,
                                        letterSpacing: 2)),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  if (inWishlist) {
                                    await ref
                                        .read(wishlistProvider.notifier)
                                        .removeFromWishlist(p);
                                  } else {
                                    await ref
                                        .read(wishlistProvider.notifier)
                                        .addToWishlist(p);
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppTheme.darkGrey,
                                    shape: BoxShape.circle,
                                    border:
                                        Border.all(color: AppTheme.cardBorder),
                                  ),
                                  child: Icon(
                                    inWishlist
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: inWishlist
                                        ? AppTheme.wishlistColor
                                        : AppTheme.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // Name
                          Text(p.name,
                              style: GoogleFonts.dmSans(
                                  color: AppTheme.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  height: 1.2)),

                          const SizedBox(height: 4),

                          // Category
                          Text(p.category,
                              style: GoogleFonts.dmSans(
                                  color: AppTheme.grey, fontSize: 13)),

                          const SizedBox(height: 14),

                          // Price
                          Text('\$${p.price.toStringAsFixed(2)}',
                              style: GoogleFonts.dmSans(
                                  color: AppTheme.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700)),

                          // ── Colors ──────────────────────────────────
                          _buildColors(),

                          // ── Description ──────────────────────────────
                          const SizedBox(height: 20),
                          Text('Description',
                              style: GoogleFonts.dmSans(
                                  color: AppTheme.grey,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1)),
                          const SizedBox(height: 8),
                          Text(p.description,
                              style: GoogleFonts.dmSans(
                                  color: AppTheme.white,
                                  fontSize: 14,
                                  height: 1.6)),

                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ── Bottom action bar ─────────────────────────────────
              Container(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
                decoration: const BoxDecoration(
                  color: AppTheme.darkGrey,
                  border: Border(top: BorderSide(color: AppTheme.cardBorder)),
                ),
                child: Row(
                  children: [
                    // Wishlist icon button
                    GestureDetector(
                      onTap: () async {
                        if (inWishlist) {
                          await ref
                              .read(wishlistProvider.notifier)
                              .removeFromWishlist(p);
                        } else {
                          await ref
                              .read(wishlistProvider.notifier)
                              .addToWishlist(p);
                          _showSnackbar(
                              '❤️  Added to Wishlist', AppTheme.wishlistColor);
                        }
                      },
                      child: Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppTheme.lightGrey,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.cardBorder),
                        ),
                        child: Icon(
                          inWishlist ? Icons.favorite : Icons.favorite_border,
                          color: inWishlist
                              ? AppTheme.wishlistColor
                              : AppTheme.white,
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Add to Cart button
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          await ref.read(cartProvider.notifier).addToCart(p);
                          _showSnackbar(
                              '🛒  Added to Cart', AppTheme.cartColor);
                        },
                        child: Container(
                          height: 52,
                          decoration: BoxDecoration(
                            color: inCart
                                ? AppTheme.cartColor.withValues(alpha: 0.15)
                                : AppTheme.white,
                            borderRadius: BorderRadius.circular(14),
                            border: inCart
                                ? Border.all(color: AppTheme.cartColor)
                                : null,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            inCart ? 'Added to Cart ✓' : 'Add to Cart',
                            style: GoogleFonts.dmSans(
                              color:
                                  inCart ? AppTheme.cartColor : AppTheme.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildColors() {
    final colors = p.colors;
    if (colors.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text('Color',
            style: GoogleFonts.dmSans(
                color: AppTheme.grey,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 1)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: colors.map((color) {
            final isSelected = _selectedColor == color;
            return GestureDetector(
              onTap: () => setState(() => _selectedColor = color),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.white : AppTheme.darkGrey,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppTheme.white : AppTheme.cardBorder,
                  ),
                ),
                child: Text(color,
                    style: GoogleFonts.dmSans(
                      color: isSelected ? AppTheme.black : AppTheme.white,
                      fontSize: 13,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w400,
                    )),
              ),
            );
          }).toList(),
        ),
      ],
    );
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
}
