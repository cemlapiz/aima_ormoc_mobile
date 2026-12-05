import 'dart:convert';
import 'dart:typed_data';

import 'package:aima_ormoc_mobile/core/network/api_client.dart';
import 'package:aima_ormoc_mobile/core/network/retry_policy.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

/// Answers each call from a script: a status code answers with that status, anything else (a [DioException]) is
/// thrown as the network failing. Counts the calls.
class _ScriptedAdapter implements HttpClientAdapter {
  _ScriptedAdapter(this.script);

  final List<Object> script;
  int calls = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final step = script[calls < script.length ? calls : script.length - 1];
    calls++;
    if (step is int) {
      return ResponseBody.fromString(
        jsonEncode({'message': 'status $step'}),
        step,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      );
    }
    throw DioException.connectionError(
      requestOptions: options,
      reason: 'the network dropped',
    );
  }

  @override
  void close({bool force = false}) {}
}

const _drop = 'drop';

/// A client whose retries wait no time, over [script].
(ApiClient, _ScriptedAdapter) _client(List<Object> script) {
  final client = ApiClient(
    baseUrl: 'https://example.test/api/v1',
    retryPolicy: const RetryPolicy(
      delays: [Duration.zero, Duration.zero, Duration.zero],
    ),
  );
  final adapter = _ScriptedAdapter(script);
  client.dio.httpClientAdapter = adapter;
  client.setToken('session-token');
  return (client, adapter);
}

void main() {
  group('ApiClient retries (workspace rules, section 5)', () {
    test('a read that fails twice on the network and then succeeds shows the donor the answer, not an error', () async {
      final (client, adapter) = _client([_drop, _drop, 200]);

      final response = await client.dio.get<dynamic>('/v1/donor/history');

      expect(response.statusCode, 200);
      expect(adapter.calls, 3);
    });

    test('a read that keeps failing is tried once and retried three times, then fails for its caller', () async {
      final (client, adapter) = _client([_drop]);

      await expectLater(
        client.dio.get<dynamic>('/v1/donor/history'),
        throwsA(
          isA<DioException>().having(
            (e) => e.type,
            'type',
            DioExceptionType.connectionError,
          ),
        ),
      );
      expect(adapter.calls, 4);
    });

    test('a briefly unavailable server is waited out', () async {
      final (client, adapter) = _client([503, 200]);

      final response = await client.dio.get<dynamic>('/v1/blood-drives');

      expect(response.statusCode, 200);
      expect(adapter.calls, 2);
    });

    test('a 429 is shown at once and never retried (B101)', () async {
      final (client, adapter) = _client([429, 200]);

      await expectLater(
        client.dio.get<dynamic>('/v1/donor/history'),
        throwsA(
          isA<DioException>().having(
            (e) => e.response?.statusCode,
            'status',
            429,
          ),
        ),
      );
      expect(adapter.calls, 1);
    });

    test('a write that fails on the network is sent once, so a lost reply cannot be applied twice', () async {
      final (client, adapter) = _client([_drop, 200]);

      await expectLater(
        client.dio.post<dynamic>('/v1/drives/1/willingness'),
        throwsA(isA<DioException>()),
      );
      expect(adapter.calls, 1);
    });

    test('a refused sign-in token ends the session once and is not retried (R1.14)', () async {
      final (client, adapter) = _client([401, 200]);
      var signedOut = 0;
      client.onUnauthorized = () => signedOut++;

      await expectLater(
        client.dio.get<dynamic>('/v1/auth/me'),
        throwsA(isA<DioException>()),
      );
      expect(adapter.calls, 1);
      expect(signedOut, 1);
    });
  });
}
