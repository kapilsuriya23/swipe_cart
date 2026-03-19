import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_theme.dart';
import '../riverpod/auth_notifier.dart';
import 'orders_screen.dart';
import 'address_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAsync = ref.watch(authProvider);

    return authAsync.when(
      loading: () => const Scaffold(
          backgroundColor: AppTheme.black,
          body:
              Center(child: CircularProgressIndicator(color: AppTheme.white))),
      error: (_, __) => const Scaffold(backgroundColor: AppTheme.black),
      data: (authState) {
        final user = authState.currentUser;
        if (user == null) {
          return const Scaffold(backgroundColor: AppTheme.black);
        }

        return Scaffold(
          backgroundColor: AppTheme.black,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  // ── Header ──────────────────────────────────────────────
                  Row(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AppTheme.cardBorder, width: 2),
                            color: AppTheme.darkGrey),
                        child: Center(
                          child: Text(user.initials,
                              style: GoogleFonts.dmSans(
                                  color: AppTheme.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700)),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.name,
                                style: GoogleFonts.dmSans(
                                    color: AppTheme.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700)),
                            const SizedBox(height: 4),
                            Text(user.email,
                                style: GoogleFonts.dmSans(
                                    color: AppTheme.grey, fontSize: 13),
                                overflow: TextOverflow.ellipsis),
                            const SizedBox(height: 6),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _showEditDialog(context, ref),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: AppTheme.darkGrey,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppTheme.cardBorder)),
                          child: const Icon(Icons.edit_outlined,
                              color: AppTheme.white, size: 18),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  const SizedBox(height: 32),
                  // ── Menu ─────────────────────────────────────────────────
                  _sectionLabel('ACCOUNT'),
                  const SizedBox(height: 12),
                  _MenuItem(
                      icon: Icons.shopping_bag_outlined,
                      label: 'My Orders',
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const OrdersScreen()))),
                  _MenuItem(
                      icon: Icons.location_on_outlined,
                      label: 'Addresses',
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const AddressScreen()))),
                  _MenuItem(
                      icon: Icons.payment_outlined,
                      label: 'Payment Methods',
                      onTap: () => _showComingSoon(context)),
                  const SizedBox(height: 24),
                  _sectionLabel('PREFERENCES'),
                  const SizedBox(height: 12),
                  _MenuItem(
                      icon: Icons.notifications_outlined,
                      label: 'Notifications',
                      onTap: () => _showComingSoon(context)),
                  _MenuItem(
                      icon: Icons.settings_outlined,
                      label: 'Settings',
                      onTap: () => _showComingSoon(context)),
                  _MenuItem(
                      icon: Icons.help_outline,
                      label: 'Help & Support',
                      onTap: () => _showComingSoon(context)),
                  const SizedBox(height: 28),
                  // Logout
                  GestureDetector(
                    onTap: () => _showLogoutDialog(context, ref),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        border: Border.all(
                            color:
                                AppTheme.wishlistColor.withValues(alpha: 0.5)),
                        borderRadius: BorderRadius.circular(14),
                        // ignore: deprecated_member_use
                        color: AppTheme.wishlistColor.withValues(alpha: 0.06),
                      ),
                      alignment: Alignment.center,
                      child: Text('Log Out',
                          style: GoogleFonts.dmSans(
                              color: AppTheme.wishlistColor,
                              fontSize: 15,
                              fontWeight: FontWeight.w600)),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: Text('SWIPE RIGHT v1.0.0',
                        style: GoogleFonts.dmMono(
                            // ignore: deprecated_member_use
                            color: AppTheme.grey.withValues(alpha: 0.5),
                            fontSize: 10,
                            letterSpacing: 2)),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _sectionLabel(String text) => Text(text,
      style: GoogleFonts.dmMono(
          color: AppTheme.grey, fontSize: 11, letterSpacing: 2));

  void _showEditDialog(BuildContext context, WidgetRef ref) {
    final user = ref.read(authProvider).valueOrNull?.currentUser;
    if (user == null) return;

    final nameCtrl = TextEditingController(text: user.name);
    final emailCtrl = TextEditingController(text: user.email);

    showDialog<void>(
      context: context,
      builder: (ctx) => _EditProfileDialog(
        nameCtrl: nameCtrl,
        emailCtrl: emailCtrl,
        onSave: (name, email) => ref
            .read(authProvider.notifier)
            .updateProfile(name: name, email: email),
        onSuccess: () {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('Profile updated!',
                style: GoogleFonts.dmSans(
                    color: AppTheme.black, fontWeight: FontWeight.w700)),
            backgroundColor: AppTheme.cartColor,
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.all(16),
            duration: const Duration(milliseconds: 1400),
          ));
        },
      ),
    ).then((_) {
      nameCtrl.dispose();
      emailCtrl.dispose();
    });
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.darkGrey,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Log Out?',
            style: GoogleFonts.dmSans(
                color: AppTheme.white, fontWeight: FontWeight.w700)),
        content: Text('You will be returned to the sign in screen.',
            style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 14)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel',
                  style: GoogleFonts.dmSans(color: AppTheme.grey))),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await ref.read(authProvider.notifier).logout();
            },
            child: Text('Log Out',
                style: GoogleFonts.dmSans(
                    color: AppTheme.wishlistColor,
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
        content: Text('Coming soon!',
            style: GoogleFonts.dmSans(
                color: AppTheme.black, fontWeight: FontWeight.w700)),
        backgroundColor: AppTheme.white,
        duration: const Duration(milliseconds: 1200),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ));
  }
}

