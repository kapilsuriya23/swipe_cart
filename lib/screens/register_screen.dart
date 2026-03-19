import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_theme.dart';
import '../riverpod/auth_notifier.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  final void Function({bool registrationSuccess})? onGoToLogin;

  const RegisterScreen({super.key, this.onGoToLogin});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    setState(() => _errorMessage = null);

    if (_passCtrl.text != _confirmCtrl.text) {
      setState(() => _errorMessage = 'Passwords do not match.');
      return;
    }

    setState(() => _isLoading = true);

    final result = await ref.read(authProvider.notifier).register(
          name: _nameCtrl.text,
          email: _emailCtrl.text,
          password: _passCtrl.text,
        );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (result.success) {
      widget.onGoToLogin?.call(registrationSuccess: true);
    } else {
      setState(() => _errorMessage = result.error);
    }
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
              const SizedBox(height: 20),
              _buildBackButton(),
              const SizedBox(height: 32),
              _buildBranding(),
              const SizedBox(height: 40),
              _buildFields(),
              const SizedBox(height: 12),
              if (_errorMessage != null) _buildError(),
              const SizedBox(height: 24),
              _buildRegisterButton(),
              const SizedBox(height: 32),
              _buildLoginLink(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton() => GestureDetector(
        onTap: () => widget.onGoToLogin?.call(registrationSuccess: false),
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
      );

  Widget _buildBranding() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('CREATE ACCOUNT',
              style: GoogleFonts.dmMono(
                  color: AppTheme.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2)),
          const SizedBox(height: 8),
          Text('Join Swipe Right and discover\nyour perfect style.',
              style: GoogleFonts.dmSans(
                  color: AppTheme.grey, fontSize: 15, height: 1.5)),
        ],
      );

  Widget _buildFields() => Column(
        children: [
          _AuthField(
              controller: _nameCtrl,
              label: 'Full Name',
              hint: 'Alex Jordan',
              icon: Icons.person_outline,
              keyboardType: TextInputType.name),
          const SizedBox(height: 16),
          _AuthField(
              controller: _emailCtrl,
              label: 'Email',
              hint: 'you@example.com',
              icon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress),
          const SizedBox(height: 16),
          _AuthField(
              controller: _passCtrl,
              label: 'Password',
              hint: 'Min. 6 characters',
              icon: Icons.lock_outline,
              obscure: _obscurePass,
              suffixIcon: IconButton(
                icon: Icon(
                    _obscurePass ? Icons.visibility_off : Icons.visibility,
                    color: AppTheme.grey,
                    size: 20),
                onPressed: () => setState(() => _obscurePass = !_obscurePass),
              )),
          const SizedBox(height: 16),
          _AuthField(
              controller: _confirmCtrl,
              label: 'Confirm Password',
              hint: 'Repeat your password',
              icon: Icons.lock_outline,
              obscure: _obscureConfirm,
              suffixIcon: IconButton(
                icon: Icon(
                    _obscureConfirm ? Icons.visibility_off : Icons.visibility,
                    color: AppTheme.grey,
                    size: 20),
                onPressed: () =>
                    setState(() => _obscureConfirm = !_obscureConfirm),
              )),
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

  Widget _buildRegisterButton() => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _isLoading ? null : _register,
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
              : Text('Create Account',
                  style: GoogleFonts.dmSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.black)),
        ),
      );

  Widget _buildLoginLink() => Center(
        child: GestureDetector(
          onTap: () => widget.onGoToLogin?.call(registrationSuccess: false),
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.dmSans(fontSize: 14),
              children: const [
                TextSpan(
                    text: 'Already have an account? ',
                    style: TextStyle(color: AppTheme.grey)),
                TextSpan(
                    text: 'Sign In',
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
              color: AppTheme.grey,
              fontSize: 11,
              letterSpacing: 1.5,
            )),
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
