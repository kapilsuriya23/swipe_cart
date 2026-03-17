import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/wishlist_provider.dart';
import 'screens/home_screen.dart';
import 'screens/wishlist_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'widgets/bottom_navbar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/onboarding_screen.dart';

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

  // Initialise providers before runApp so we can await async operations
  final authProvider = AuthProvider();
  final cartProvider = CartProvider();
  final wishlistProvider = WishlistProvider();

  // Restore previous session
  await authProvider.tryAutoLogin();

  // If a session was restored, load that user's cart & wishlist immediately
  if (authProvider.isLoggedIn) {
    final userId = authProvider.currentUser!.id;
    await Future.wait([
      cartProvider.loadForUser(userId),
      wishlistProvider.loadForUser(userId),
    ]);
  }

  runApp(SwipeRightApp(
    authProvider: authProvider,
    cartProvider: cartProvider,
    wishlistProvider: wishlistProvider,
  ));
}

class SwipeRightApp extends StatelessWidget {
  final AuthProvider authProvider;
  final CartProvider cartProvider;
  final WishlistProvider wishlistProvider;

  const SwipeRightApp({
    super.key,
    required this.authProvider,
    required this.cartProvider,
    required this.wishlistProvider,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider.value(value: cartProvider),
        ChangeNotifierProvider.value(value: wishlistProvider),
      ],
      child: MaterialApp(
        title: 'Swipe Right App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: const AppEntry(),
      ),
    );
  }
}

class AppEntry extends StatelessWidget {
  const AppEntry({super.key});

  Future<bool> _checkOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('seenOnboarding') ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _checkOnboarding(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final seenOnboarding = snapshot.data!;

        if (!seenOnboarding) {
          return const OnboardingScreen();
        }

        return const AuthGate();
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
/// AuthGate — watches login state and swaps between auth screens and app.
/// Also handles loading/clearing cart & wishlist data on login/logout.
// ─────────────────────────────────────────────────────────────────────────────
enum _AuthScreen { login, register }

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  _AuthScreen _authScreen = _AuthScreen.login;
  bool _showRegisterSuccess = false;

  // Track previous login state to detect transitions
  bool _wasLoggedIn = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final auth = context.read<AuthProvider>();
    final isLoggedIn = auth.isLoggedIn;

    // Detected a login transition → load user data
    if (isLoggedIn && !_wasLoggedIn) {
      _onUserLoggedIn(auth.currentUser!.id);
    }

    // Detected a logout transition → clear session data
    if (!isLoggedIn && _wasLoggedIn) {
      _onUserLoggedOut();
    }

    _wasLoggedIn = isLoggedIn;
  }

  Future<void> _onUserLoggedIn(String userId) async {
    await Future.wait([
      context.read<CartProvider>().loadForUser(userId),
      context.read<WishlistProvider>().loadForUser(userId),
    ]);
  }

  void _onUserLoggedOut() {
    context.read<CartProvider>().clearForSession();
    context.read<WishlistProvider>().clearForSession();
  }

  void _goToRegister() => setState(() {
        _authScreen = _AuthScreen.register;
        _showRegisterSuccess = false;
      });

  void _goToLogin({bool registrationSuccess = false}) => setState(() {
        _authScreen = _AuthScreen.login;
        _showRegisterSuccess = registrationSuccess;
      });

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = context.watch<AuthProvider>().isLoggedIn;

    if (isLoggedIn) return const RootNavigator();

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: _authScreen == _AuthScreen.login
          ? LoginScreen(
              key: const ValueKey('login'),
              showRegistrationSuccess: _showRegisterSuccess,
              onGoToRegister: _goToRegister,
            )
          : RegisterScreen(
              key: const ValueKey('register'),
              onGoToLogin: _goToLogin,
            ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
/// Main app shell — only shown when logged in.
// ─────────────────────────────────────────────────────────────────────────────
class RootNavigator extends StatefulWidget {
  const RootNavigator({super.key});

  @override
  State<RootNavigator> createState() => _RootNavigatorState();
}

class _RootNavigatorState extends State<RootNavigator> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    WishlistScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
