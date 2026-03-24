import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class ApiClient {
  // ── Change this to your backend URL ───────────────────────────────────────
  // Android emulator  → http://10.0.2.2:5000/api
  // Physical device   → http://YOUR_PC_IP:5000/api  (run ipconfig to find it)
  // Production        → https://your-app.up.railway.app/api
  static const String baseUrl = 'http://192.168.1.134:5000/api';

  static const String _tokenKey = 'sr_jwt_token';

  // ── Token storage ─────────────────────────────────────────────────────────

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  // ── Headers ───────────────────────────────────────────────────────────────

  static Future<Map<String, String>> _headers({bool auth = false}) async {
    final headers = <String, String>{'Content-Type': 'application/json'};
    if (auth) {
      final token = await getToken();
      if (token != null) headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  // ── Response handler ──────────────────────────────────────────────────────

  static Map<String, dynamic> _handle(http.Response res) {
    try {
      final body = jsonDecode(res.body);
      if (res.statusCode >= 200 && res.statusCode < 300) {
        return body as Map<String, dynamic>;
      }
      final message = (body is Map ? body['message'] : null) as String? ??
          'Server error (${res.statusCode})';
      throw ApiException(message, statusCode: res.statusCode);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw ApiException(
        'Unexpected response from server (${res.statusCode})',
        statusCode: res.statusCode,
      );
    }
  }

  // ── Error wrapper ─────────────────────────────────────────────────────────

  static Never _networkError(Object e) {
    if (e is SocketException) {
      throw ApiException(
        'Cannot connect to server. Make sure the backend is running and '
        'the IP address in api_client.dart is correct.',
      );
    }
    if (e is HttpException) {
      throw ApiException('Network error: ${e.message}');
    }
    if (e is FormatException) {
      throw ApiException('Invalid response format from server.');
    }
    throw ApiException('Network error: $e');
  }

  // ── HTTP methods ──────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> get(
    String path, {
    bool auth = true,
    Map<String, String>? query,
  }) async {
    try {
      var uri = Uri.parse('$baseUrl$path');
      if (query != null) uri = uri.replace(queryParameters: query);
      final res = await http
          .get(uri, headers: await _headers(auth: auth))
          .timeout(const Duration(seconds: 15));
      return _handle(res);
    } on ApiException {
      rethrow;
    } catch (e) {
      _networkError(e);
    }
  }

  static Future<Map<String, dynamic>> post(
    String path,
    Map<String, dynamic> body, {
    bool auth = true,
  }) async {
    try {
      final res = await http
          .post(
            Uri.parse('$baseUrl$path'),
            headers: await _headers(auth: auth),
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 15));
      return _handle(res);
    } on ApiException {
      rethrow;
    } catch (e) {
      _networkError(e);
    }
  }

  static Future<Map<String, dynamic>> put(
    String path,
    Map<String, dynamic> body, {
    bool auth = true,
  }) async {
    try {
      final res = await http
          .put(
            Uri.parse('$baseUrl$path'),
            headers: await _headers(auth: auth),
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 15));
      return _handle(res);
    } on ApiException {
      rethrow;
    } catch (e) {
      _networkError(e);
    }
  }

  static Future<Map<String, dynamic>> patch(
    String path, {
    Map<String, dynamic>? body,
    bool auth = true,
  }) async {
    try {
      final res = await http
          .patch(
            Uri.parse('$baseUrl$path'),
            headers: await _headers(auth: auth),
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(const Duration(seconds: 15));
      return _handle(res);
    } on ApiException {
      rethrow;
    } catch (e) {
      _networkError(e);
    }
  }

  static Future<Map<String, dynamic>> delete(
    String path, {
    bool auth = true,
  }) async {
    try {
      final res = await http
          .delete(
            Uri.parse('$baseUrl$path'),
            headers: await _headers(auth: auth),
          )
          .timeout(const Duration(seconds: 15));
      return _handle(res);
    } on ApiException {
      rethrow;
    } catch (e) {
      _networkError(e);
    }
  }
}
