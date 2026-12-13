import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Abstraction over secure credentials & session persistence.
abstract class TokenStorage {
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<String?> getActiveRole();
  Future<Map<String, dynamic>?> getCachedUser();

  Future<void> saveSession({
    required String accessToken,
    String? refreshToken,
    String? activeRole,
    Map<String, dynamic>? userJson,
  });

  Future<void> saveAccessTokenAndRole({
    required String accessToken,
    required String activeRole,
  });

  Future<void> clearSession();

  Future<ThemeMode> getThemeMode();
  Future<void> setThemeMode(ThemeMode mode);

  Future<String?> getCustomServerUrl();
  Future<void> setCustomServerUrl(String? url);
}

/// Default production storage using [FlutterSecureStorage] for tokens and [SharedPreferences] for UI preferences.
class SecureTokenStorage implements TokenStorage {
  SecureTokenStorage({
    FlutterSecureStorage? secureStorage,
    SharedPreferences? prefs,
  })  : _secureStorage = secureStorage ?? const FlutterSecureStorage(),
        _injectedPrefs = prefs;

  static const _kAccessToken = 'sp_access_token';
  static const _kRefreshToken = 'sp_refresh_token';
  static const _kActiveRole = 'sp_active_role';
  static const _kCachedUser = 'sp_cached_user';
  static const _kThemeMode = 'sp_theme_mode';
  static const _kCustomServerUrl = 'sp_custom_server_url';

  final FlutterSecureStorage _secureStorage;
  SharedPreferences? _injectedPrefs;

  Future<SharedPreferences> get _prefs async =>
      _injectedPrefs ??= await SharedPreferences.getInstance();

  @override
  Future<String?> getAccessToken() => _secureStorage.read(key: _kAccessToken);

  @override
  Future<String?> getRefreshToken() => _secureStorage.read(key: _kRefreshToken);

  @override
  Future<String?> getActiveRole() async =>
      (await _secureStorage.read(key: _kActiveRole)) ??
      (await _prefs).getString(_kActiveRole);

  @override
  Future<Map<String, dynamic>?> getCachedUser() async {
    final raw = (await _prefs).getString(_kCachedUser);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveSession({
    required String accessToken,
    String? refreshToken,
    String? activeRole,
    Map<String, dynamic>? userJson,
  }) async {
    await _secureStorage.write(key: _kAccessToken, value: accessToken);
    if (refreshToken != null) {
      await _secureStorage.write(key: _kRefreshToken, value: refreshToken);
    }
    if (activeRole != null) {
      await _secureStorage.write(key: _kActiveRole, value: activeRole);
      await (await _prefs).setString(_kActiveRole, activeRole);
    }
    if (userJson != null) {
      await (await _prefs).setString(_kCachedUser, jsonEncode(userJson));
    }
  }

  @override
  Future<void> saveAccessTokenAndRole({
    required String accessToken,
    required String activeRole,
  }) async {
    await _secureStorage.write(key: _kAccessToken, value: accessToken);
    await _secureStorage.write(key: _kActiveRole, value: activeRole);
    await (await _prefs).setString(_kActiveRole, activeRole);
  }

  @override
  Future<void> clearSession() async {
    await _secureStorage.delete(key: _kAccessToken);
    await _secureStorage.delete(key: _kRefreshToken);
    await _secureStorage.delete(key: _kActiveRole);
    final prefs = await _prefs;
    await prefs.remove(_kActiveRole);
    await prefs.remove(_kCachedUser);
  }

  @override
  Future<ThemeMode> getThemeMode() async {
    final val = (await _prefs).getString(_kThemeMode);
    switch (val) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  @override
  Future<void> setThemeMode(ThemeMode mode) async {
    await (await _prefs).setString(_kThemeMode, mode.name);
  }

  @override
  Future<String?> getCustomServerUrl() async {
    return (await _prefs).getString(_kCustomServerUrl);
  }

  @override
  Future<void> setCustomServerUrl(String? url) async {
    final prefs = await _prefs;
    if (url == null || url.trim().isEmpty) {
      await prefs.remove(_kCustomServerUrl);
    } else {
      await prefs.setString(_kCustomServerUrl, url.trim());
    }
  }
}

/// In-memory [TokenStorage] suitable for isolated widget and unit tests.
class MemoryTokenStorage implements TokenStorage {
  String? _accessToken;
  String? _refreshToken;
  String? _activeRole;
  Map<String, dynamic>? _cachedUser;
  ThemeMode _themeMode = ThemeMode.system;
  String? _customServerUrl;

  @override
  Future<String?> getAccessToken() async => _accessToken;

  @override
  Future<String?> getRefreshToken() async => _refreshToken;

  @override
  Future<String?> getActiveRole() async => _activeRole;

  @override
  Future<Map<String, dynamic>?> getCachedUser() async => _cachedUser;

  @override
  Future<void> saveSession({
    required String accessToken,
    String? refreshToken,
    String? activeRole,
    Map<String, dynamic>? userJson,
  }) async {
    _accessToken = accessToken;
    if (refreshToken != null) _refreshToken = refreshToken;
    if (activeRole != null) _activeRole = activeRole;
    if (userJson != null) _cachedUser = userJson;
  }

  @override
  Future<void> saveAccessTokenAndRole({
    required String accessToken,
    required String activeRole,
  }) async {
    _accessToken = accessToken;
    _activeRole = activeRole;
  }

  @override
  Future<void> clearSession() async {
    _accessToken = null;
    _refreshToken = null;
    _activeRole = null;
    _cachedUser = null;
  }

  @override
  Future<ThemeMode> getThemeMode() async => _themeMode;

  @override
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
  }

  @override
  Future<String?> getCustomServerUrl() async => _customServerUrl;

  @override
  Future<void> setCustomServerUrl(String? url) async {
    _customServerUrl = url;
  }
}
