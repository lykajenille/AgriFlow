import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user.dart';
import 'api_services.dart';

class AuthService {
  static const _userKey = 'auth_user';
  static const _tokenKey = 'auth_token';

  Future<User?> login(String username, String password) async {
    try {
      var response = await ApiService.login(username, password);

      final userJson = response['data']?['user'] ?? response['user'];
      final token = response['data']?['token'] ?? response['token'];

      if (response['success'] == true && userJson != null) {
        final user = User.fromJson(Map<String, dynamic>.from(userJson));
        await saveSession(user, token?.toString());
        return user;
      }

      return null;
    } catch (_) {
      return null;
    }
  }

  static Future<void> saveSession(User user, String? token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
    if (token != null && token.isNotEmpty) {
      await prefs.setString(_tokenKey, token);
    }
  }

  static Future<User?> getSavedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final rawUser = prefs.getString(_userKey);
    if (rawUser == null || rawUser.isEmpty) return null;

    try {
      final decoded = jsonDecode(rawUser);
      if (decoded is Map<String, dynamic>) {
        return User.fromJson(decoded);
      }
      if (decoded is Map) {
        return User.fromJson(Map<String, dynamic>.from(decoded));
      }
    } catch (_) {
      await clearSession();
    }

    return null;
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    await prefs.remove(_tokenKey);
  }
}
