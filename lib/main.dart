import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'riverpod/auth_notifier.dart';
import 'riverpod/cart_notifier.dart';
import 'riverpod/wishlist_notifier.dart';
import 'screens/home_screen.dart';
import 'screens/category_screen.dart';
import 'screens/wishlist_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/onboarding_screen.dart';
import 'widgets/bottom_navbar.dart';
import 'riverpod/orders_notifier.dart';
import 'riverpod/address_notifier.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  runApp(const ProviderScope(child: SwipeRightApp()));
}

// ─────────────────────────────────────────────────────────────────────────────

class SwipeRightApp extends StatelessWidget {
  const SwipeRightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Swipe Right',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const AuthGate(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
/// AuthGate — watches authProvider and routes between onboarding/login/register and app.
// ─────────────────────────────────────────────────────────────────────────────
enum _AuthScreen { login, register }

class AuthGate extends ConsumerStatefulWidget {
  const AuthGate({super.key});

  @override
  ConsumerState<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends ConsumerState<AuthGate> {
  _AuthScreen _screen = _AuthScreen.login;
  bool _showRegisterSuccess = false;
  String? _lastUserId;
  // Show onboarding whenever the user is not logged in
  bool _showOnboarding = true;

  @override
  Widget build(BuildContext context) {
    final authAsync = ref.watch(authProvider);

    return authAsync.when(
      // Loading SharedPreferences on cold start
      loading: () => const Scaffold(
        backgroundColor: Color(0xFF000000),
        body: Center(
          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
        ),
      ),

      error: (_, __) => _buildLoggedOutScreen(),

      data: (authState) {
        if (authState.isLoggedIn) {
          final userId = authState.currentUser!.id;
          if (_lastUserId != userId) {
            _lastUserId = userId;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              ref.read(cartProvider.notifier).loadForUser(userId);
              ref.read(wishlistProvider.notifier).loadForUser(userId);
              ref.read(ordersProvider.notifier).loadForUser(userId);
              ref.read(addressProvider.notifier).loadForUser(userId);
            });
          }
          return const RootNavigator();
        }

        // Just logged out — clear session data and reset onboarding
        if (_lastUserId != null) {
          _lastUserId = null;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            ref.read(cartProvider.notifier).clearForSession();
            ref.read(wishlistProvider.notifier).clearForSession();
            ref.read(ordersProvider.notifier).clearForSession();
            ref.read(addressProvider.notifier).clearForSession();

            // Show onboarding again on next logout
            setState(() => _showOnboarding = true);
          });
        }

        return _buildLoggedOutScreen();
      },
    );
  }

  Widget _buildLoggedOutScreen() {
    // Show onboarding first, then auth screens
    if (_showOnboarding) {
      return OnboardingScreen(
        key: const ValueKey('onboarding'),
        onDone: () => setState(() => _showOnboarding = false),
      );
    }
    return _buildAuthScreens();
  }

  Widget _buildAuthScreens() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: _screen == _AuthScreen.login
          ? LoginScreen(
              key: const ValueKey('login'),
              showRegistrationSuccess: _showRegisterSuccess,
              onGoToRegister: () => setState(() {
                _screen = _AuthScreen.register;
                _showRegisterSuccess = false;
              }),
            )
          : RegisterScreen(
              key: const ValueKey('register'),
              onGoToLogin: ({bool registrationSuccess = false}) => setState(() {
                _screen = _AuthScreen.login;
                _showRegisterSuccess = registrationSuccess;
              }),
            ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
/// RootNavigator — main app shell with bottom nav.
// ─────────────────────────────────────────────────────────────────────────────
class RootNavigator extends StatefulWidget {
  const RootNavigator({super.key});

  @override
  State<RootNavigator> createState() => _RootNavigatorState();
}

class _RootNavigatorState extends State<RootNavigator>
    implements RootNavigatorAccess {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    CategoryScreen(),
    WishlistScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  /// Called by CategoryScreen after it sets the product filter.
  /// Switches the bottom nav to the Home tab (index 0).
  @override
  void switchToHome() {
    setState(() => _currentIndex = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

// ── Shared interface ──────────────────────────────────────────────────────────
/// Used by CategoryScreen to switch the bottom nav to Home tab.
/// _RootNavigatorState implements this; CategoryScreen finds it via
/// findAncestorStateOfType<RootNavigatorAccess>().
abstract class RootNavigatorAccess {
  void switchToHome();
}
