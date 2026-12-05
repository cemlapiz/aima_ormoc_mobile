import 'dart:async';

import 'package:flutter/foundation.dart';

import '../core/background/location_refresh_scheduler.dart';

/// When the background location refresh (R2.8, B126b) runs, as one rule: it runs only while the donor is signed in with
/// sharing on and the phone lets the app read their location in the background; in every other case it is stopped.
///
/// The reads and the scheduler are passed in, so the rule is tested without a phone. Failures never surface: if the
/// state cannot be read, the schedule is left as it is.
class LocationRefreshCoordinator {
  LocationRefreshCoordinator({
    required this.scheduler,
    required this.readSharing,
    required this.hasBackgroundAccess,
  });

  final LocationRefreshScheduler scheduler;

  /// Whether the signed-in donor has sharing on, from the server.
  final Future<bool> Function() readSharing;

  /// Whether the phone lets the app read the location in the background.
  final Future<bool> Function() hasBackgroundAccess;

  /// Follows the sign-in: when [isActive] turns true (signed in to the API, past the Terms and any reactivation) the
  /// state is read and the job scheduled or stopped; when it turns false the job is stopped. Called once at start.
  void follow(Listenable signIn, bool Function() isActive) {
    var wasActive = false;
    void check() {
      final active = isActive();
      if (active == wasActive) return;
      wasActive = active;
      unawaited(active ? onSignedIn() : onSignedOut());
    }

    signIn.addListener(check);
    check();
  }

  /// The donor signed in, or the app opened signed in: read the server and the phone, then schedule or stop.
  Future<void> onSignedIn() async {
    try {
      final consented = await readSharing();
      final background = await hasBackgroundAccess();
      await apply(consented: consented, backgroundAllowed: background);
    } on Object {
      // The state could not be read this time; the schedule stays as it is.
    }
  }

  /// The donor signed out, was deactivated or was blocked.
  Future<void> onSignedOut() => scheduler.cancel();

  /// Sharing or the phone's permission changed.
  Future<void> apply({
    required bool consented,
    required bool backgroundAllowed,
  }) => consented && backgroundAllowed
      ? scheduler.schedule()
      : scheduler.cancel();
}
