import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product_model.dart';
import '../riverpod/wishlist_notifier.dart';
import '../riverpod/cart_notifier.dart';
import '../core/theme/app_theme.dart';

class WishlistItemCard extends ConsumerWidget {
  final Product product;
  const WishlistItemCard({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkGrey,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.cardBorder),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(product.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                          color: AppTheme.lightGrey,
                          child: const Icon(Icons.image_not_supported,
                              color: AppTheme.grey))),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () async => ref
                          .read(wishlistProvider.notifier)
                          .removeFromWishlist(product),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            // ignore: deprecated_member_use
                            color: Colors.black.withValues(alpha: 0.7),
                            shape: BoxShape.circle),
                        child: const Icon(Icons.favorite,
                            color: AppTheme.wishlistColor, size: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name,
                      style: GoogleFonts.dmSans(
                          color: AppTheme.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text('\$${product.price.toStringAsFixed(2)}',
                      style: GoogleFonts.dmSans(
                          color: AppTheme.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () async {
                      await ref.read(cartProvider.notifier).addToCart(product);
                      await ref
                          .read(wishlistProvider.notifier)
                          .removeFromWishlist(product);
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: const Text('🛒 Moved to Cart',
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
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                          color: AppTheme.white,
                          borderRadius: BorderRadius.circular(8)),
                      alignment: Alignment.center,
                      child: Text('Add to Cart',
                          style: GoogleFonts.dmSans(
                              color: AppTheme.black,
                              fontSize: 12,
                              fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
