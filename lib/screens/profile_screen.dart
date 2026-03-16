import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_theme.dart';
import '../providers/cart_provider.dart';
import '../providers/wishlist_provider.dart';

/// Profile screen – minimal user profile.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              _buildProfileHeader(),
              const SizedBox(height: 32),
              _buildStatsRow(context),
              const SizedBox(height: 32),
              _buildMenuSection(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Row(
      children: [
        // Avatar
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.cardBorder, width: 2),
            gradient: const LinearGradient(
              colors: [AppTheme.lightGrey, AppTheme.darkGrey],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(
            child: Text('AJ', style: TextStyle(color: AppTheme.white, fontSize: 26, fontWeight: FontWeight.w700)),
          ),
        ),
        const SizedBox(width: 20),
        // User info
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Alex Jordan',
              style: GoogleFonts.dmSans(
                color: AppTheme.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'alex.jordan@email.com',
              style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.darkGrey,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.cardBorder),
              ),
              child: Text(
                'Premium Member',
                style: GoogleFonts.dmMono(
                  color: AppTheme.grey,
                  fontSize: 10,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatsRow(BuildContext context) {
    final cartCount = context.watch<CartProvider>().itemCount;
    final wishCount = context.watch<WishlistProvider>().count;

    return Row(
      children: [
        Expanded(child: _StatCard(label: 'Wishlist', value: '$wishCount', icon: '❤️')),
        const SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'In Cart', value: '$cartCount', icon: '🛒')),
        const SizedBox(width: 12),
        const Expanded(child: _StatCard(label: 'Orders', value: '12', icon: '📦')),
      ],
    );
  }

  Widget _buildMenuSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ACCOUNT',
          style: GoogleFonts.dmMono(
            color: AppTheme.grey,
            fontSize: 11,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 12),
        _MenuItem(icon: Icons.shopping_bag_outlined, label: 'My Orders', onTap: () => _showComingSoon(context)),
        _MenuItem(icon: Icons.location_on_outlined, label: 'Addresses', onTap: () => _showComingSoon(context)),
        _MenuItem(icon: Icons.payment_outlined, label: 'Payment Methods', onTap: () => _showComingSoon(context)),
        const SizedBox(height: 24),
        Text(
          'PREFERENCES',
          style: GoogleFonts.dmMono(
            color: AppTheme.grey,
            fontSize: 11,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 12),
        _MenuItem(icon: Icons.notifications_outlined, label: 'Notifications', onTap: () => _showComingSoon(context)),
        _MenuItem(icon: Icons.settings_outlined, label: 'Settings', onTap: () => _showComingSoon(context)),
        _MenuItem(icon: Icons.help_outline, label: 'Help & Support', onTap: () => _showComingSoon(context)),
        const SizedBox(height: 24),
        // Logout
        GestureDetector(
          onTap: () => _showLogoutDialog(context),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.cardBorder),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              'Log Out',
              style: GoogleFonts.dmSans(
                color: AppTheme.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Center(
          child: Text(
            'SWIPE RIGHT v1.0.0',
            style: GoogleFonts.dmMono(
              color: AppTheme.grey.withOpacity(0.5),
              fontSize: 10,
              letterSpacing: 2,
            ),
          ),
        ),
      ],
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('Coming soon!',
              style: GoogleFonts.dmSans(color: AppTheme.black, fontWeight: FontWeight.w700)),
          backgroundColor: AppTheme.white,
          duration: const Duration(milliseconds: 1200),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16),
        ),
      );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.darkGrey,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Log Out?',
            style: GoogleFonts.dmSans(color: AppTheme.white, fontWeight: FontWeight.w700)),
        content: Text('Are you sure you want to log out?',
            style: GoogleFonts.dmSans(color: AppTheme.grey)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel', style: GoogleFonts.dmSans(color: AppTheme.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Log Out', style: GoogleFonts.dmSans(color: AppTheme.white)),
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String icon;
  const _StatCard({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: AppTheme.darkGrey,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.cardBorder),
      ),
      child: Column(
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.dmSans(
              color: AppTheme.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _MenuItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppTheme.darkGrey,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.white, size: 20),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: AppTheme.grey, size: 14),
          ],
        ),
      ),
    );
  }
}
