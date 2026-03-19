import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme/app_theme.dart';

/// Shown once on first app launch. Saves a flag to SharedPreferences so it
/// is never shown again. On finish it calls [onDone] — the AppRouter in
/// main.dart replaces this with AuthGate.
class OnboardingScreen extends StatefulWidget {
  /// Called when the user taps "Start Shopping" or "Skip".
  final VoidCallback onDone;

  const OnboardingScreen({super.key, required this.onDone});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  static const _pages = [
    _OnboardPage(
      gesture: '←  →',
      title: 'Swipe to Wishlist',
      desc: 'Swipe left or right on any card\nto save it to your wishlist.',
      accentColor: Color.fromARGB(255, 255, 255, 255),
    ),
    _OnboardPage(
      gesture: '↑',
      title: 'Swipe Up to Cart',
      desc: 'Swipe up on a product\nto add it straight to your cart.',
      accentColor: Color.fromARGB(255, 255, 255, 255),
    ),
    _OnboardPage(
      gesture: '↓',
      title: 'Swipe Down to Refresh',
      desc: 'Swipe down to load\na fresh set of products.',
      accentColor: AppTheme.white,
    ),
    _OnboardPage(
      gesture: '👆',
      title: 'Long Press for Details',
      desc:
          'Hold any product card to see\nfull details, images & colours.\nSwipe down the popup to see other Products.',
      accentColor: Color.fromARGB(255, 255, 255, 255),
    ),
  ];

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('sr_seen_onboarding', true);
    widget.onDone();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[_currentPage];
    final isLast = _currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: AppTheme.black,
      body: SafeArea(
        child: Column(
          children: [
            // ── Skip ──────────────────────────────────────────────────────
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: _finish,
                child: Text('Skip',
                    style:
                        GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 14)),
              ),
            ),

            // ── Page content ──────────────────────────────────────────────
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (_, i) => _PageContent(page: _pages[i]),
              ),
            ),

            // ── Dot indicators ────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == i ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == i ? page.accentColor : AppTheme.grey,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),

            // ── Next / Start button ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: page.accentColor,
                    foregroundColor: AppTheme.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () {
                    if (isLast) {
                      _finish();
                    } else {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Text(
                    isLast ? 'Start Shopping' : 'Next',
                    style: GoogleFonts.dmSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.black),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ── Data model ────────────────────────────────────────────────────────────────

class _OnboardPage {
  final String gesture;
  final String title;
  final String desc;
  final Color accentColor;

  const _OnboardPage({
    required this.gesture,
    required this.title,
    required this.desc,
    required this.accentColor,
  });
}

// ── Page content widget ───────────────────────────────────────────────────────

class _PageContent extends StatelessWidget {
  final _OnboardPage page;
  const _PageContent({required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Big gesture symbol
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: page.accentColor, width: 2),
              color: page.accentColor.withValues(alpha: 0.08),
            ),
            alignment: Alignment.center,
            child: Text(
              page.gesture,
              style: TextStyle(
                  color: page.accentColor,
                  fontSize: 36,
                  fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 48),
          Text(
            page.title,
            style: GoogleFonts.dmSans(
                color: AppTheme.white,
                fontSize: 26,
                fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            page.desc,
            style: GoogleFonts.dmSans(
                color: AppTheme.grey, fontSize: 16, height: 1.6),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
