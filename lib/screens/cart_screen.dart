import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/cart_provider.dart';
import '../core/theme/app_theme.dart';
import '../widgets/cart_item_card.dart';

/// Cart screen – shows all products swiped down with checkout.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: Consumer<CartProvider>(
          builder: (context, cart, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context, cart.itemCount),
                Expanded(
                  child: cart.cartItems.isEmpty
                      ? _buildEmptyState()
                      : _buildCartList(cart),
                ),
                if (cart.cartItems.isNotEmpty)
                  _buildCheckoutSection(context, cart),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Cart',
                style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '$count ${count == 1 ? 'item' : 'items'}',
                style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13),
              ),
            ],
          ),
          const Spacer(),
          if (count > 0)
            GestureDetector(
              onTap: () => _confirmClear(context),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  'Clear all',
                  style: GoogleFonts.dmSans(
                    color: Colors.redAccent,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCartList(CartProvider cart) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: cart.cartItems.length,
      itemBuilder: (context, index) {
        return CartItemCard(cartItem: cart.cartItems[index]);
      },
    );
  }

  Widget _buildCheckoutSection(BuildContext context, CartProvider cart) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: const BoxDecoration(
        color: AppTheme.darkGrey,
        border: Border(top: BorderSide(color: AppTheme.cardBorder)),
      ),
      child: Column(
        children: [
          // Subtotal row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Subtotal',
                  style:
                      GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 14)),
              Text(
                '\$${cart.totalPrice.toStringAsFixed(2)}',
                style: GoogleFonts.dmSans(color: AppTheme.white, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Shipping
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Shipping',
                  style:
                      GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 14)),
              Text(
                cart.totalPrice > 100 ? 'FREE' : '\$9.99',
                style: GoogleFonts.dmSans(
                  color: cart.totalPrice > 100
                      ? AppTheme.cartColor
                      : AppTheme.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: AppTheme.cardBorder),
          ),
          // Total
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '\$${(cart.totalPrice + (cart.totalPrice > 100 ? 0 : 9.99)).toStringAsFixed(2)}',
                style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Checkout button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _showCheckoutSuccess(context, cart),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.white,
                foregroundColor: AppTheme.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: Text(
                'Checkout',
                style: GoogleFonts.dmSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🛒', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          Text(
            'Your cart is empty',
            style: GoogleFonts.dmSans(
              color: AppTheme.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Swipe up to add products',
            style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 14),
          ),
        ],
      ),
    );
  }

  void _confirmClear(BuildContext context) {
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
            child:
                Text('Cancel', style: GoogleFonts.dmSans(color: AppTheme.grey)),
          ),
          TextButton(
            onPressed: () async {
              await context.read<CartProvider>().clearCart();
              Navigator.pop(ctx);
            },
            child: Text('Clear',
                style: GoogleFonts.dmSans(color: AppTheme.wishlistColor)),
          ),
        ],
      ),
    );
  }

  void _showCheckoutSuccess(BuildContext context, CartProvider cart) {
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
            Text(
              'Order Placed!',
              style: GoogleFonts.dmSans(
                color: AppTheme.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your order has been successfully placed.',
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 14),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  cart.clearCart();
                  Navigator.pop(ctx);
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
