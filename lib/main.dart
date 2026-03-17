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

  // Create AuthProvider and restore any saved session BEFORE runApp,
  // so the initial screen is correct with no flicker.
  final authProvider = AuthProvider();
  await authProvider.tryAutoLogin();

  runApp(SwipeRightApp(authProvider: authProvider));
}

class SwipeRightApp extends StatelessWidget {
  final AuthProvider authProvider;
  const SwipeRightApp({super.key, required this.authProvider});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Reuse the already-initialised AuthProvider
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
      ],
      child: MaterialApp(
        title: 'Swipe Right',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        // No named routes — all auth navigation is handled inside AuthGate
        home: const AuthGate(),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
/// Single routing widget that owns ALL screen transitions.
///
/// It watches [AuthProvider] and [_AuthScreen] enum to decide what to show.
/// Nothing uses Navigator.push for auth — swapping happens here.
///
/// States:
///   isLoggedIn = true               → RootNavigator  (main app)
///   isLoggedIn = false, show login  → LoginScreen
///   isLoggedIn = false, show reg    → RegisterScreen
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

  void _goToRegister() {
    setState(() {
      _authScreen = _AuthScreen.register;
      _showRegisterSuccess = false;
    });
  }

  void _goToLogin({bool registrationSuccess = false}) {
    setState(() {
      _authScreen = _AuthScreen.login;
      _showRegisterSuccess = registrationSuccess;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = context.watch<AuthProvider>().isLoggedIn;

    // Logged in → show main app immediately
    if (isLoggedIn) {
      return const RootNavigator();
    }

    // Not logged in → show login or register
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
