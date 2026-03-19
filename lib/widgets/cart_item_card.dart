import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product_model.dart';
import '../riverpod/cart_notifier.dart';
import '../core/theme/app_theme.dart';

class CartItemCard extends ConsumerWidget {
  final CartItem cartItem;
  const CartItemCard({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final product = cartItem.product;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // ── Card body ───────────────────────────────────────────────
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.darkGrey,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.cardBorder),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 80,
                  height: 96,
                  child: Image.network(product.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                          color: AppTheme.lightGrey,
                          child: const Icon(Icons.image_not_supported,
                              color: AppTheme.grey))),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Pad right so text doesn't go under the ✕ button
                    Padding(
                      padding: const EdgeInsets.only(right: 28),
                      child: Text(product.name,
                          style: GoogleFonts.dmSans(
                              color: AppTheme.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(height: 4),
                    Text(product.category,
                        style: GoogleFonts.dmSans(
                            color: AppTheme.grey, fontSize: 12)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text('\$${product.price.toStringAsFixed(2)}',
                            style: GoogleFonts.dmSans(
                                color: AppTheme.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700)),
                        const Spacer(),
                        _QuantitySelector(cartItem: cartItem),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // ── ✕ close button — top-right corner ──────────────────────
        Positioned(
          top: 8,
          right: 8,
          child: GestureDetector(
            onTap: () async =>
                ref.read(cartProvider.notifier).removeFromCart(product),
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: AppTheme.lightGrey,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.cardBorder),
              ),
              child: const Icon(Icons.close, color: AppTheme.grey, size: 14),
            ),
          ),
        ),
      ],
    );
  }
}

class _QuantitySelector extends ConsumerWidget {
  final CartItem cartItem;
  const _QuantitySelector({required this.cartItem});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppTheme.cardBorder),
          borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _QtyButton(
            icon: Icons.remove,
            onTap: () => ref
                .read(cartProvider.notifier)
                .decrementQuantity(cartItem.product),
          ),
          Container(
            width: 36,
            alignment: Alignment.center,
            child: Text('${cartItem.quantity}',
                style: GoogleFonts.dmSans(
                    color: AppTheme.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700)),
          ),
          _QtyButton(
            icon: Icons.add,
            onTap: () => ref
                .read(cartProvider.notifier)
                .incrementQuantity(cartItem.product),
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        alignment: Alignment.center,
        child: Icon(icon, color: AppTheme.white, size: 14),
      ),
    );
  }
}
