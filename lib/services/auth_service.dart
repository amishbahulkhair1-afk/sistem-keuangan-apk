import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthService extends ChangeNotifier {
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'auth_user';
  static const String _baseUrlKey = 'api_base_url';

  // Production server url (dapat dioverride dengan --dart-define=API_BASE_URL=...)
  static const String _envBaseUrl = String.fromEnvironment('API_BASE_URL');
  static const String defaultBaseUrl = 'https://backend-donasi.annuqayahlatee.id';

  static String get resolvedDefaultBaseUrl {
    if (_envBaseUrl.isNotEmpty) {
      return _envBaseUrl.trim().replaceAll(RegExp(r'/+$'), '');
    }
    if (kIsWeb) {
      final host = Uri.base.host;
      if (host == 'localhost' || host == '127.0.0.1') {
        return 'http://$host:8000';
      }
    }
    return defaultBaseUrl;
  }

  String _baseUrl = resolvedDefaultBaseUrl;
  String? _token;
  UserModel? _currentUser;
  bool _isLoading = true;

  String get baseUrl => _baseUrl;
  String? get token => _token;
  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _token != null && _currentUser != null;
  bool get isLoading => _isLoading;

  AuthService() {
    init();
  }

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final savedUrl = prefs.getString(_baseUrlKey);

    // Validasi URL tersimpan: pertahankan URL custom (termasuk localhost / 10.0.2.2 untuk testing lokal)
    // selama formatnya http/https yang valid dan bukan URL lama backend_donasi.
    if (savedUrl != null &&
        savedUrl.startsWith('http') &&
        !savedUrl.contains('backend_donasi')) {
      var normalized = savedUrl.trim().replaceAll(RegExp(r'/+$'), '');
      if (normalized.endsWith('/api')) {
        normalized = normalized.substring(0, normalized.length - 4);
      } else if (normalized.endsWith('/health')) {
        normalized = normalized.substring(0, normalized.length - 7);
      }
      _baseUrl = normalized.replaceAll(RegExp(r'/+$'), '');
    } else {
      _baseUrl = resolvedDefaultBaseUrl;
      await prefs.setString(_baseUrlKey, _baseUrl);
    }

    _token = prefs.getString(_tokenKey);

    final userJson = prefs.getString(_userKey);
    if (userJson != null) {
      try {
        _currentUser = UserModel.fromJson(jsonDecode(userJson));
      } catch (e) {
        _currentUser = null;
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> setBaseUrl(String newUrl) async {
    var cleaned = newUrl.trim().replaceAll(RegExp(r'/+$'), '');
    if (cleaned.endsWith('/api')) {
      cleaned = cleaned.substring(0, cleaned.length - 4);
    } else if (cleaned.endsWith('/health')) {
      cleaned = cleaned.substring(0, cleaned.length - 7);
    }
    cleaned = cleaned.replaceAll(RegExp(r'/+$'), '');
    final changed = cleaned != _baseUrl;
    _baseUrl = cleaned;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_baseUrlKey, _baseUrl);

    // Jika server backend diganti (mis. dari produksi ke lokal atau sebaliknya),
    // bersihkan token lama agar pengguna login ulang ke server tujuan dengan token yang valid.
    if (changed && _token != null) {
      _token = null;
      _currentUser = null;
      await prefs.remove(_tokenKey);
      await prefs.remove(_userKey);
    }
    notifyListeners();
  }

  Future<void> saveSession(String token, UserModel user) async {
    _token = token;
    _currentUser = user;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    await prefs.setString(_userKey, jsonEncode(user.toJson()));

    notifyListeners();
  }

  Future<void> logout() async {
    _token = null;
    _currentUser = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userKey);

    notifyListeners();
  }
}
