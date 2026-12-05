import 'dart:async';

import 'package:flutter/foundation.dart';

import '../core/push/push_messaging.dart';

/// When the server is told where to push for this phone (R6.1, B176), as one rule: while a donor is signed in, past the
/// Terms, the phone lets the app show notifications, and the push service has given the phone a token. The donor is
/// asked the phone's question once, when they first get this far.
///
/// The reads and the call are passed in, so the rule is tested without a phone. Failures never surface, and nothing is
/// retried (a write is never retried, B109): the token is sent again at the next sign-in or app start, and whenever the
/// push service changes it. Signing out also removes it on the server, which does that by itself.
class PushRegistrationCoordinator {
  PushRegistrationCoordinator({
    required this.messaging,
    required this.register,
  });

  final PushMessaging messaging;

  /// Tells the server the token for this device.
  final Future<void> Function(String token) register;

  StreamSubscription<String>? _refreshes;

  /// Counts sign-outs, so a sign-in still waiting on the phone does not register after the donor has left.
  int _signOuts = 0;

  /// Follows the sign-in: when [isActive] turns true (signed in to the API, past the Terms and any reactivation) the
  /// phone is registered; when it turns false the token is dropped. Called once at start.
  void follow(Listenable signIn, bool Function() isActive) {
    var wasActive = false;
    void check() {
      final active = isActive();
      if (active == wasActive) return;
      wasActive = active;
      _trace(
        active ? 'the donor became active' : 'the donor is no longer active',
      );
      unawaited(active ? onSignedIn() : onSignedOut());
    }

    signIn.addListener(check);
    check();
  }

  /// Says which step the registration reached, in the phone's log only (never the token or anything about the donor), so
  /// a push that was never set up can be traced on a device. Silent failures are by design; this is how they are seen.
  void _trace(String step) => debugPrint('push: $step');

  Future<void> onSignedIn() async {
    final signOuts = _signOuts;
    _trace('signed in, reading the permission');
    try {
      var permission = await messaging.permission();
      _trace('permission is ${permission.name}');
      if (permission == PushPermission.notAsked) {
        _trace('asking the permission question');
        permission = await messaging.askPermission();
        _trace('the answer is ${permission.name}');
      }
      if (permission != PushPermission.granted || signOuts != _signOuts) {
        _trace(
          permission != PushPermission.granted
              ? 'stopped: not granted'
              : 'stopped: signed out meanwhile',
        );
        return;
      }

      await _refreshes?.cancel();
      _refreshes = messaging.tokenRefreshes.listen(
        (token) => unawaited(_register(token)),
      );
      _trace('asking the push service for a token');
      final token = await messaging.token();
      _trace(token == null ? 'no token came back' : 'a token came back');
      if (token != null && signOuts == _signOuts) {
        await _register(token);
      } else if (token != null) {
        _trace('stopped: signed out meanwhile');
      }
    } on Object catch (error) {
      // The phone could not be read this time; the next sign-in or app start tries again.
      _trace('failed: ${error.runtimeType}');
    }
  }

  /// The donor signed out, was deactivated or was blocked: stop registering and drop the phone's token.
  Future<void> onSignedOut() async {
    _signOuts++;
    _trace('signed out, dropping the phone\'s token');
    await _refreshes?.cancel();
    _refreshes = null;
    try {
      await messaging.forgetToken();
      _trace('the token was dropped');
    } on Object catch (error) {
      // Offline: the server has already forgotten it, and a new sign-in is given a token that replaces this one.
      _trace('dropping the token failed: ${error.runtimeType}');
    }
  }

  Future<void> _register(String token) async {
    try {
      await register(token);
      _trace('the server was told');
    } on Object catch (error) {
      // Not sent this time; see above.
      _trace('telling the server failed: ${error.runtimeType}');
    }
  }
}
