import 'dart:math';

import 'package:aima_ormoc_mobile/core/network/retry_policy.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

DioException _failure(String method, DioExceptionType type, {int? status}) {
  final request = RequestOptions(path: '/api/v1/anything', method: method);
  return DioException(
    requestOptions: request,
    type: type,
    response: status == null
        ? null
        : Response<dynamic>(requestOptions: request, statusCode: status),
  );
}

void main() {
  group('RetryPolicy (workspace rules, section 5)', () {
    test('waits about 1s, 2s and 4s before the three retries', () {
      const policy = RetryPolicy(jitter: 0);
      final random = Random(1);

      expect(policy.maxRetries, 3);
      expect(policy.delayFor(0, random), const Duration(seconds: 1));
      expect(policy.delayFor(1, random), const Duration(seconds: 2));
      expect(policy.delayFor(2, random), const Duration(seconds: 4));
    });

    test('jitter spreads each wait without leaving its band, so phones do not return together', () {
      const policy = RetryPolicy(jitter: 0.25);
      final random = Random(7);
      final seen = <int>{};

      for (var i = 0; i < 200; i++) {
        final wait = policy.delayFor(1, random).inMilliseconds;
        expect(wait, inInclusiveRange(1500, 2500));
        seen.add(wait);
      }
      expect(seen.length, greaterThan(1));
    });

    test('a read is retried when the connection fails or the server is briefly unavailable', () {
      const policy = RetryPolicy();

      for (final type in [
        DioExceptionType.connectionError,
        DioExceptionType.connectionTimeout,
        DioExceptionType.receiveTimeout,
      ]) {
        expect(
          policy.shouldRetry(_failure('GET', type)),
          isTrue,
          reason: '$type',
        );
      }
      for (final status in [502, 503, 504]) {
        expect(
          policy.shouldRetry(
            _failure('GET', DioExceptionType.badResponse, status: status),
          ),
          isTrue,
          reason: '$status',
        );
      }
    });

    test('a 429 is never retried: asking again is what the server asked the app not to do', () {
      expect(
        const RetryPolicy().shouldRetry(
          _failure('GET', DioExceptionType.badResponse, status: 429),
        ),
        isFalse,
      );
    });

    test('an answer that will not change by waiting is not retried', () {
      const policy = RetryPolicy();

      for (final status in [400, 401, 403, 404, 409, 422, 500]) {
        expect(
          policy.shouldRetry(
            _failure('GET', DioExceptionType.badResponse, status: status),
          ),
          isFalse,
          reason: '$status',
        );
      }
      expect(
        policy.shouldRetry(_failure('GET', DioExceptionType.cancel)),
        isFalse,
      );
    });

    test('a write is never retried, so a lost reply cannot withdraw a willingness, repeat a password change or send a second code', () {
      const policy = RetryPolicy();

      for (final method in ['POST', 'PUT', 'PATCH', 'DELETE']) {
        expect(
          policy.shouldRetry(
            _failure(method, DioExceptionType.connectionError),
          ),
          isFalse,
          reason: method,
        );
        expect(
          policy.shouldRetry(_failure(method, DioExceptionType.receiveTimeout)),
          isFalse,
          reason: method,
        );
      }
    });
  });
}
