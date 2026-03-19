import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../riverpod/product_notifier.dart';
import '../core/theme/app_theme.dart';
import '../widgets/swipe_card_stack.dart';
import 'search_screen.dart';

// Label map for section IDs → readable names
const _sectionLabels = {
  'mens': "Men's",
  'womens': "Women's",
  'boys': 'Boys',
  'girls': 'Girls',
  'footwear': 'Footwear',
  'accessories': 'Accessories',
};

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedSection = ref.watch(productProvider).selectedSection;

    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(ref),
            // Active category filter chip
            if (selectedSection != null) _buildFilterChip(ref, selectedSection),
            const SizedBox(height: 8),
            const Expanded(child: _SwipeArea()),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('SWIPE CART',
                  style: GoogleFonts.dmMono(
                      color: AppTheme.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2)),
              Text('Discover your style',
                  style:
                      GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13)),
            ],
          ),
          const Spacer(),
          // Search icon
          Builder(
              builder: (context) => GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SearchScreen()),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: AppTheme.darkGrey,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.cardBorder),
                      ),
                      child: const Icon(Icons.search,
                          color: AppTheme.white, size: 25),
                    ),
                  )),
          const SizedBox(width: 10),
        ],
      ),
    );
  }

  /// Shown when a category is active — displays the label and a clear ✕ button.
  Widget _buildFilterChip(WidgetRef ref, String section) {
    final label = _sectionLabels[section] ?? section;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.white.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: GoogleFonts.dmSans(
                      color: AppTheme.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => ref.read(productProvider.notifier).clearFilter(),
                  child:
                      const Icon(Icons.close, color: AppTheme.grey, size: 14),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'Tap ✕ to see all',
            style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _SwipeArea extends StatelessWidget {
  const _SwipeArea();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: SwipeCardStack(),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String icon;
  final int count;
  const _StatBadge({required this.icon, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.darkGrey,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.cardBorder),
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 4),
          Text('$count',
              style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _Hint extends StatelessWidget {
  final String icon;
  final String label;
  final Color color;
  const _Hint({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(icon,
            style: TextStyle(
                color: color, fontSize: 14, fontWeight: FontWeight.w700)),
        const SizedBox(width: 4),
        Text(label,
            style: GoogleFonts.dmMono(
                color: color.withValues(alpha: 0.8),
                fontSize: 10,
                letterSpacing: 1)),
      ],
    );
  }
}
