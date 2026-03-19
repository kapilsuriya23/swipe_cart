import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_theme.dart';
import '../riverpod/auth_notifier.dart';

class LoginScreen extends ConsumerStatefulWidget {
  final bool showRegistrationSuccess;
  final VoidCallback? onGoToRegister;

  const LoginScreen({
    super.key,
    this.showRegistrationSuccess = false,
    this.onGoToRegister,
  });

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    if (widget.showRegistrationSuccess) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('✅  Account created! Please sign in.',
              style: GoogleFonts.dmSans(
                  color: AppTheme.black, fontWeight: FontWeight.w700)),
          backgroundColor: AppTheme.cartColor,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16),
        ));
      });
    }
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() {
      _errorMessage = null;
      _isLoading = true;
    });

    final result = await ref.read(authProvider.notifier).login(
          email: _emailCtrl.text,
          password: _passCtrl.text,
        );

    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _errorMessage = result.success ? null : result.error;
    });
    // On success authProvider state changes → AuthGate rebuilds → RootNavigator shown
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              _buildBranding(),
              const SizedBox(height: 52),
              _buildFields(),
              const SizedBox(height: 12),
              if (_errorMessage != null) _buildError(),
              const SizedBox(height: 24),
              _buildLoginButton(),
              const SizedBox(height: 32),
              _buildDivider(),
              const SizedBox(height: 32),
              _buildRegisterLink(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBranding() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('SWIPE RIGHT',
              style: GoogleFonts.dmMono(
                  color: AppTheme.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 3)),
          const SizedBox(height: 8),
          Text('Welcome back.\nSign in to continue.',
              style: GoogleFonts.dmSans(
                  color: AppTheme.grey, fontSize: 16, height: 1.5)),
        ],
      );

  Widget _buildFields() => Column(
        children: [
          _AuthField(
            controller: _emailCtrl,
            label: 'Email',
            hint: 'you@example.com',
            icon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          _AuthField(
            controller: _passCtrl,
            label: 'Password',
            hint: '••••••••',
            icon: Icons.lock_outline,
            obscure: _obscurePassword,
            suffixIcon: IconButton(
              icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  color: AppTheme.grey,
                  size: 20),
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
        ],
      );

  Widget _buildError() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.wishlistColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
          border:
              Border.all(color: AppTheme.wishlistColor.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            const Icon(Icons.error_outline,
                color: AppTheme.wishlistColor, size: 16),
            const SizedBox(width: 8),
            Expanded(
                child: Text(_errorMessage!,
                    style: GoogleFonts.dmSans(
                        color: AppTheme.wishlistColor, fontSize: 13))),
          ],
        ),
      );

  Widget _buildLoginButton() => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _isLoading ? null : _login,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.white,
            foregroundColor: AppTheme.black,
            padding: const EdgeInsets.symmetric(vertical: 17),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            disabledBackgroundColor: AppTheme.grey,
          ),
          child: _isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: AppTheme.black))
              : Text('Sign In',
                  style: GoogleFonts.dmSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.black)),
        ),
      );

  Widget _buildDivider() => Row(
        children: [
          const Expanded(
              child: Divider(color: AppTheme.cardBorder, thickness: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text('or',
                style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13)),
          ),
          const Expanded(
              child: Divider(color: AppTheme.cardBorder, thickness: 1)),
        ],
      );

  Widget _buildRegisterLink() => Center(
        child: GestureDetector(
          onTap: widget.onGoToRegister,
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.dmSans(fontSize: 14),
              children: const [
                TextSpan(
                    text: "Don't have an account? ",
                    style: TextStyle(color: AppTheme.grey)),
                TextSpan(
                    text: 'Sign Up',
                    style: TextStyle(
                        color: AppTheme.white, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ),
      );
}

// ── Reusable auth text field ──────────────────────────────────────────────────

class _AuthField extends StatelessWidget {
  final TextEditingController controller;
  final String label, hint;
  final IconData icon;
  final bool obscure;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;

  const _AuthField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.keyboardType,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: GoogleFonts.dmMono(
                color: AppTheme.grey, fontSize: 12, letterSpacing: 1.5)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.darkGrey,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.cardBorder),
          ),
          child: TextField(
            controller: controller,
            obscureText: obscure,
            keyboardType: keyboardType,
            style: GoogleFonts.dmSans(color: AppTheme.white, fontSize: 15),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.dmSans(
                  color: AppTheme.grey.withOpacity(0.5), fontSize: 15),
              prefixIcon: Icon(icon, color: AppTheme.grey, size: 20),
              suffixIcon: suffixIcon,
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }
}
