import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../config/app_env.dart';
import '../errors/app_exception.dart';
import '../models/api_envelope.dart';
import 'api_paths.dart';
import 'token_storage.dart';

/// Production HTTP client built on [Dio] with single-flight JWT refresh,
/// idempotent GET retry, multipart document upload, binary download, and unified error mapping.
class ApiClient {
  ApiClient({
    required TokenStorage tokenStorage,
    String? baseUrl,
    Dio? dio,
    void Function()? onSessionExpired,
  })  : _tokenStorage = tokenStorage,
        _onSessionExpired = onSessionExpired,
        _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseUrl ?? AppEnv.apiBaseUrl,
                connectTimeout: AppEnv.connectTimeout,
                receiveTimeout: AppEnv.receiveTimeout,
                sendTimeout: AppEnv.sendTimeout,
                headers: const {
                  'Content-Type': 'application/json',
                  'Accept': 'application/json',
                },
              ),
            ) {
    _dio.interceptors.add(_AuthAndRetryInterceptor(
      dio: _dio,
      tokenStorage: _tokenStorage,
      refreshFn: _refreshTokensSingleFlight,
    ));
  }

  final Dio _dio;
  final TokenStorage _tokenStorage;
  final void Function()? _onSessionExpired;

  Completer<String?>? _refreshCompleter;

  Dio get rawDio => _dio;

  Future<String?> _refreshTokensSingleFlight() async {
    if (_refreshCompleter != null) {
      return _refreshCompleter!.future;
    }

    final completer = Completer<String?>();
    _refreshCompleter = completer;

    try {
      final refreshToken = await _tokenStorage.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        await _tokenStorage.clearSession();
        _onSessionExpired?.call();
        completer.complete(null);
        return null;
      }

      final activeRole = await _tokenStorage.getActiveRole();
      // Use a clean Dio instance without auth interceptors to avoid refresh recursion.
      final refreshDio = Dio(BaseOptions(
        baseUrl: _dio.options.baseUrl,
        connectTimeout: AppEnv.connectTimeout,
        receiveTimeout: AppEnv.receiveTimeout,
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ));

      final res = await refreshDio.post<Map<String, dynamic>>(
        ApiPaths.authRefresh,
        data: {
          'refreshToken': refreshToken,
          if (activeRole != null && activeRole.isNotEmpty) 'activeRole': activeRole,
        },
      );

      final body = res.data;
      if (body == null || body['success'] != true || body['data'] is! Map<String, dynamic>) {
        await _tokenStorage.clearSession();
        _onSessionExpired?.call();
        completer.complete(null);
        return null;
      }

      final data = body['data'] as Map<String, dynamic>;
      final tokens = data['tokens'] as Map<String, dynamic>?;
      final user = data['user'] as Map<String, dynamic>?;
      final newAccess = tokens?['accessToken']?.toString();
      final newRefresh = tokens?['refreshToken']?.toString();
      final newActiveRole = user?['activeRole']?.toString() ?? activeRole;

      if (newAccess == null || newAccess.isEmpty) {
        await _tokenStorage.clearSession();
        _onSessionExpired?.call();
        completer.complete(null);
        return null;
      }

      await _tokenStorage.saveSession(
        accessToken: newAccess,
        refreshToken: newRefresh,
        activeRole: newActiveRole,
        userJson: user,
      );

      completer.complete(newAccess);
      return newAccess;
    } catch (_) {
      await _tokenStorage.clearSession();
      _onSessionExpired?.call();
      completer.complete(null);
      return null;
    } finally {
      _refreshCompleter = null;
    }
  }

  Future<ApiEnvelope<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required T Function(Object? raw) parser,
  }) async {
    try {
      final response = await _dio.get<dynamic>(path, queryParameters: queryParameters);
      return _decodeEnvelope(response.data, parser);
    } on DioException catch (e) {
      throw mapDioError(e);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const UnexpectedResponseException();
    }
  }

  Future<ApiEnvelope<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    required T Function(Object? raw) parser,
  }) async {
    try {
      final response = await _dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _decodeEnvelope(response.data, parser);
    } on DioException catch (e) {
      throw mapDioError(e);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const UnexpectedResponseException();
    }
  }

  Future<ApiEnvelope<T>> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    required T Function(Object? raw) parser,
  }) async {
    try {
      final response = await _dio.put<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _decodeEnvelope(response.data, parser);
    } on DioException catch (e) {
      throw mapDioError(e);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const UnexpectedResponseException();
    }
  }

  Future<ApiEnvelope<T>> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    required T Function(Object? raw) parser,
  }) async {
    try {
      final response = await _dio.patch<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _decodeEnvelope(response.data, parser);
    } on DioException catch (e) {
      throw mapDioError(e);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const UnexpectedResponseException();
    }
  }

  Future<ApiEnvelope<T>> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    required T Function(Object? raw) parser,
  }) async {
    try {
      final response = await _dio.delete<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _decodeEnvelope(response.data, parser);
    } on DioException catch (e) {
      throw mapDioError(e);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const UnexpectedResponseException();
    }
  }

  Future<ApiEnvelope<T>> uploadMultipart<T>(
    String path, {
    required FormData formData,
    String method = 'POST',
    required T Function(Object? raw) parser,
  }) async {
    try {
      final response = await _dio.request<dynamic>(
        path,
        data: formData,
        options: Options(
          method: method,
          contentType: 'multipart/form-data',
        ),
      );
      return _decodeEnvelope(response.data, parser);
    } on DioException catch (e) {
      throw mapDioError(e);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const UnexpectedResponseException();
    }
  }

  Future<({Uint8List bytes, String contentType, String? filename})> downloadBinary(
    String path,
  ) async {
    try {
      final response = await _dio.get<List<int>>(
        path,
        options: Options(responseType: ResponseType.bytes),
      );
      final bytes = Uint8List.fromList(response.data ?? const <int>[]);
      final contentType =
          response.headers.value('content-type') ?? 'application/octet-stream';
      final disp = response.headers.value('content-disposition');
      String? filename;
      if (disp != null) {
        final match = RegExp(r'filename="?([^";]+)"?').firstMatch(disp);
        filename = match?.group(1);
      }
      return (bytes: bytes, contentType: contentType, filename: filename);
    } on DioException catch (e) {
      throw mapDioError(e);
    } catch (_) {
      throw const UnexpectedResponseException('Unable to download document binary.');
    }
  }

  ApiEnvelope<T> _decodeEnvelope<T>(
    dynamic raw,
    T Function(Object? data) parser,
  ) {
    if (raw is! Map<String, dynamic>) {
      throw const UnexpectedResponseException();
    }
    return ApiEnvelope.fromJson(raw, parser);
  }

  static AppException mapDioError(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException();
      case DioExceptionType.connectionError:
        return const NetworkException();
      case DioExceptionType.cancel:
        return const BadRequestException('Request was cancelled.', code: 'CANCELLED');
      case DioExceptionType.badCertificate:
        return const NetworkException('Secure SSL connection could not be verified.');
      case DioExceptionType.unknown:
        if (err.error is AppException) return err.error as AppException;
        return const NetworkException();
      case DioExceptionType.badResponse:
        final status = err.response?.statusCode ?? 500;
        final body = err.response?.data;
        String message = 'Request failed with status $status.';
        dynamic data;
        if (body is Map<String, dynamic>) {
          if (body['message'] != null && body['message'].toString().trim().isNotEmpty) {
            message = body['message'].toString();
          }
          data = body['data'];
        }

        switch (status) {
          case 400:
            return BadRequestException(message);
          case 401:
            final code = data is Map<String, dynamic> ? data['code']?.toString() : null;
            if (code == 'TOKEN_EXPIRED') {
              return SessionExpiredException(message);
            }
            return UnauthorizedException(message, code);
          case 403:
            return ForbiddenException(message);
          case 404:
            return NotFoundException(message);
          case 409:
            return ConflictException(message);
          case 422:
            final issues = <ValidationIssue>[];
            if (data is List) {
              for (final item in data) {
                if (item is Map<String, dynamic>) {
                  issues.add(ValidationIssue.fromJson(item));
                }
              }
            }
            return ValidationException(message, issues: issues);
          default:
            if (status >= 500) {
              return ServerException(message, status);
            }
            return BadRequestException(message);
        }
      default:
        return const TimeoutException();
    }
  }
}

