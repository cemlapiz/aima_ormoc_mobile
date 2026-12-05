import 'dart:convert';
import 'dart:typed_data';

import 'package:aima_ormoc_mobile/core/network/api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

/// Answers every request with one status and body.
class _FixedAdapter implements HttpClientAdapter {
  _FixedAdapter(this.status, this.body);

  final int status;
  final Map<String, dynamic> body;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Remembers how long each request was told it may wait for the answer.
class _TimeoutRecorder implements HttpClientAdapter {
  final waits = <String, Duration?>{};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    waits[options.path] = options.receiveTimeout;
    return ResponseBody.fromString(
      '{}',
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Future<int> _gateCalls({
  required int status,
  required Map<String, dynamic> body,
  bool signedIn = true,
}) async {
  final client = ApiClient(baseUrl: 'https://example.test/api/v1');
  client.dio.httpClientAdapter = _FixedAdapter(status, body);
  if (signedIn) client.setToken('session-token');
  var calls = 0;
  client.onSessionGate = () => calls++;

  try {
    await client.dio.get<dynamic>('/v1/anything');
  } on DioException {
    // The refused call still fails for its caller; only the gate callback is under test.
  }
  return calls;
}

void main() {
  group('ApiClient session gates (R1.15, R2.1)', () {
    for (final code in ['terms_not_accepted', 'donor_reactivation_required']) {
      test(
        'a donor held at a gate the app did not know about re-reads the session on $code',
        () async {
          expect(await _gateCalls(status: 403, body: {'code': code}), 1);
        },
      );
    }

    test('an ordinary 403 is not mistaken for a gate', () async {
      expect(await _gateCalls(status: 403, body: {'message': 'Nope'}), 0);
      expect(
        await _gateCalls(status: 403, body: {'code': 'something_else'}),
        0,
      );
    });

    test('nothing is re-read when nobody is signed in', () async {
      expect(
        await _gateCalls(
          status: 403,
          body: {'code': 'terms_not_accepted'},
          signedIn: false,
        ),
        0,
      );
    });
  });

  group('ApiClient waiting time (R1.6, R1.9)', () {
    test('a call that makes the server send the donor a message waits longer than an ordinary one', () async {
      final client = ApiClient(baseUrl: 'https://example.test/api');
      final recorder = _TimeoutRecorder();
      client.dio.httpClientAdapter = recorder;

      // Signing in emails the device code and asking for a reset emails or texts it, inside the call, while the donor
      // waits: through a mail provider that can take longer than the five seconds an ordinary call is given.
      await client.dio.post<dynamic>('/v1/auth/login');
      await client.dio.post<dynamic>('/v1/auth/password-reset');
      await client.dio.get<dynamic>('/v1/donor/notifications');
      await client.dio.post<dynamic>('/v1/auth/verify');
      await client.dio.post<dynamic>('/v1/auth/password-reset/code');

      expect(recorder.waits['/v1/auth/login'], const Duration(seconds: 30));
      expect(
        recorder.waits['/v1/auth/password-reset'],
        const Duration(seconds: 30),
      );
      // Everything else, including the steps that send nothing, still gives up after five seconds.
      expect(
        recorder.waits['/v1/donor/notifications'],
        const Duration(seconds: 5),
      );
      expect(recorder.waits['/v1/auth/verify'], const Duration(seconds: 5));
      expect(
        recorder.waits['/v1/auth/password-reset/code'],
        const Duration(seconds: 5),
      );
    });
  });
}
