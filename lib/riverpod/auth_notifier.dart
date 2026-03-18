import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

// ── Result type ───────────────────────────────────────────────────────────────

class AuthResult {
  final bool success;
  final String? error;
  const AuthResult.ok()
      : success = true,
        error = null;
  const AuthResult.fail(this.error) : success = false;
}

// ── State ─────────────────────────────────────────────────────────────────────

class AuthState {
  final UserModel? currentUser;
  final bool isInitializing;

  const AuthState({this.currentUser, this.isInitializing = true});

  bool get isLoggedIn => currentUser != null;

  AuthState copyWith({
    UserModel? currentUser,
    bool? isInitializing,
    bool clearUser = false,
  }) {
    return AuthState(
      currentUser: clearUser ? null : (currentUser ?? this.currentUser),
      isInitializing: isInitializing ?? this.isInitializing,
    );
  }
}

// ── Notifier ──────────────────────────────────────────────────────────────────

class AuthNotifier extends AsyncNotifier<AuthState> {
  static const _kUsers = 'sr_users';
  static const _kSession = 'sr_session_id';

  @override
  Future<AuthState> build() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final sessionId = prefs.getString(_kSession);
      if (sessionId != null) {
        final users = _loadUsers(prefs);
        final match = users.where((u) => u.id == sessionId);
        if (match.isNotEmpty) {
          return AuthState(currentUser: match.first, isInitializing: false);
        }
      }
    } catch (_) {}
    return const AuthState(isInitializing: false);
  }

  // ── Register ─────────────────────────────────────────────────────────────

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
    final users = _loadUsers(prefs);

    if (users.any((u) => u.email.toLowerCase() == email.trim().toLowerCase())) {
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
    await _saveUsers(prefs, users);
    return const AuthResult.ok();
  }

  // ── Login ─────────────────────────────────────────────────────────────────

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
    final users = _loadUsers(prefs);
    final matches = users.where(
      (u) => u.email == email.trim().toLowerCase() && u.password == password,
    );

    if (matches.isEmpty) {
      return const AuthResult.fail('Incorrect email or password.');
    }

    final user = matches.first;
    await prefs.setString(_kSession, user.id);
    state = AsyncData(AuthState(currentUser: user, isInitializing: false));
    return const AuthResult.ok();
  }

  // ── Logout ────────────────────────────────────────────────────────────────

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kSession);
    state = const AsyncData(AuthState(isInitializing: false));
  }

  // ── Update profile ────────────────────────────────────────────────────────

  Future<AuthResult> updateProfile({
    required String name,
    required String email,
  }) async {
    final current = state.valueOrNull?.currentUser;
    if (current == null) return const AuthResult.fail('Not logged in.');

    final nameErr = _validateName(name);
    if (nameErr != null) return AuthResult.fail(nameErr);
    final emailErr = _validateEmail(email);
    if (emailErr != null) return AuthResult.fail(emailErr);

    final prefs = await SharedPreferences.getInstance();
    final users = _loadUsers(prefs);

    if (users.any((u) =>
        u.id != current.id &&
        u.email.toLowerCase() == email.trim().toLowerCase())) {
      return const AuthResult.fail('That email is already in use.');
    }

    final updated = current.copyWith(
      name: name.trim(),
      email: email.trim().toLowerCase(),
    );
    final idx = users.indexWhere((u) => u.id == current.id);
    if (idx != -1) users[idx] = updated;
    await _saveUsers(prefs, users);

    state = AsyncData(AuthState(currentUser: updated, isInitializing: false));
    return const AuthResult.ok();
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  List<UserModel> _loadUsers(SharedPreferences prefs) {
    final raw = prefs.getString(_kUsers);
    if (raw == null) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => UserModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _saveUsers(
      SharedPreferences prefs, List<UserModel> users) async {
    await prefs.setString(
        _kUsers, jsonEncode(users.map((u) => u.toJson()).toList()));
  }

  String? _validateName(String n) {
    if (n.trim().isEmpty) return 'Name cannot be empty.';
    if (n.trim().length < 2) return 'Name must be at least 2 characters.';
    return null;
  }

  String? _validateEmail(String e) {
    if (e.trim().isEmpty) return 'Email cannot be empty.';
    if (!RegExp(r'^[\w\.\-]+@[\w\-]+\.\w{2,}$').hasMatch(e.trim())) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  String? _validatePassword(String p) {
    if (p.isEmpty) return 'Password cannot be empty.';
    if (p.length < 6) return 'Password must be at least 6 characters.';
    return null;
  }
}

// ── Provider ──────────────────────────────────────────────────────────────────

final authProvider =
    AsyncNotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