class _AuthAndRetryInterceptor extends Interceptor {
  _AuthAndRetryInterceptor({
    required Dio dio,
    required TokenStorage tokenStorage,
    required Future<String?> Function() refreshFn,
  })  : _dio = dio,
        _tokenStorage = tokenStorage,
        _refreshFn = refreshFn;

  final Dio _dio;
  final TokenStorage _tokenStorage;
  final Future<String?> Function() _refreshFn;

  static const _retriedAuthKey = '_sp_retried_auth';
  static const _retriedHostKey = '_sp_retried_host';
  static const _retryCountKey = '_sp_retry_count';

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!AppEnv.hasCompileTimeOverride) {
      options.baseUrl = AppEnv.apiBaseUrl;
    }
    final token = await _tokenStorage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final status = err.response?.statusCode;

    // 1. Handle 401 with single-flight refresh token exchange (skip auth/refresh & otp endpoints)
    final isPublicAuthPath = options.path.contains(ApiPaths.otpRequest) ||
        options.path.contains(ApiPaths.otpVerify) ||
        options.path.contains(ApiPaths.authRefresh);

    if (status == 401 &&
        !isPublicAuthPath &&
        options.extra[_retriedAuthKey] != true) {
      options.extra[_retriedAuthKey] = true;
      final newToken = await _refreshFn();
      if (newToken != null && newToken.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $newToken';
        try {
          final cloned = await _dio.fetch<dynamic>(options);
          return handler.resolve(cloned);
        } on DioException catch (retryErr) {
          return handler.next(retryErr);
        }
      }
    }

    // 2. On Android, if initial connection failed/timed out, probe ADB reverse (127.0.0.1) vs 10.0.2.2
    final isTransient = err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionError;

    if (isTransient &&
        !AppEnv.hasCompileTimeOverride &&
        options.extra[_retriedHostKey] != true) {
      options.extra[_retriedHostKey] = true;
      final savedUrl = await _tokenStorage.getCustomServerUrl();
      await AppEnv.resolveReachableHost(savedCustomUrl: savedUrl);
      if (options.baseUrl != AppEnv.apiBaseUrl) {
        options.baseUrl = AppEnv.apiBaseUrl;
        _dio.options.baseUrl = AppEnv.apiBaseUrl;
        try {
          final cloned = await _dio.fetch<dynamic>(options);
          return handler.resolve(cloned);
        } on DioException catch (retryErr) {
          return handler.next(retryErr);
        }
      }
    }

    // 3. Retry transient network/timeout errors for idempotent GET calls (up to 2 attempts)
    final retryCount = (options.extra[_retryCountKey] as int?) ?? 0;

    if (options.method.toUpperCase() == 'GET' && isTransient && retryCount < 2) {
      options.extra[_retryCountKey] = retryCount + 1;
      await Future<void>.delayed(Duration(milliseconds: 350 * (retryCount + 1)));
      try {
        final retried = await _dio.fetch<dynamic>(options);
        return handler.resolve(retried);
      } on DioException catch (retryErr) {
        return handler.next(retryErr);
      }
    }

    handler.next(err);
  }
}
