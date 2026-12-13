import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Environment configuration for backend REST and Socket.IO connectivity.
class AppEnv {
  AppEnv._();

  static const String _definedApiBaseUrl = String.fromEnvironment('API_BASE_URL');
  static const String _definedSocketUrl = String.fromEnvironment('SOCKET_URL');

  static String? _runtimeHostOverride;
  static Future<String>? _resolvingFuture;

  static bool get hasCompileTimeOverride => _definedApiBaseUrl.isNotEmpty;

  static String get activeHost => _runtimeHostOverride ?? defaultHost;

  static void setRuntimeHost(String? rawHostOrUrl) {
    if (rawHostOrUrl == null || rawHostOrUrl.trim().isEmpty) {
      _runtimeHostOverride = null;
      return;
    }
    var cleaned = rawHostOrUrl.trim().replaceAll(RegExp(r'/+$'), '');
    if (cleaned.endsWith('/api/v1')) {
      cleaned = cleaned.substring(0, cleaned.length - '/api/v1'.length);
    }
    _runtimeHostOverride = cleaned;
  }

  /// Default host uses `127.0.0.1:5000` for Web/Desktop, and probes `127.0.0.1` (ADB reverse)
  /// vs `10.0.2.2` (Android Emulator) on Android.
  static String get defaultHost {
    if (kIsWeb) return 'http://localhost:5000';
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        // Prefer 10.0.2.2 synchronously as legacy fallback until resolveReachableHost() finishes,
        // unless runtime override was resolved to 127.0.0.1 or a LAN IP.
        return 'http://10.0.2.2:5000';
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      case TargetPlatform.fuchsia:
        return 'http://localhost:5000';
    }
  }

  static String get apiBaseUrl =>
      _definedApiBaseUrl.isNotEmpty ? _definedApiBaseUrl : '$activeHost/api/v1';

  static String get socketBaseUrl =>
      _definedSocketUrl.isNotEmpty ? _definedSocketUrl : activeHost;

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 25);
  static const Duration sendTimeout = Duration(seconds: 25);

  /// Probes reachable backend hosts on Android (ADB-reversed `127.0.0.1:5000`,
  /// emulator `10.0.2.2:5000`, or user-saved custom LAN URL) and caches the working host.
  static Future<String> resolveReachableHost({String? savedCustomUrl}) async {
    if (_definedApiBaseUrl.isNotEmpty) return apiBaseUrl;

    if (savedCustomUrl != null && savedCustomUrl.trim().isNotEmpty) {
      setRuntimeHost(savedCustomUrl);
      if (await _probeHealth(activeHost)) {
        return activeHost;
      }
    }

    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return activeHost;
    }

    if (_resolvingFuture != null) return _resolvingFuture!;

    final future = () async {
      final candidates = <String>{
        ?_runtimeHostOverride,
        'http://127.0.0.1:5000',
        'http://10.0.2.2:5000',
      }.toList();

      for (final candidate in candidates) {
        if (await _probeHealth(candidate)) {
          _runtimeHostOverride = candidate;
          return candidate;
        }
      }
      return activeHost;
    }();

    _resolvingFuture = future;
    try {
      return await future;
    } finally {
      _resolvingFuture = null;
    }
  }

  static Future<bool> _probeHealth(String host) async {
    try {
      final probe = Dio(
        BaseOptions(
          baseUrl: '$host/api/v1',
          connectTimeout: const Duration(milliseconds: 1600),
          receiveTimeout: const Duration(milliseconds: 1600),
        ),
      );
      final res = await probe.get<Map<String, dynamic>>('/health');
      return res.statusCode == 200 && res.data?['success'] == true;
    } catch (_) {
      return false;
    }
  }
}
