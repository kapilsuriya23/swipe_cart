import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_theme.dart';
import '../core/api_client.dart';
import '../models/address_model.dart';
import '../models/product_model.dart';
import '../riverpod/address_notifier.dart';
import '../riverpod/cart_notifier.dart';
import '../riverpod/orders_notifier.dart';
import '../main.dart' show RootNavigatorAccess;
import 'address_screen.dart';
import 'orders_screen.dart';

// ─────────────────────────────────────────────────────────────────────────────
// STEP 1 — Address Selection
// ─────────────────────────────────────────────────────────────────────────────

class CheckoutAddressScreen extends ConsumerWidget {
  const CheckoutAddressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addresses = ref.watch(addressProvider);
    final selected = addresses.where((a) => a.isDefault);
    final Address? defaultAddr = selected.isNotEmpty ? selected.first : null;

    return Scaffold(
      backgroundColor: AppTheme.black,
      appBar: _appBar('Select Address'),
      body: Column(
        children: [
          Expanded(
            child: addresses.isEmpty
                ? _buildEmpty(context)
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    children: [
                      Text('Deliver to',
                          style: GoogleFonts.dmSans(
                              color: AppTheme.grey, fontSize: 13)),
                      const SizedBox(height: 12),
                      ...addresses.map((a) => _AddressTile(address: a)),
                      const SizedBox(height: 12),
                      // Add new address
                      GestureDetector(
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    const AddressFormScreen(existing: null))),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: AppTheme.darkGrey,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppTheme.cardBorder),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.add_circle_outline,
                                  color: AppTheme.white, size: 20),
                              const SizedBox(width: 12),
                              Text('Add New Address',
                                  style: GoogleFonts.dmSans(
                                      color: AppTheme.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
          // Bottom CTA
          _BottomBar(
            label: 'Continue to Order Summary',
            enabled: defaultAddr != null,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => CheckoutSummaryScreen(address: defaultAddr!)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('📍', style: TextStyle(fontSize: 48)),
          const SizedBox(height: 16),
          Text('No address found',
              style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Please add a delivery address first',
              style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const AddressFormScreen(existing: null))),
            child: const Text('Add Address'),
          ),
        ],
      ),
    );
  }
}

