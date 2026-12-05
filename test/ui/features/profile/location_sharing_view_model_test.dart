import 'package:aima_ormoc_mobile/core/background/location_refresh_scheduler.dart';
import 'package:aima_ormoc_mobile/core/network/api_errors.dart';
import 'package:aima_ormoc_mobile/core/platform/device_position.dart';
import 'package:aima_ormoc_mobile/ui/features/profile/view_models/location_sharing_view_model.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';

/// A phone that gives a position, or refuses with [failure]; counts how often it was asked, and whether it lets the app
/// read its location, in the foreground and in the background.
class _Phone implements PositionProvider {
  _Phone({this.failure, this.allowed = true, this.background = true});

  PositionFailure? failure;
  bool allowed;
  bool background;
  int asked = 0;
  int settingsOpened = 0;
  int backgroundRequested = 0;

  @override
  Future<DevicePosition> current() async {
    asked++;
    if (failure != null) throw PositionException(failure!);
    return (latitude: 11.004237, longitude: 124.61129);
  }

  @override
  Future<bool> isAllowed() async => allowed;

  @override
  Future<void> openSettings() async => settingsOpened++;

  @override
  Future<bool> hasBackgroundAccess() async => background;

  @override
  Future<void> requestBackgroundAccess() async => backgroundRequested++;
}

class _Scheduler implements LocationRefreshScheduler {
  final calls = <String>[];

  @override
  Future<void> schedule() async => calls.add('schedule');

  @override
  Future<void> cancel() async => calls.add('cancel');
}

/// The server's side: records what it was asked, in order.
class _Server {
  final calls = <String>[];
  double? reportedLatitude;
  ApiActionException? reportRefusal;
  ApiActionException? consentRefusal;
  bool consented = false;

  Future<bool> load() async => consented;

  Future<bool> setConsent(bool value) async {
    calls.add('consent:$value');
    if (consentRefusal != null) throw consentRefusal!;
    return consented = value;
  }

  Future<bool> report(double latitude, double longitude) async {
    calls.add('report');
    reportedLatitude = latitude;
    if (reportRefusal != null) throw reportRefusal!;
    return consented;
  }
}

/// The rest after a change is left out here, so a test can change sharing twice in a row; the tests of the rest ask for it.
LocationSharingViewModel _model(
  _Server server,
  _Phone phone, [
  _Scheduler? scheduler,
  Duration rest = Duration.zero,
]) => LocationSharingViewModel(
  loadSharing: server.load,
  setConsent: server.setConsent,
  report: server.report,
  positions: phone,
  scheduler: scheduler ?? _Scheduler(),
  restAfterChange: rest,
);

