import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../riverpod/wishlist_notifier.dart';
import '../core/theme/app_theme.dart';
import '../widgets/wishlist_item_card.dart';

class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlist = ref.watch(wishlistProvider);

    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context, ref, wishlist.length),
            Expanded(
              child: wishlist.isEmpty
                  ? _buildEmptyState()
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.62,
                      ),
                      itemCount: wishlist.length,
                      itemBuilder: (_, i) =>
                          WishlistItemCard(product: wishlist[i]),
                    ),
            ),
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
              Text('Wishlist',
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
              child: Text('Clear all',
                  style: GoogleFonts.dmSans(
                      color: AppTheme.grey,
                      fontSize: 13,
                      decoration: TextDecoration.underline)),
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
          const Text('❤️', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          Text('Your wishlist is empty',
              style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Swipe right or left on products you love',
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
              await ref.read(wishlistProvider.notifier).clearWishlist();
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: Text('Clear',
                style: GoogleFonts.dmSans(color: AppTheme.wishlistColor)),
          ),
        ],
      ),
    );
  }
}
