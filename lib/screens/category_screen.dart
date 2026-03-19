import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_theme.dart';
import '../riverpod/product_notifier.dart';
import '../main.dart' show RootNavigatorAccess;

// ── Category data ─────────────────────────────────────────────────────────────

class _Category {
  final String id;
  final String label;
  final String emoji;
  final String subtitle;

  const _Category({
    required this.id,
    required this.label,
    required this.emoji,
    required this.subtitle,
  });
}

const _categories = [
  _Category(
      id: 'all', label: 'All', emoji: '🛍️', subtitle: 'Browse all products'),
  _Category(
      id: 'mens',
      label: "Men's",
      emoji: '👔',
      subtitle: 'Shirts, trousers, jackets & more'),
  _Category(
      id: 'womens',
      label: "Women's",
      emoji: '👗',
      subtitle: 'Dresses, tops, knitwear & more'),
  _Category(
      id: 'boys',
      label: 'Boys',
      emoji: '👦',
      subtitle: 'Tees, shorts, sets & more'),
  _Category(
      id: 'girls',
      label: 'Girls',
      emoji: '👧',
      subtitle: 'Dresses, skirts, hoodies & more'),
  _Category(
      id: 'footwear',
      label: 'Footwear',
      emoji: '👟',
      subtitle: 'Sneakers, boots, sandals & more'),
  _Category(
      id: 'accessories',
      label: 'Accessories',
      emoji: '👜',
      subtitle: 'Bags, watches, belts & more'),
];

// ── Screen ────────────────────────────────────────────────────────────────────

class CategoryScreen extends ConsumerWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ───────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Shop by Category',
                    style: GoogleFonts.dmSans(
                      color: AppTheme.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tap a category to explore',
                    style:
                        GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── Category buttons ─────────────────────────────────────────
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return _CategoryButton(
                    category: _categories[index],
                    onTap: () {
                      final cat = _categories[index];
                      if (cat.id == 'all') {
                        ref.read(productProvider.notifier).clearFilter();
                      } else {
                        ref
                            .read(productProvider.notifier)
                            .filterBySection(cat.id);
                      }
                      _navigateToHome(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToHome(BuildContext context) {
    context.visitAncestorElements((element) {
      if (element is StatefulElement && element.state is RootNavigatorAccess) {
        (element.state as RootNavigatorAccess).switchToHome();
        return false; // stop walking
      }
      return true; // continue walking up
    });
  }
}

// ── Category button ───────────────────────────────────────────────────────────

class _CategoryButton extends StatelessWidget {
  final _Category category;
  final VoidCallback onTap;

  const _CategoryButton({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 88,
        decoration: BoxDecoration(
          color: AppTheme.darkGrey,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppTheme.cardBorder, width: 1),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            // Emoji circle
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppTheme.lightGrey,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.cardBorder),
              ),
              alignment: Alignment.center,
              child: Text(
                category.emoji,
                style: const TextStyle(fontSize: 26),
              ),
            ),
            const SizedBox(width: 16),
            // Label + subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    category.label,
                    style: GoogleFonts.dmSans(
                      color: AppTheme.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    category.subtitle,
                    style:
                        GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // Arrow
            const Icon(Icons.arrow_forward_ios, color: AppTheme.grey, size: 16),
          ],
        ),
      ),
    );
  }
}