// ── Edit Profile Dialog ───────────────────────────────────────────────────────

class _EditProfileDialog extends StatefulWidget {
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final Future<AuthResult> Function(String name, String email) onSave;
  final VoidCallback onSuccess;

  const _EditProfileDialog({
    required this.nameCtrl,
    required this.emailCtrl,
    required this.onSave,
    required this.onSuccess,
  });

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  String? _error;
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppTheme.darkGrey,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Edit Profile',
          style: GoogleFonts.dmSans(
              color: AppTheme.white, fontWeight: FontWeight.w700)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: AppTheme.wishlistColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  // ignore: deprecated_member_use
                  border: Border.all(
                      color: AppTheme.wishlistColor.withValues(alpha: 0.4)),
                ),
                child: Text(_error!,
                    style: GoogleFonts.dmSans(
                        color: AppTheme.wishlistColor, fontSize: 12)),
              ),
            ),
          _DialogField(
              controller: widget.nameCtrl,
              label: 'Full Name',
              icon: Icons.person_outline),
          const SizedBox(height: 12),
          _DialogField(
              controller: widget.emailCtrl,
              label: 'Email',
              icon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child:
              Text('Cancel', style: GoogleFonts.dmSans(color: AppTheme.grey)),
        ),
        TextButton(
          onPressed: _saving ? null : _save,
          child: _saving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: AppTheme.white))
              : Text('Save',
                  style: GoogleFonts.dmSans(
                      color: AppTheme.white, fontWeight: FontWeight.w700)),
        ),
      ],
    );
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    final result =
        await widget.onSave(widget.nameCtrl.text, widget.emailCtrl.text);
    if (!mounted) return;
    if (result.success) {
      Navigator.pop(context);
      widget.onSuccess();
    } else {
      setState(() {
        _saving = false;
        _error = result.error;
      });
    }
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

// ignore: unused_element
class _StatCard extends StatelessWidget {
  final String label, value, icon;
  const _StatCard(
      {required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
          color: AppTheme.darkGrey,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.cardBorder)),
      child: Column(
        children: [
          Text(icon, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 6),
          Text(value,
              style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700)),
          Text(label,
              style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 11)),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _MenuItem(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
            color: AppTheme.darkGrey, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.white, size: 20),
            const SizedBox(width: 14),
            Expanded(
                child: Text(label,
                    style: GoogleFonts.dmSans(
                        color: AppTheme.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500))),
            const Icon(Icons.arrow_forward_ios, color: AppTheme.grey, size: 14),
          ],
        ),
      ),
    );
  }
}

class _DialogField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final TextInputType? keyboardType;
  const _DialogField(
      {required this.controller,
      required this.label,
      required this.icon,
      this.keyboardType});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: AppTheme.lightGrey,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppTheme.cardBorder)),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: GoogleFonts.dmSans(color: AppTheme.white, fontSize: 14),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 12),
          prefixIcon: Icon(icon, color: AppTheme.grey, size: 18),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
      ),
    );
  }
}
