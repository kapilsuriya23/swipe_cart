import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/wishlist_provider.dart';
import '../core/theme/app_theme.dart';
import '../widgets/wishlist_item_card.dart';

/// Wishlist screen – shows all products swiped right.
class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            Expanded(child: _buildContent(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final count = context.watch<WishlistProvider>().count;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Wishlist',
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

  Widget _buildContent(BuildContext context) {
    return Consumer<WishlistProvider>(
      builder: (context, wishlist, _) {
        if (wishlist.wishlist.isEmpty) {
          return _buildEmptyState();
        }
        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.62,
          ),
          itemCount: wishlist.wishlist.length,
          itemBuilder: (context, index) {
            return WishlistItemCard(product: wishlist.wishlist[index]);
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('❤️', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          Text(
            'Your wishlist is empty',
            style: GoogleFonts.dmSans(
              color: AppTheme.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Swipe right or up on products you love',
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
        title: Text('Clear Wishlist?',
            style: GoogleFonts.dmSans(
                color: AppTheme.white, fontWeight: FontWeight.w700)),
        content: Text('Remove all items from your wishlist?',
            style: GoogleFonts.dmSans(color: AppTheme.grey)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                Text('Cancel', style: GoogleFonts.dmSans(color: AppTheme.grey)),
          ),
          TextButton(
            onPressed: () async {
              await context.read<WishlistProvider>().clearWishlist();
              Navigator.pop(ctx);
            },
            child: Text('Clear',
                style: GoogleFonts.dmSans(color: AppTheme.wishlistColor)),
          ),
        ],
      ),
    );
  }
}
