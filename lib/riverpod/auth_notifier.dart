import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api_client.dart';
import '../models/user_model.dart';

class AuthResult {
  final bool success;
  final String? error;

  const AuthResult._({required this.success, this.error});

  factory AuthResult.ok() => const AuthResult._(success: true);
  factory AuthResult.fail(String? msg) =>
      AuthResult._(success: false, error: msg);
}

class AuthState {
  final UserModel? currentUser;
  final bool isInitializing;

  const AuthState({this.currentUser, this.isInitializing = true});

  bool get isLoggedIn => currentUser != null;
}

class AuthNotifier extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    final token = await ApiClient.getToken();
    if (token != null) {
      try {
        final data = await ApiClient.get('/auth/me');
        final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);
        return AuthState(currentUser: user, isInitializing: false);
      } catch (e) {
        print('[AuthNotifier] Session restore failed: $e');
        await ApiClient.clearToken();
      }
    }
    return const AuthState(isInitializing: false);
  }

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    if (name.trim().length < 2) {
      return AuthResult.fail('Name must be at least 2 characters.');
    }
    if (password.length < 6) {
      return AuthResult.fail('Password must be at least 6 characters.');
    }
    try {
      await ApiClient.post(
        '/auth/register',
        {'name': name.trim(), 'email': email.trim(), 'password': password},
        auth: false,
      );
      return AuthResult.ok();
    } on ApiException catch (e) {
      return AuthResult.fail(e.message);
    } catch (e) {
      print('[AuthNotifier] register error: $e');
      return AuthResult.fail('Registration failed. Please try again.');
    }
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    if (email.trim().isEmpty)
      return AuthResult.fail('Please enter your email.');
    if (password.isEmpty) return AuthResult.fail('Please enter your password.');

    try {
      final data = await ApiClient.post(
        '/auth/login',
        {'email': email.trim(), 'password': password},
        auth: false,
      );
      if (data['token'] != null) {
        await ApiClient.saveToken(data['token'] as String);
      }
      final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);
      state = AsyncData(AuthState(currentUser: user, isInitializing: false));
      return AuthResult.ok();
    } on ApiException catch (e) {
      return AuthResult.fail(e.message);
    } catch (e) {
      print('[AuthNotifier] login error: $e');
      return AuthResult.fail('Login failed. Please try again.');
    }
  }

  Future<void> logout() async {
    await ApiClient.clearToken();
    state = const AsyncData(AuthState(isInitializing: false));
  }

  Future<AuthResult> updateProfile({
    required String name,
    required String email,
  }) async {
    try {
      final data = await ApiClient.put(
        '/auth/me',
        {'name': name.trim(), 'email': email.trim()},
      );
      final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);
      state = AsyncData(AuthState(currentUser: user, isInitializing: false));
      return AuthResult.ok();
    } on ApiException catch (e) {
      return AuthResult.fail(e.message);
    } catch (e) {
      print('[AuthNotifier] updateProfile error: $e');
      return AuthResult.fail('Update failed. Please try again.');
    }
  }
}

final authProvider =
    AsyncNotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
