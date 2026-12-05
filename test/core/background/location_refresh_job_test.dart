import 'package:aima_ormoc_mobile/core/background/location_refresh_job.dart';
import 'package:aima_ormoc_mobile/core/platform/device_position.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

class _Phone implements PositionProvider {
  _Phone({this.failure, this.allowed = true});

  PositionFailure? failure;
  bool allowed;
  int asked = 0;

  @override
  Future<DevicePosition> current() async {
    asked++;
    if (failure != null) throw PositionException(failure!);
    return (latitude: 11.004237, longitude: 124.61129);
  }

  @override
  Future<bool> isAllowed() async => allowed;

  @override
  Future<void> openSettings() async {}

  @override
  Future<bool> hasBackgroundAccess() async => true;

  @override
  Future<void> requestBackgroundAccess() async {}
}

DioException _refused(int status, [Object? data]) => DioException(
  requestOptions: RequestOptions(path: '/donor/location-sharing/report'),
  response: Response(
    requestOptions: RequestOptions(path: '/donor/location-sharing/report'),
    statusCode: status,
    data: data,
  ),
  type: DioExceptionType.badResponse,
);

/// Runs the job against a phone and a server that answers with [answer] (or throws it).
Future<(RefreshOutcome, List<(double, double)>)> _run({
  _Phone? phone,
  bool signedIn = true,
  Object? answer = true,
}) async {
  final reports = <(double, double)>[];
  final job = LocationRefreshJob(
    hasSignIn: () async => signedIn,
    positions: phone ?? _Phone(),
    report: (latitude, longitude) async {
      reports.add((latitude, longitude));
      if (answer is Exception) throw answer;
      return answer as bool;
    },
  );
  return (await job.run(), reports);
}

void main() {
  group('LocationRefreshJob (R2.8, B126b)', () {
    test('sends the one position it read, and only that, and says the donor is sharing', () async {
      final (outcome, reports) = await _run();

      expect(outcome, RefreshOutcome.reported);
      expect(reports, [(11.004237, 124.61129)]);
    });

    test(
      'with no sign-in it stops for good, reads no position and sends nothing',
      () async {
        final phone = _Phone();

        final (outcome, reports) = await _run(phone: phone, signedIn: false);

        expect(outcome, RefreshOutcome.signedOut);
        expect(outcome.stopsTheJob, isTrue);
        expect(phone.asked, 0);
        expect(reports, isEmpty);
      },
    );

    test('when the phone no longer lets the app read the location it does nothing and keeps its schedule', () async {
      final phone = _Phone(allowed: false);

      final (outcome, reports) = await _run(phone: phone);

      expect(outcome, RefreshOutcome.noAccess);
      expect(outcome.stopsTheJob, isFalse);
      expect(phone.asked, 0);
      expect(reports, isEmpty);
    });

    test('a position the phone cannot give is ignored until the next run, without an error', () async {
      for (final failure in PositionFailure.values) {
        final (outcome, reports) = await _run(phone: _Phone(failure: failure));

        expect(outcome, RefreshOutcome.noPosition, reason: '$failure');
        expect(outcome.stopsTheJob, isFalse);
        expect(reports, isEmpty);
      }
    });

    test(
      'a session the server ends (401, 403) stops the job for good',
      () async {
        for (final status in [401, 403]) {
          final (outcome, _) = await _run(answer: _refused(status));

          expect(outcome, RefreshOutcome.signedOut, reason: '$status');
          expect(outcome.stopsTheJob, isTrue);
        }
      },
    );

    test('the server saying sharing is off stops the job for good', () async {
      final (outcome, _) = await _run(
        answer: _refused(422, {
          'errors': {
            'consent': ['Location sharing is not turned on.'],
          },
        }),
      );

      expect(outcome, RefreshOutcome.notSharing);
      expect(outcome.stopsTheJob, isTrue);
    });

    test(
      'an answer that says sharing is not on stops the job for good',
      () async {
        final (outcome, _) = await _run(answer: false);

        expect(outcome, RefreshOutcome.notSharing);
        expect(outcome.stopsTheJob, isTrue);
      },
    );

    test('a position the server refuses (outside the Philippines) is ignored and the job goes on', () async {
      final (outcome, _) = await _run(
        answer: _refused(422, {
          'errors': {
            'latitude': [
              'Location sharing is available only within the Philippines.',
            ],
          },
        }),
      );

      expect(outcome, RefreshOutcome.rejected);
      expect(outcome.stopsTheJob, isFalse);
    });

    test('too many requests, a failed connection and an unexpected failure are tried again at the next run, never retried now', () async {
      for (final failure in <Object>[
        _refused(429),
        DioException(
          requestOptions: RequestOptions(path: '/x'),
          type: DioExceptionType.connectionError,
        ),
        StateError('unexpected'),
      ]) {
        final (outcome, reports) = await _run(answer: failure);

        expect(outcome, RefreshOutcome.retryLater, reason: '$failure');
        expect(outcome.stopsTheJob, isFalse);
        // One attempt only: a repeated write is never made.
        expect(reports, hasLength(1));
      }
    });
  });
}