void main() {
  group('The switch rests after a change (R2.4, B144)', () {
    // The server accepts two changes in two seconds from a donor; the app lets one finish and waits two seconds, so a donor
    // tapping cannot reach that limit.
    const rest = LocationSharingViewModel.defaultRest;

    test(
      'the switch cannot be changed for two seconds after a change, then can',
      () {
        fakeAsync((async) {
          final server = _Server();
          final model = _model(server, _Phone(), null, rest);

          model.turnOn();
          async.flushMicrotasks();

          expect(server.consented, isTrue);
          expect(model.isBusy, isTrue);

          // A tap during the rest does nothing.
          SharingResult? tapped = (message: 'not answered', ok: true);
          model.turnOff().then((result) => tapped = result);
          async.flushMicrotasks();
          expect(tapped, isNull);
          expect(server.calls, ['consent:true', 'report']);

          async.elapse(const Duration(milliseconds: 1999));
          expect(model.isBusy, isTrue);

          async.elapse(const Duration(milliseconds: 1));
          expect(model.isBusy, isFalse);

          SharingResult? later;
          model.turnOff().then((result) => later = result);
          async.flushMicrotasks();
          expect(later?.ok, isTrue);
          expect(server.calls.last, 'consent:false');

          // Let the rest after turning off run out, and the model be thrown away, with nothing left running.
          model.dispose();
          async.elapse(const Duration(seconds: 3));
        });
      },
    );

    test('a change the server refused rests too, since it counted against the limit', () {
      fakeAsync((async) {
        final server = _Server()
          ..consentRefusal = const ApiActionException('Too many attempts.');
        final model = _model(server, _Phone(), null, rest);

        model.turnOn();
        async.flushMicrotasks();
        expect(model.isBusy, isTrue);

        async.elapse(rest);
        expect(model.isBusy, isFalse);
        model.dispose();
      });
    });

    test(
      'no rest when nothing was sent, as when the phone refuses a position',
      () {
        fakeAsync((async) {
          final server = _Server();
          final model = _model(
            server,
            _Phone(failure: PositionFailure.denied),
            null,
            rest,
          );

          model.turnOn();
          async.flushMicrotasks();

          expect(server.calls, isEmpty);
          expect(model.isBusy, isFalse);
          model.dispose();
        });
      },
    );

    test('throwing the model away during the rest leaves no timer running', () {
      fakeAsync((async) {
        final model = _model(_Server(), _Phone(), null, rest);

        model.turnOn();
        async.flushMicrotasks();
        model.dispose();

        expect(async.pendingTimers, isEmpty);
      });
    });
  });

  group('LocationSharingViewModel (R2.4, R2.8)', () {
    test('turning on asks the phone first, then records consent, then reports the position', () async {
      final server = _Server();
      final phone = _Phone();
      final model = _model(server, phone);
      await model.load();

      final result = await model.turnOn();

      expect(result?.ok, isTrue);
      expect(server.calls, ['consent:true', 'report']);
      expect(server.reportedLatitude, 11.004237);
      expect(model.consented, isTrue);
    });

    test(
      'a refused permission leaves sharing off and sends nothing to the server',
      () async {
        final server = _Server();
        final scheduler = _Scheduler();
        final model = _model(
          server,
          _Phone(failure: PositionFailure.denied),
          scheduler,
        );
        await model.load();
        scheduler.calls.clear();

        final result = await model.turnOn();

        expect(result?.ok, isFalse);
        expect(result?.message, contains('stays off'));
        expect(server.calls, isEmpty);
        expect(model.consented, isFalse);
        expect(scheduler.calls, isEmpty);
      },
    );

    test('each reason the phone cannot give a position is told in words, with no technical text', () async {
      for (final failure in PositionFailure.values) {
        final model = _model(_Server(), _Phone(failure: failure));
        await model.load();

        final result = await model.turnOn();

        expect(result?.message, isNotEmpty, reason: '$failure');
        expect(result?.ok, isFalse, reason: '$failure');
        expect(result?.message, isNot(contains('Exception')));
      }
    });

    test(
      'a position the server refuses leaves sharing on and says why (R2.4)',
      () async {
        final server = _Server()
          ..reportRefusal = const ApiActionException(
            'Location sharing is available only within the Philippines.',
          );
        final model = _model(server, _Phone());
        await model.load();

        final result = await model.turnOn();

        expect(result?.ok, isFalse);
        expect(
          result?.message,
          contains('available only within the Philippines'),
        );
        expect(model.consented, isTrue);
      },
    );

    test('consent the server refuses is told, and nothing is reported or scheduled', () async {
      final server = _Server()
        ..consentRefusal = const ApiActionException(
          'Donor access is not active.',
        );
      final scheduler = _Scheduler();
      final model = _model(server, _Phone(), scheduler);
      await model.load();
      scheduler.calls.clear();

      final result = await model.turnOn();

      expect(result?.message, 'Donor access is not active.');
      expect(server.calls, ['consent:true']);
      expect(model.consented, isFalse);
      expect(scheduler.calls, isEmpty);
    });

    test(
      'turning off withdraws consent and stops the background job',
      () async {
        final server = _Server();
        final scheduler = _Scheduler();
        final model = _model(server, _Phone(), scheduler);
        await model.load();
        await model.turnOn();

        final result = await model.turnOff();

        expect(result?.ok, isTrue);
        expect(server.calls.last, 'consent:false');
        expect(model.consented, isFalse);
        expect(scheduler.calls.last, 'cancel');
      },
    );

    test(
      'there is nothing to turn off, or on twice (a plain toggle)',
      () async {
        final server = _Server();
        final model = _model(server, _Phone());
        await model.load();

        expect(await model.turnOff(), isNull);

        await model.turnOn();
        expect(await model.turnOn(), isNull);
        expect(server.calls, ['consent:true', 'report']);
      },
    );

    test('a second tap while one action is on its way is ignored', () async {
      final server = _Server();
      final model = _model(server, _Phone());
      await model.load();

      final first = model.turnOn();
      final second = await model.turnOn();
      await first;

      expect(second, isNull);
      expect(server.calls, ['consent:true', 'report']);
    });

    test('sharing on with background access starts the job, and the donor is not asked for anything more (R2.8)', () async {
      final scheduler = _Scheduler();
      final model = _model(_Server(), _Phone(), scheduler);
      await model.load();

      await model.turnOn();

      expect(scheduler.calls.last, 'schedule');
      expect(model.shouldExplainBackground, isFalse);
      expect(model.needsPermission, isFalse);
    });

    test('sharing on without background access keeps the first location, does not start the job, and explains how to allow it (R2.8)', () async {
      final scheduler = _Scheduler();
      final server = _Server();
      final phone = _Phone(background: false);
      final model = _model(server, phone, scheduler);
      await model.load();

      await model.turnOn();

      expect(server.calls, ['consent:true', 'report']);
      expect(scheduler.calls.last, 'cancel');
      expect(model.shouldExplainBackground, isTrue);
      expect(model.needsPermission, isTrue);
    });

    test(
      'allowing background access starts the job and removes the line (R2.8)',
      () async {
        final scheduler = _Scheduler();
        final phone = _Phone(background: false);
        final model = _model(_Server(), phone, scheduler);
        await model.load();
        await model.turnOn();

        // The donor chooses Allow all the time on the phone's settings page.
        phone.background = true;
        await model.allowBackground();

        expect(phone.backgroundRequested, 1);
        expect(model.shouldExplainBackground, isFalse);
        expect(model.needsPermission, isFalse);
        expect(scheduler.calls.last, 'schedule');
      },
    );

    test('not allowing it now leaves sharing on, with the line, and does not ask again at once', () async {
      final phone = _Phone(background: false);
      final model = _model(_Server(), phone);
      await model.load();
      await model.turnOn();

      model.dismissBackgroundExplanation();

      expect(model.shouldExplainBackground, isFalse);
      expect(phone.backgroundRequested, 0);
      expect(model.needsPermission, isTrue);
    });

    test('while sharing is on but the phone no longer allows location, the job is stopped and the donor is asked to allow it', () async {
      final server = _Server()..consented = true;
      final scheduler = _Scheduler();
      final phone = _Phone(allowed: false);
      final model = _model(server, phone, scheduler);

      await model.load();
      expect(model.needsPermission, isTrue);
      expect(scheduler.calls.last, 'cancel');

      phone.allowed = true;
      await model.refreshPermission();
      expect(model.needsPermission, isFalse);
      expect(scheduler.calls.last, 'schedule');
    });

    test(
      'nothing is asked about permission while sharing is off, and no job runs',
      () async {
        final scheduler = _Scheduler();
        final model = _model(
          _Server(),
          _Phone(allowed: false, background: false),
          scheduler,
        );

        await model.load();

        expect(model.needsPermission, isFalse);
        expect(scheduler.calls, ['cancel']);
      },
    );

    test('opening the settings goes to the phone', () async {
      final phone = _Phone();
      final model = _model(_Server(), phone);

      await model.openSettings();

      expect(phone.settingsOpened, 1);
    });

    test('no message carries the position', () async {
      final server = _Server()
        ..reportRefusal = const ApiActionException('Refused.');
      final model = _model(server, _Phone());
      await model.load();

      final result = await model.turnOn();

      expect(result?.message, isNot(contains('11.00')));
      expect(result?.message, isNot(contains('124.61')));
    });
  });
}
