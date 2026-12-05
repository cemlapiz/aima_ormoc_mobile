import 'dart:async';

import 'package:aima_ormoc_mobile/core/push/push_messaging.dart';
import 'package:aima_ormoc_mobile/data/push_registration_coordinator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

class _Messaging implements PushMessaging {
  _Messaging({
    this.current = PushPermission.granted,
    this.afterAsking = PushPermission.granted,
  });

  PushPermission current;
  final PushPermission afterAsking;
  final phoneToken = 'token-1';
  Completer<void>? holdAsking;
  int asked = 0;
  int forgotten = 0;
  final refreshes = StreamController<String>.broadcast();

  @override
  Future<PushPermission> permission() async => current;

  @override
  Future<PushPermission> askPermission() async {
    asked++;
    await holdAsking?.future;
    return current = afterAsking;
  }

  @override
  Future<String?> token() async => phoneToken;

  @override
  Stream<String> get tokenRefreshes => refreshes.stream;

  @override
  Future<void> forgetToken() async => forgotten++;

  @override
  Stream<PushNotice> get received => const Stream.empty();

  @override
  Stream<PushNotice> get opened => const Stream.empty();

  @override
  Future<PushNotice?> launchedBy() async => null;
}

Future<void> _settle() => Future<void>.delayed(Duration.zero);

void main() {
  group('PushRegistrationCoordinator (R6.1, B176)', () {
    test(
      'tells the server the phone\'s token once the donor is signed in',
      () async {
        final registered = <String>[];
        final messaging = _Messaging();

        await PushRegistrationCoordinator(
          messaging: messaging,
          register: (token) async => registered.add(token),
        ).onSignedIn();

        expect(registered, ['token-1']);
        expect(messaging.asked, 0);
      },
    );

    test('asks the phone for permission only when it was never asked, then registers', () async {
      final registered = <String>[];
      final messaging = _Messaging(current: PushPermission.notAsked);

      await PushRegistrationCoordinator(
        messaging: messaging,
        register: (token) async => registered.add(token),
      ).onSignedIn();

      expect(messaging.asked, 1);
      expect(registered, ['token-1']);
    });

    test(
      'registers nothing, and does not ask again, when the phone has refused',
      () async {
        for (final (current, afterAsking, expectedAsked) in [
          (PushPermission.denied, PushPermission.denied, 0),
          (PushPermission.notAsked, PushPermission.denied, 1),
        ]) {
          final registered = <String>[];
          final messaging = _Messaging(
            current: current,
            afterAsking: afterAsking,
          );

          await PushRegistrationCoordinator(
            messaging: messaging,
            register: (token) async => registered.add(token),
          ).onSignedIn();

          expect(registered, isEmpty, reason: '$current');
          expect(messaging.asked, expectedAsked, reason: '$current');
        }
      },
    );

    test(
      'registers the new token when the push service gives the phone one',
      () async {
        final registered = <String>[];
        final messaging = _Messaging();
        await PushRegistrationCoordinator(
          messaging: messaging,
          register: (token) async => registered.add(token),
        ).onSignedIn();

        messaging.refreshes.add('token-2');
        await _settle();

        expect(registered, ['token-1', 'token-2']);
      },
    );

    test(
      'signing out drops the phone\'s token and stops registering new ones',
      () async {
        final registered = <String>[];
        final messaging = _Messaging();
        final coordinator = PushRegistrationCoordinator(
          messaging: messaging,
          register: (token) async => registered.add(token),
        );
        await coordinator.onSignedIn();

        await coordinator.onSignedOut();
        messaging.refreshes.add('token-2');
        await _settle();

        expect(messaging.forgotten, 1);
        expect(registered, ['token-1']);
      },
    );

    test('a sign-out while the phone is still being asked leaves nothing registered', () async {
      final registered = <String>[];
      final messaging = _Messaging(current: PushPermission.notAsked)
        ..holdAsking = Completer<void>();
      final coordinator = PushRegistrationCoordinator(
        messaging: messaging,
        register: (token) async => registered.add(token),
      );

      final signingIn = coordinator.onSignedIn();
      await _settle();
      await coordinator.onSignedOut();
      messaging.holdAsking!.complete();
      await signingIn;
      messaging.refreshes.add('token-2');
      await _settle();

      expect(registered, isEmpty);
    });

    test('a failure to read or send the token never surfaces and does not stop the next one', () async {
      final registered = <String>[];
      var failNext = true;
      final messaging = _Messaging();

      await PushRegistrationCoordinator(
        messaging: messaging,
        register: (token) async {
          if (failNext) {
            failNext = false;
            throw StateError('offline');
          }
          registered.add(token);
        },
      ).onSignedIn();
      messaging.refreshes.add('token-2');
      await _settle();

      expect(registered, ['token-2']);
    });

    test('it follows the sign-in: registers when a donor is signed in, drops the token when they are not, and ignores other changes', () async {
      final registered = <String>[];
      final messaging = _Messaging();
      final signIn = ValueNotifier<bool>(false);
      PushRegistrationCoordinator(
        messaging: messaging,
        register: (token) async => registered.add(token),
      ).follow(signIn, () => signIn.value);
      await _settle();
      expect(registered, isEmpty);
      expect(messaging.forgotten, 0);

      signIn.value = true;
      await _settle();
      expect(registered, ['token-1']);

      // A change that leaves the donor signed in does not register again.
      signIn.notifyListeners();
      await _settle();
      expect(registered, ['token-1']);

      signIn.value = false;
      await _settle();
      expect(messaging.forgotten, 1);
    });
  });
}
