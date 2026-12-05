import 'package:aima_ormoc_mobile/core/network/api_errors.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

DioException _refused(int status, Object? data) {
  final request = RequestOptions(path: '/api/v1/donor/password');
  return DioException(
    requestOptions: request,
    response: Response<dynamic>(
      requestOptions: request,
      statusCode: status,
      data: data,
    ),
    type: DioExceptionType.badResponse,
  );
}

void main() {
  group('ApiActionException (R1.8, R1.9, R1.11)', () {
    test(
      'a refused field is named, so the form can show it under that field',
      () {
        final error = ApiActionException.from(
          _refused(422, {
            'message': 'The password is too short. (and 1 more error)',
            'errors': {
              'current_password': ['The password is incorrect.'],
              'password': ['The password is too short.'],
            },
          }),
          fallback: 'x',
        );

        expect(error.fields['current_password'], 'The password is incorrect.');
        expect(error.fields['password'], 'The password is too short.');
        // The headline is a real sentence, not "(and 1 more error)".
        expect(error.message, 'The password is incorrect.');
      },
    );

    test('a refusal with only a message shows that message', () {
      final error = ApiActionException.from(
        _refused(409, {
          'message': 'Your donor access changed. Refresh and try again.',
        }),
        fallback: 'x',
      );

      expect(
        error.message,
        'Your donor access changed. Refresh and try again.',
      );
      expect(error.fields, isEmpty);
    });

    test('too many attempts reads as waiting, never as a wrong answer', () {
      final error = ApiActionException.from(
        _refused(429, {'message': 'Too Many Attempts.'}),
        fallback: 'x',
      );

      expect(error.message, tooManyAttemptsMessage);
    });

    test('a connection failure says the server could not be reached', () {
      final error = ApiActionException.from(
        DioException(
          requestOptions: RequestOptions(path: '/x'),
          type: DioExceptionType.connectionError,
        ),
        fallback: 'x',
      );

      expect(error.message, contains('Unable to reach'));
    });

    test('a conflict that gives no reason says the record was updated elsewhere (B109)', () {
      final error = ApiActionException.from(
        _refused(409, <String, dynamic>{}),
        fallback: 'x',
      );

      expect(error.message, updatedElsewhereMessage);
    });

    test('every screen says the same thing for the same failure: waiting for a 429, whatever the server\'s own words', () {
      final tooMany = _refused(429, {'message': 'Too Many Attempts.'});

      expect(describeApiError(tooMany, fallback: 'x'), tooManyAttemptsMessage);
      expect(
        describeApiError(
          DioException(
            requestOptions: RequestOptions(path: '/x'),
            type: DioExceptionType.receiveTimeout,
          ),
          fallback: 'x',
        ),
        serverUnreachableMessage,
      );
    });

    test('a server fault never prints the backend\'s debug dump', () {
      const fallback =
          'Unable to synchronize with the Aima server. Check your connection and retry.';
      final error = ApiActionException.from(
        _refused(500, {
          'message': "SQLSTATE[42S22]: Column not found: 1054 Unknown column 'notification_audience.dismissed_at' in EXISTS subquery",
        }),
        fallback: fallback,
      );

      expect(error.message, fallback);
    });

    test('anything else falls back to the sentence the caller chose', () {
      final error = ApiActionException.from(
        _refused(500, 'oops'),
        fallback: 'The contact could not be removed. Please try again.',
      );

      expect(
        error.message,
        'The contact could not be removed. Please try again.',
      );
    });
  });
}
