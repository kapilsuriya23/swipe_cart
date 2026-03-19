import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../riverpod/cart_notifier.dart';
import '../core/theme/app_theme.dart';
import '../widgets/cart_item_card.dart';
import '../riverpod/orders_notifier.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final totalPrice = ref.watch(cartTotalPriceProvider);
    final itemCount = ref.watch(cartItemCountProvider);

    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context, ref, itemCount),
            Expanded(
              child: cartItems.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: cartItems.length,
                      itemBuilder: (_, i) =>
                          CartItemCard(cartItem: cartItems[i]),
                    ),
            ),
            if (cartItems.isNotEmpty) _buildCheckout(context, ref, totalPrice),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, WidgetRef ref, int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Cart',
                  style: GoogleFonts.dmSans(
                      color: AppTheme.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w700)),
              Text('$count ${count == 1 ? 'item' : 'items'}',
                  style:
                      GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13)),
            ],
          ),
          const Spacer(),
          if (count > 0)
            GestureDetector(
              onTap: () => _confirmClear(context, ref),
              child: Text('Clear',
                  style: GoogleFonts.dmSans(
                      color: AppTheme.grey,
                      fontSize: 13,
                      decoration: TextDecoration.underline)),
            ),
        ],
      ),
    );
  }

  Widget _buildCheckout(BuildContext context, WidgetRef ref, double total) {
    final shipping = total > 100 ? 0.0 : 9.99;
    final grandTotal = total + shipping;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: const BoxDecoration(
        color: AppTheme.darkGrey,
        border: Border(top: BorderSide(color: AppTheme.cardBorder)),
      ),
      child: Column(
        children: [
          _priceRow(
              'Subtotal', '\$${total.toStringAsFixed(2)}', AppTheme.white),
          const SizedBox(height: 8),
          _priceRow(
            'Shipping',
            total > 100 ? 'FREE' : '\$9.99',
            total > 100 ? AppTheme.cartColor : AppTheme.white,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: AppTheme.cardBorder),
          ),
          _priceRow(
              'Total', '\$${grandTotal.toStringAsFixed(2)}', AppTheme.white,
              large: true),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _showCheckoutSuccess(context, ref),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: Text('Checkout',
                  style: GoogleFonts.dmSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.black)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceRow(String label, String value, Color valueColor,
      {bool large = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: GoogleFonts.dmSans(
                color: large ? AppTheme.white : AppTheme.grey,
                fontSize: large ? 18 : 14,
                fontWeight: large ? FontWeight.w700 : FontWeight.w400)),
        Text(value,
            style: GoogleFonts.dmSans(
                color: valueColor,
                fontSize: large ? 22 : 14,
                fontWeight: large ? FontWeight.w700 : FontWeight.w400)),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🛒', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          Text('Your cart is empty',
              style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Swipe up to add products',
              style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 14)),
        ],
      ),
    );
  }

  void _confirmClear(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.darkGrey,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Clear Cart?',
            style: GoogleFonts.dmSans(
                color: AppTheme.white, fontWeight: FontWeight.w700)),
        content: Text('Remove all items from cart?',
            style: GoogleFonts.dmSans(color: AppTheme.grey)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel',
                  style: GoogleFonts.dmSans(color: AppTheme.grey))),
          TextButton(
            onPressed: () async {
              await ref.read(ordersProvider.notifier).placeOrder(
                    cartItems: ref.read(cartProvider),
                    total: ref.read(cartTotalPriceProvider),
                  );
              await ref.read(cartProvider.notifier).clearCart();
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: Text('Clear',
                style: GoogleFonts.dmSans(color: AppTheme.wishlistColor)),
          ),
        ],
      ),
    );
  }

  void _showCheckoutSuccess(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.darkGrey,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('✅', style: TextStyle(fontSize: 52)),
            const SizedBox(height: 16),
            Text('Order Placed!',
                style: GoogleFonts.dmSans(
                    color: AppTheme.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('Your order has been successfully placed.',
                textAlign: TextAlign.center,
                style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 14)),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await ref.read(cartProvider.notifier).clearCart();
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Continue Shopping'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
