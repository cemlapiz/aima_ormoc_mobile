import 'package:aima_ormoc_mobile/core/background/location_refresh_scheduler.dart';
import 'package:aima_ormoc_mobile/data/location_refresh_coordinator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

class _Scheduler implements LocationRefreshScheduler {
  final calls = <String>[];

  @override
  Future<void> schedule() async => calls.add('schedule');

  @override
  Future<void> cancel() async => calls.add('cancel');
}

LocationRefreshCoordinator _coordinator(
  _Scheduler scheduler, {
  Future<bool> Function()? sharing,
  Future<bool> Function()? background,
}) => LocationRefreshCoordinator(
  scheduler: scheduler,
  readSharing: sharing ?? () async => true,
  hasBackgroundAccess: background ?? () async => true,
);

void main() {
  group('LocationRefreshCoordinator (R2.8, B126b)', () {
    test('the job runs only with sharing on and background access', () async {
      for (final (consented, background, expected) in [
        (true, true, 'schedule'),
        (true, false, 'cancel'),
        (false, true, 'cancel'),
        (false, false, 'cancel'),
      ]) {
        final scheduler = _Scheduler();

        await _coordinator(scheduler)
            .apply(consented: consented, backgroundAllowed: background);

        expect(scheduler.calls, [expected], reason: '$consented $background');
      }
    });

    test(
      'on sign-in it reads the server and the phone, then schedules or stops',
      () async {
        final scheduler = _Scheduler();
        await _coordinator(scheduler).onSignedIn();
        expect(scheduler.calls, ['schedule']);

        final off = _Scheduler();
        await _coordinator(off, sharing: () async => false).onSignedIn();
        expect(off.calls, ['cancel']);
      },
    );

    test('if the state cannot be read the schedule is left as it is, with no error', () async {
      final scheduler = _Scheduler();

      await _coordinator(
        scheduler,
        sharing: () async => throw StateError('offline'),
      ).onSignedIn();

      expect(scheduler.calls, isEmpty);
    });

    test('signing out stops the job', () async {
      final scheduler = _Scheduler();

      await _coordinator(scheduler).onSignedOut();

      expect(scheduler.calls, ['cancel']);
    });

    test('it follows the sign-in: schedules when a donor is signed in, stops when they are not, and ignores other changes', () async {
      final scheduler = _Scheduler();
      final signIn = ValueNotifier<bool>(false);
      final coordinator = _coordinator(scheduler)
        ..follow(signIn, () => signIn.value);
      await Future<void>.delayed(Duration.zero);
      // Opened signed out: nothing to do.
      expect(scheduler.calls, isEmpty);

      signIn.value = true;
      await Future<void>.delayed(Duration.zero);
      expect(scheduler.calls, ['schedule']);

      // A change that leaves the donor signed in does not schedule again.
      signIn.notifyListeners();
      await Future<void>.delayed(Duration.zero);
      expect(scheduler.calls, ['schedule']);

      signIn.value = false;
      await Future<void>.delayed(Duration.zero);
      expect(scheduler.calls, ['schedule', 'cancel']);
      expect(coordinator, isNotNull);
    });
  });
}
