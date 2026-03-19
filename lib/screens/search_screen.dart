import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_theme.dart';
import '../data/dummy_products.dart';
import '../models/product_model.dart';
import '../riverpod/cart_notifier.dart';
import '../riverpod/wishlist_notifier.dart';
import 'product_detail_sheet.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _ctrl = TextEditingController();
  final _focus = FocusNode();

  List<Product> _results = [];
  String _query = '';

  @override
  void initState() {
    super.initState();
    // Auto-focus keyboard when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onChanged(String q) {
    final trimmed = q.trim().toLowerCase();
    setState(() {
      _query = trimmed;
      if (trimmed.isEmpty) {
        _results = [];
      } else {
        _results = dummyProducts.where((p) {
          return p.name.toLowerCase().contains(trimmed) ||
              p.brand.toLowerCase().contains(trimmed) ||
              p.category.toLowerCase().contains(trimmed) ||
              p.section.toLowerCase().contains(trimmed);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: Column(
          children: [
            // ── Search bar row ────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  // Back button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.darkGrey,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.cardBorder),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new,
                          color: AppTheme.white, size: 16),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Search field
                  Expanded(
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppTheme.darkGrey,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppTheme.cardBorder),
                      ),
                      child: TextField(
                        controller: _ctrl,
                        focusNode: _focus,
                        onChanged: _onChanged,
                        style: GoogleFonts.dmSans(
                            color: AppTheme.white, fontSize: 15),
                        decoration: InputDecoration(
                          hintText: 'Search by name, brand, category…',
                          hintStyle: GoogleFonts.dmSans(
                              color: AppTheme.grey, fontSize: 14),
                          prefixIcon: const Icon(Icons.search,
                              color: AppTheme.grey, size: 20),
                          suffixIcon: _query.isNotEmpty
                              ? GestureDetector(
                                  onTap: () {
                                    _ctrl.clear();
                                    _onChanged('');
                                  },
                                  child: const Icon(Icons.close,
                                      color: AppTheme.grey, size: 18),
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Body ──────────────────────────────────────────────────
            Expanded(
              child: _query.isEmpty
                  ? _buildEmptyState()
                  : _results.isEmpty
                      ? _buildNoResults()
                      : _buildResults(),
            ),
          ],
        ),
      ),
    );
  }

  // ── Empty (no query yet) ──────────────────────────────────────────────────

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🔍', style: TextStyle(fontSize: 52)),
          const SizedBox(height: 16),
          Text('Search products',
              style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Find by name, brand or category',
              style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13)),
        ],
      ),
    );
  }

  // ── No results ────────────────────────────────────────────────────────────

  Widget _buildNoResults() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('😕', style: TextStyle(fontSize: 52)),
          const SizedBox(height: 16),
          Text('No results for "$_query"',
              style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Try a different name, brand or category',
              style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13)),
        ],
      ),
    );
  }

  // ── Results list ──────────────────────────────────────────────────────────

  Widget _buildResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
          child: Text(
            '${_results.length} result${_results.length == 1 ? '' : 's'}',
            style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            itemCount: _results.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) =>
                _SearchResultCard(product: _results[i], query: _query),
          ),
        ),
      ],
    );
  }
}

// ── Search result card ────────────────────────────────────────────────────────

class _SearchResultCard extends ConsumerWidget {
  final Product product;
  final String query;

  const _SearchResultCard({required this.product, required this.query});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inWishlist =
        ref.watch(wishlistProvider).any((p) => p.id == product.id);
    final inCart =
        ref.watch(cartProvider).any((item) => item.product.id == product.id);

    return GestureDetector(
      onTap: () => ProductDetailSheet.show(context, product),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.darkGrey,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.cardBorder),
        ),
        child: Row(
          children: [
            // ── Thumbnail ───────────────────────────────────────────
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 72,
                height: 84,
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppTheme.lightGrey,
                    child: const Icon(Icons.image_not_supported,
                        color: AppTheme.grey, size: 24),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 14),

            // ── Info ────────────────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Highlighted name
                  _HighlightText(
                      text: product.name,
                      query: query,
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                  const SizedBox(height: 3),
                  // Brand · Category
                  Row(
                    children: [
                      _HighlightText(
                          text: product.brand,
                          query: query,
                          fontSize: 12,
                          color: AppTheme.grey),
                      Text('  ·  ',
                          style: GoogleFonts.dmSans(
                              color: AppTheme.grey, fontSize: 12)),
                      _HighlightText(
                          text: product.category,
                          query: query,
                          fontSize: 12,
                          color: AppTheme.grey),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('\$${product.price.toStringAsFixed(2)}',
                      style: GoogleFonts.dmSans(
                          color: AppTheme.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700)),
                ],
              ),
            ),

            // ── Actions ─────────────────────────────────────────────
            Column(
              children: [
                // Wishlist
                GestureDetector(
                  onTap: () async {
                    if (inWishlist) {
                      await ref
                          .read(wishlistProvider.notifier)
                          .removeFromWishlist(product);
                    } else {
                      await ref
                          .read(wishlistProvider.notifier)
                          .addToWishlist(product);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.lightGrey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      inWishlist ? Icons.favorite : Icons.favorite_border,
                      color:
                          inWishlist ? AppTheme.wishlistColor : AppTheme.white,
                      size: 18,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // Cart
                GestureDetector(
                  onTap: () async {
                    await ref.read(cartProvider.notifier).addToCart(product);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context)
                        ..clearSnackBars()
                        ..showSnackBar(SnackBar(
                          content: Text('🛒  Added to Cart',
                              style: const TextStyle(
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
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: inCart
                          ? AppTheme.cartColor.withValues(alpha: 0.15)
                          : AppTheme.white,
                      borderRadius: BorderRadius.circular(10),
                      border:
                          inCart ? Border.all(color: AppTheme.cartColor) : null,
                    ),
                    child: Icon(
                      inCart ? Icons.shopping_bag : Icons.shopping_bag_outlined,
                      color: inCart ? AppTheme.cartColor : AppTheme.black,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Highlight matched text ────────────────────────────────────────────────────

class _HighlightText extends StatelessWidget {
  final String text;
  final String query;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;

  const _HighlightText({
    required this.text,
    required this.query,
    required this.fontSize,
    this.fontWeight = FontWeight.w400,
    this.color = AppTheme.white,
  });

  @override
  Widget build(BuildContext context) {
    if (query.isEmpty) {
      return Text(text,
          style: GoogleFonts.dmSans(
              color: color, fontSize: fontSize, fontWeight: fontWeight));
    }

    final lower = text.toLowerCase();
    final qLower = query.toLowerCase();
    final idx = lower.indexOf(qLower);

    // No match — plain text
    if (idx == -1) {
      return Text(text,
          style: GoogleFonts.dmSans(
              color: color, fontSize: fontSize, fontWeight: fontWeight));
    }

    // Split into before / match / after and highlight the match
    final before = text.substring(0, idx);
    final match = text.substring(idx, idx + query.length);
    final after = text.substring(idx + query.length);

    return RichText(
      text: TextSpan(
        style: GoogleFonts.dmSans(
            color: color, fontSize: fontSize, fontWeight: fontWeight),
        children: [
          TextSpan(text: before),
          TextSpan(
            text: match,
            style: GoogleFonts.dmSans(
              color: AppTheme.white,
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              backgroundColor: AppTheme.white.withValues(alpha: 0.15),
            ),
          ),
          TextSpan(text: after),
        ],
      ),
      overflow: TextOverflow.ellipsis,
    );
  }
}