// Selectable address tile
class _AddressTile extends ConsumerWidget {
  final Address address;
  const _AddressTile({required this.address});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => ref.read(addressProvider.notifier).setDefault(address.id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.darkGrey,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: address.isDefault ? AppTheme.white : AppTheme.cardBorder,
            width: address.isDefault ? 1.5 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Radio circle
            Container(
              width: 20,
              height: 20,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: address.isDefault ? AppTheme.white : AppTheme.grey,
                    width: 2),
                color: address.isDefault ? AppTheme.white : Colors.transparent,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(address.fullName,
                          style: GoogleFonts.dmSans(
                              color: AppTheme.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(width: 8),
                      if (address.isDefault)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.cartColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('DEFAULT',
                              style: GoogleFonts.dmMono(
                                  color: AppTheme.black,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(address.singleLine,
                      style: GoogleFonts.dmSans(
                          color: AppTheme.grey, fontSize: 12, height: 1.5)),
                  const SizedBox(height: 2),
                  Text(address.phone,
                      style: GoogleFonts.dmSans(
                          color: AppTheme.grey, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 2 — Order Summary
// ─────────────────────────────────────────────────────────────────────────────

class CheckoutSummaryScreen extends ConsumerWidget {
  final Address address;
  const CheckoutSummaryScreen({super.key, required this.address});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final subtotal = ref.watch(cartTotalPriceProvider);
    final shipping = subtotal > 999 ? 0.0 : 99.0;
    final grandTotal = subtotal + shipping;

    return Scaffold(
      backgroundColor: AppTheme.black,
      appBar: _appBar('Order Summary'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              children: [
                // ── Delivery address ──────────────────────────────────
                _SectionHeader('Delivery Address'),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.darkGrey,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.cardBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(address.fullName,
                          style: GoogleFonts.dmSans(
                              color: AppTheme.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text(address.singleLine,
                          style: GoogleFonts.dmSans(
                              color: AppTheme.grey, fontSize: 13, height: 1.5)),
                      const SizedBox(height: 2),
                      Text(address.phone,
                          style: GoogleFonts.dmSans(
                              color: AppTheme.grey, fontSize: 13)),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ── Items ─────────────────────────────────────────────
                _SectionHeader('Items (${cartItems.length})'),
                const SizedBox(height: 10),
                ...cartItems.map((item) => _SummaryItem(cartItem: item)),

                const SizedBox(height: 20),

                // ── Price breakdown ───────────────────────────────────
                _SectionHeader('Price Details'),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.darkGrey,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.cardBorder),
                  ),
                  child: Column(
                    children: [
                      _PriceRow('Subtotal', '₹${subtotal.toStringAsFixed(0)}'),
                      const SizedBox(height: 8),
                      _PriceRow(
                        'Shipping',
                        subtotal > 999 ? 'FREE' : '₹99',
                        valueColor: subtotal > 100
                            ? AppTheme.cartColor
                            : AppTheme.white,
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Divider(color: AppTheme.cardBorder),
                      ),
                      _PriceRow(
                        'Grand Total',
                        '₹${grandTotal.toStringAsFixed(0)}',
                        bold: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _BottomBar(
            label: 'Continue to Payment',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CheckoutPaymentScreen(
                  address: address,
                  grandTotal: grandTotal,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final CartItem cartItem;
  const _SummaryItem({required this.cartItem});

  @override
  Widget build(BuildContext context) {
    final p = cartItem.product;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.darkGrey,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.cardBorder),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 52,
              height: 60,
              child: Image.network(p.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                      color: AppTheme.lightGrey,
                      child: const Icon(Icons.image_not_supported,
                          color: AppTheme.grey, size: 20))),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.name,
                    style: GoogleFonts.dmSans(
                        color: AppTheme.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 3),
                Text('Qty: ${cartItem.quantity}',
                    style:
                        GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 12)),
              ],
            ),
          ),
          Text('₹${(p.price * cartItem.quantity).toStringAsFixed(0)}',
              style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 3 — Payment
// ─────────────────────────────────────────────────────────────────────────────

class CheckoutPaymentScreen extends ConsumerStatefulWidget {
  final Address address;
  final double grandTotal;

  const CheckoutPaymentScreen({
    super.key,
    required this.address,
    required this.grandTotal,
  });

  @override
  ConsumerState<CheckoutPaymentScreen> createState() =>
      _CheckoutPaymentScreenState();
}

class _CheckoutPaymentScreenState extends ConsumerState<CheckoutPaymentScreen> {
  int _selectedMethod = 0; // 0=Card 1=UPI 2=COD
  bool _isPlacing = false;

  final _cardNumCtrl = TextEditingController();
  final _cardExpCtrl = TextEditingController();
  final _cardCvvCtrl = TextEditingController();
  final _upiCtrl = TextEditingController();

  static const _methods = [
    {'icon': Icons.credit_card, 'label': 'Credit / Debit Card'},
    {'icon': Icons.account_balance, 'label': 'UPI'},
    {'icon': Icons.money, 'label': 'Cash on Delivery'},
  ];

  @override
  void dispose() {
    _cardNumCtrl.dispose();
    _cardExpCtrl.dispose();
    _cardCvvCtrl.dispose();
    _upiCtrl.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    setState(() => _isPlacing = true);

    // Simulate payment processing delay
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Get cart items BEFORE any async operation
    final cartItems = ref.read(cartProvider);

    if (cartItems.isEmpty) {
      setState(() => _isPlacing = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Your cart is empty.'),
        backgroundColor: Colors.red,
      ));
      return;
    }

    try {
      await ref.read(ordersProvider.notifier).placeOrder(
            address: widget.address,
            paymentMethod: ['Card', 'UPI', 'COD'][_selectedMethod],
            cartItems: cartItems,
          );

      // Clear cart state locally (backend already cleared DB cart)
      await ref.read(cartProvider.notifier).clearCart();
    } on ApiException catch (e) {
      if (mounted) {
        setState(() => _isPlacing = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(e.message),
          backgroundColor: AppTheme.wishlistColor,
        ));
      }
      return;
    } catch (e) {
      print('[Checkout] placeOrder error: $e');
      // Still proceed to success screen — order may have been placed
      await ref.read(cartProvider.notifier).clearCart();
    }

    if (!mounted) return;

    // Capture switchToHome BEFORE navigating
    void Function()? switchHome;
    context.visitAncestorElements((element) {
      if (element is StatefulElement && element.state is RootNavigatorAccess) {
        final access = element.state as RootNavigatorAccess;
        switchHome = () => access.switchToHome();
        return false;
      }
      return true;
    });

    // Replace entire checkout stack with success screen
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutSuccessScreen(
          onContinueShopping: () => switchHome?.call(),
        ),
      ),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      appBar: _appBar('Payment'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              children: [
                // ── Total reminder ────────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.darkGrey,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.cardBorder),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Amount to Pay',
                          style: GoogleFonts.dmSans(
                              color: AppTheme.grey, fontSize: 14)),
                      Text('₹${widget.grandTotal.toStringAsFixed(0)}',
                          style: GoogleFonts.dmSans(
                              color: AppTheme.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                _SectionHeader('Payment Method'),
                const SizedBox(height: 10),

                // ── Method selector ───────────────────────────────────
                ...List.generate(_methods.length, (i) {
                  final m = _methods[i];
                  return GestureDetector(
                    onTap: () => setState(() => _selectedMethod = i),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: AppTheme.darkGrey,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: _selectedMethod == i
                              ? AppTheme.white
                              : AppTheme.cardBorder,
                          width: _selectedMethod == i ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: _selectedMethod == i
                                      ? AppTheme.white
                                      : AppTheme.grey,
                                  width: 2),
                              color: _selectedMethod == i
                                  ? AppTheme.white
                                  : Colors.transparent,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Icon(m['icon'] as IconData,
                              color: AppTheme.white, size: 20),
                          const SizedBox(width: 12),
                          Text(m['label'] as String,
                              style: GoogleFonts.dmSans(
                                  color: AppTheme.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  );
                }),

                // ── Card fields ───────────────────────────────────────
                if (_selectedMethod == 0) ...[
                  const SizedBox(height: 8),
                  _PayField(
                      ctrl: _cardNumCtrl,
                      label: 'Card Number',
                      hint: '1234 5678 9012 3456',
                      type: TextInputType.number),
                  Row(
                    children: [
                      Expanded(
                        child: _PayField(
                            ctrl: _cardExpCtrl, label: 'Expiry', hint: 'MM/YY'),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _PayField(
                            ctrl: _cardCvvCtrl,
                            label: 'CVV',
                            hint: '•••',
                            obscure: true),
                      ),
                    ],
                  ),
                ],

                // ── UPI field ─────────────────────────────────────────
                if (_selectedMethod == 1) ...[
                  const SizedBox(height: 8),
                  _PayField(
                      ctrl: _upiCtrl, label: 'UPI ID', hint: 'yourname@upi'),
                ],

                // ── COD note ─────────────────────────────────────────
                if (_selectedMethod == 2) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.cartColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: AppTheme.cartColor.withValues(alpha: 0.4)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline,
                            color: AppTheme.cartColor, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Pay with cash when your order is delivered.',
                            style: GoogleFonts.dmSans(
                                color: AppTheme.cartColor, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),

          // ── Place Order button ─────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isPlacing ? null : _placeOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.white,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  disabledBackgroundColor: AppTheme.grey,
                ),
                child: _isPlacing
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2.5, color: AppTheme.black))
                    : Text('Place Order',
                        style: GoogleFonts.dmSans(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.black)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PayField extends StatelessWidget {
  final TextEditingController ctrl;
  final String label, hint;
  final TextInputType type;
  final bool obscure;

  const _PayField({
    required this.ctrl,
    required this.label,
    required this.hint,
    this.type = TextInputType.text,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: GoogleFonts.dmMono(
                  color: AppTheme.grey, fontSize: 11, letterSpacing: 1.5)),
          const SizedBox(height: 6),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.darkGrey,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.cardBorder),
            ),
            child: TextField(
              controller: ctrl,
              keyboardType: type,
              obscureText: obscure,
              style: GoogleFonts.dmSans(color: AppTheme.white, fontSize: 15),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle:
                    GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 15),
                border: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 4 — Success
// ─────────────────────────────────────────────────────────────────────────────

class CheckoutSuccessScreen extends StatelessWidget {
  final VoidCallback? onContinueShopping;

  const CheckoutSuccessScreen({super.key, this.onContinueShopping});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Success icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.cartColor.withValues(alpha: 0.12),
                  border: Border.all(
                      color: AppTheme.cartColor.withValues(alpha: 0.5),
                      width: 2),
                ),
                child: const Center(
                  child: Text('✅', style: TextStyle(fontSize: 52)),
                ),
              ),

              const SizedBox(height: 32),

              Text('Order Placed!',
                  style: GoogleFonts.dmSans(
                      color: AppTheme.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w700)),

              const SizedBox(height: 12),

              Text(
                'Your order has been placed successfully.\nWe\'ll notify you once it\'s shipped.',
                textAlign: TextAlign.center,
                style: GoogleFonts.dmSans(
                    color: AppTheme.grey, fontSize: 14, height: 1.6),
              ),

              const Spacer(),

              // Continue Shopping
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).popUntil((r) => r.isFirst);
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      onContinueShopping?.call();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.white,
                    padding: const EdgeInsets.symmetric(vertical: 17),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Text('Continue Shopping',
                      style: GoogleFonts.dmSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.black)),
                ),
              ),

              const SizedBox(height: 16),

              // View My Orders
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).popUntil((r) => r.isFirst);
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const OrdersScreen()),
                      );
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppTheme.cardBorder),
                    padding: const EdgeInsets.symmetric(vertical: 17),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Text('View My Orders',
                      style: GoogleFonts.dmSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.white)),
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared widgets
// ─────────────────────────────────────────────────────────────────────────────

AppBar _appBar(String title) => AppBar(
      backgroundColor: AppTheme.black,
      elevation: 0,
      iconTheme: const IconThemeData(color: AppTheme.white),
      title: Text(title,
          style: GoogleFonts.dmSans(
              color: AppTheme.white,
              fontSize: 20,
              fontWeight: FontWeight.w700)),
    );

class _SectionHeader extends StatelessWidget {
  final String text;
  const _SectionHeader(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: GoogleFonts.dmSans(
            color: AppTheme.white, fontSize: 15, fontWeight: FontWeight.w700));
  }
}

class _PriceRow extends StatelessWidget {
  final String label, value;
  final Color valueColor;
  final bool bold;

  const _PriceRow(this.label, this.value,
      {this.valueColor = AppTheme.white, this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: GoogleFonts.dmSans(
                color: bold ? AppTheme.white : AppTheme.grey,
                fontSize: bold ? 16 : 14,
                fontWeight: bold ? FontWeight.w700 : FontWeight.w400)),
        Text(value,
            style: GoogleFonts.dmSans(
                color: valueColor,
                fontSize: bold ? 18 : 14,
                fontWeight: bold ? FontWeight.w700 : FontWeight.w400)),
      ],
    );
  }
}

class _BottomBar extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool enabled;

  const _BottomBar({
    required this.label,
    required this.onTap,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      decoration: const BoxDecoration(
        color: AppTheme.darkGrey,
        border: Border(top: BorderSide(color: AppTheme.cardBorder)),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: enabled ? onTap : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.white,
            padding: const EdgeInsets.symmetric(vertical: 17),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            disabledBackgroundColor: AppTheme.grey,
          ),
          child: Text(label,
              style: GoogleFonts.dmSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: enabled ? AppTheme.black : AppTheme.darkGrey)),
        ),
      ),
    );
  }
}
