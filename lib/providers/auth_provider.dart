import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthResult {
  final bool success;
  final String? error;
  const AuthResult.ok()
      : success = true,
        error = null;
  const AuthResult.fail(this.error) : success = false;
}

/// Manages authentication with SharedPreferences persistence.
///
/// Flow:
///   App start → tryAutoLogin() → restores session if saved
///   Register  → saves user to prefs, does NOT log in
///   Login     → sets _currentUser + saves session to prefs → AuthGate → Home
///   Logout    → clears _currentUser + clears session from prefs → AuthGate → Login
class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isInitializing = true; // true while reading SharedPreferences on boot

  // Keys used in SharedPreferences
  static const _kUsers = 'sr_users'; // JSON list of all registered users
  static const _kSession = 'sr_session_id'; // ID of the logged-in user

  // ── Getters ──────────────────────────────────────────────────────────────

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isInitializing => _isInitializing;

  // ── Boot: restore session ─────────────────────────────────────────────────

  /// Called once from main() before runApp. Restores a previous login session.
  Future<void> tryAutoLogin() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final sessionId = prefs.getString(_kSession);
      if (sessionId != null) {
        final users = _loadUsersFromPrefs(prefs);
        final match = users.where((u) => u.id == sessionId);
        if (match.isNotEmpty) {
          _currentUser = match.first;
        }
      }
    } catch (_) {
      // If prefs fail, just stay logged out
    }
    _isInitializing = false;
    notifyListeners();
  }

  // ── Register ──────────────────────────────────────────────────────────────
  // Saves the user to SharedPreferences but does NOT log them in.
  // Caller navigates to LoginScreen after success.

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final nameErr = _validateName(name);
    if (nameErr != null) return AuthResult.fail(nameErr);

    final emailErr = _validateEmail(email);
    if (emailErr != null) return AuthResult.fail(emailErr);

    final passErr = _validatePassword(password);
    if (passErr != null) return AuthResult.fail(passErr);

    final prefs = await SharedPreferences.getInstance();
    final users = _loadUsersFromPrefs(prefs);

    final exists =
        users.any((u) => u.email.toLowerCase() == email.trim().toLowerCase());
    if (exists) {
      return const AuthResult.fail(
          'An account with this email already exists.');
    }

    final newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name.trim(),
      email: email.trim().toLowerCase(),
      password: password,
      createdAt: DateTime.now(),
    );

    users.add(newUser);
    await _saveUsersToPrefs(prefs, users);
    // ✅ Do NOT set _currentUser — user must sign in manually
    return const AuthResult.ok();
  }

  // ── Login ─────────────────────────────────────────────────────────────────
  // Sets _currentUser + saves session id → notifyListeners() → AuthGate → Home

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    if (email.trim().isEmpty) {
      return const AuthResult.fail('Please enter your email.');
    }
    if (password.isEmpty) {
      return const AuthResult.fail('Please enter your password.');
    }

    final prefs = await SharedPreferences.getInstance();
    final users = _loadUsersFromPrefs(prefs);

    final matches = users.where(
      (u) => u.email == email.trim().toLowerCase() && u.password == password,
    );

    if (matches.isEmpty) {
      return const AuthResult.fail('Incorrect email or password.');
    }

    _currentUser = matches.first;
    await prefs.setString(_kSession, _currentUser!.id); // persist session
    notifyListeners(); // → AuthGate rebuilds → RootNavigator shown
    return const AuthResult.ok();
  }

  // ── Logout ────────────────────────────────────────────────────────────────

  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kSession); // clear persisted session
    notifyListeners(); // → AuthGate rebuilds → LoginScreen shown
  }

  // ── Update profile ────────────────────────────────────────────────────────

  Future<AuthResult> updateProfile({
    required String name,
    required String email,
  }) async {
    if (_currentUser == null) return const AuthResult.fail('Not logged in.');

    final nameErr = _validateName(name);
    if (nameErr != null) return AuthResult.fail(nameErr);

    final emailErr = _validateEmail(email);
    if (emailErr != null) return AuthResult.fail(emailErr);

    final prefs = await SharedPreferences.getInstance();
    final users = _loadUsersFromPrefs(prefs);

    final conflict = users.any((u) =>
        u.id != _currentUser!.id &&
        u.email.toLowerCase() == email.trim().toLowerCase());
    if (conflict) {
      return const AuthResult.fail('That email is already in use.');
    }

    final updated = _currentUser!.copyWith(
      name: name.trim(),
      email: email.trim().toLowerCase(),
    );

    final idx = users.indexWhere((u) => u.id == _currentUser!.id);
    if (idx != -1) users[idx] = updated;
    await _saveUsersToPrefs(prefs, users);

    _currentUser = updated;
    notifyListeners();
    return const AuthResult.ok();
  }

  // ── SharedPreferences helpers ─────────────────────────────────────────────

  List<UserModel> _loadUsersFromPrefs(SharedPreferences prefs) {
    final raw = prefs.getString(_kUsers);
    if (raw == null) return [];
    try {
      final List<dynamic> list = jsonDecode(raw);
      return list
          .map((e) => UserModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _saveUsersToPrefs(
      SharedPreferences prefs, List<UserModel> users) async {
    final encoded = jsonEncode(users.map((u) => u.toJson()).toList());
    await prefs.setString(_kUsers, encoded);
  }

  // ── Validators ────────────────────────────────────────────────────────────

  String? _validateName(String name) {
    if (name.trim().isEmpty) return 'Name cannot be empty.';
    if (name.trim().length < 2) return 'Name must be at least 2 characters.';
    return null;
  }

  String? _validateEmail(String email) {
    if (email.trim().isEmpty) return 'Email cannot be empty.';
    final regex = RegExp(r'^[\w\.\-]+@[\w\-]+\.\w{2,}$');
    if (!regex.hasMatch(email.trim())) return 'Enter a valid email address.';
    return null;
  }

  String? _validatePassword(String password) {
    if (password.isEmpty) return 'Password cannot be empty.';
    if (password.length < 6) return 'Password must be at least 6 characters.';
    return null;
  }
}
