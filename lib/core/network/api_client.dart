import 'dart:math';

import 'package:dio/dio.dart';
import 'package:aima_api_client/aima_api_client.dart';

import 'retry_policy.dart';

const _authorizationScheme = 'Bearer';

/// The 403 `code`s that mean "the donor must first pass a gate", not "this is forbidden".
const _sessionGateCodes = {'terms_not_accepted', 'donor_reactivation_required'};

/// Which retry a call is on, kept in the request's own `extra` so a retried call knows how many are left.
const _retryCountKey = 'aima_retry_count';

String? _errorCode(DioException error) {
  final data = error.response?.data;
  final code = data is Map ? data['code'] : null;
  return code is String ? code : null;
}

class ApiClient {
  static String _apiRootUrl(String configuredUrl) {
    final uri = Uri.parse(configuredUrl);
    final path = uri.path.replaceFirst(RegExp(r'/v1/?$'), '');
    return uri.replace(path: path).toString();
  }

  ApiClient({
    String? baseUrl,
    this._retryPolicy = const RetryPolicy(),
    Random? random,
  }) : _baseUrl = _apiRootUrl(baseUrl ?? defaultBaseUrl),
       _random = random ?? Random() {
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: _ordinaryWait,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (_messageSendingPaths.any(options.path.endsWith)) {
            options.receiveTimeout = _messageWait;
          }
          final token = _token;
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = '$_authorizationScheme $token';
          }
          final deviceId = _deviceId;
          if (deviceId != null && deviceId.isNotEmpty) {
            options.headers['X-Device-Id'] = deviceId;
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          if (error.response?.statusCode == 401 && _token != null) {
            clearToken();
            onUnauthorized?.call();
          }
          if (error.response?.statusCode == 403 &&
              _token != null &&
              _sessionGateCodes.contains(_errorCode(error))) {
            onSessionGate?.call();
          }
          return handler.next(error);
        },
      ),
    );

    // After the handlers above, so a refused sign-in or a gate is dealt with once and never retried.
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) async {
          final retry =
              (error.requestOptions.extra[_retryCountKey] as int?) ?? 0;
          if (retry >= _retryPolicy.maxRetries ||
              !_retryPolicy.shouldRetry(error)) {
            return handler.next(error);
          }
          await Future<void>.delayed(_retryPolicy.delayFor(retry, _random));
          final options = error.requestOptions
            ..extra[_retryCountKey] = retry + 1;
          try {
            return handler.resolve(await _dio.fetch<dynamic>(options));
          } on DioException catch (retried) {
            return handler.next(retried);
          }
        },
      ),
    );
  }

  /// How long a call may wait for the server's answer before the app reports it unreachable.
  static const Duration _ordinaryWait = Duration(seconds: 5);

  /// Signing in emails the device code, and asking for a password reset emails or texts the link or code, inside the call
  /// and while the donor waits (the server sends it at once, through a mail provider or the SMS gateway, each of which
  /// may take a good part of ten seconds). Five seconds made the app give up and say the server was unreachable while the
  /// message was already on its way; thirty covers the server's own limits (mail 15 s, SMS 10 s) with room to spare.
  /// These are writes, so they are never retried (a repeat would send a second message).
  static const Duration _messageWait = Duration(seconds: 30);

  /// The calls the longer wait applies to, matched on the end of the path: a reset's later steps send nothing.
  static const List<String> _messageSendingPaths = [
    '/auth/login',
    '/auth/password-reset',
  ];

  static const String defaultBaseUrl = String.fromEnvironment(
    'AIMA_API_URL',
    defaultValue: 'http://localhost:8000/api/v1',
  );

  final String _baseUrl;
  final RetryPolicy _retryPolicy;
  final Random _random;
  late final Dio _dio;
  late final AimaApiClient generated = AimaApiClient(dio: _dio);
  String? _token;
  String? _deviceId;
  void Function()? onUnauthorized;

  /// The server now holds this donor at a gate (R1.15 Terms, R2.1 reactivation) the app did not know about, for
  /// example after a deactivation made on the web. The session should be read again so the right screen shows.
  void Function()? onSessionGate;

  Dio get dio => _dio;
  String get baseUrl => _baseUrl;
  String? get token => _token;
  String? get deviceId => _deviceId;

  void setToken(String? token) {
    _token = token;
  }

  void setDeviceId(String? deviceId) {
    _deviceId = deviceId;
  }

  void clearToken() {
    _token = null;
  }
}
