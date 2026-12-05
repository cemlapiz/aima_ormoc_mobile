import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';

/// The name of the one periodic job that refreshes a consenting donor's location (R2.8, B126b). It is also the iOS
/// BGTaskScheduler identifier, so it must match Info.plist and AppDelegate.
const locationRefreshTaskName = 'aima-location-refresh';

/// How often the job asks to run. The phone decides when it really runs (Android at best every 15 minutes, and later
/// with battery saving; iOS far less often), and the server stores at most one location an hour either way.
const locationRefreshInterval = Duration(hours: 1);

/// Starts and stops the periodic background job. A seam, so the rules for when to run are tested without a phone.
abstract interface class LocationRefreshScheduler {
  /// Makes sure the job is scheduled; a job already scheduled is left as it is.
  Future<void> schedule();

  /// Stops the job.
  Future<void> cancel();
}

/// Whether this phone runs the background job at all: Android and iOS. The web, desktop and tests do not.
bool get supportsBackgroundLocationRefresh =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

/// The background job through the `workmanager` plugin.
class WorkmanagerLocationRefreshScheduler implements LocationRefreshScheduler {
  const WorkmanagerLocationRefreshScheduler();

  @override
  Future<void> schedule() async {
    if (!supportsBackgroundLocationRefresh) return;
    try {
      await Workmanager().registerPeriodicTask(
        locationRefreshTaskName,
        locationRefreshTaskName,
        frequency: locationRefreshInterval,
        existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
        constraints: Constraints(networkType: NetworkType.connected),
      );
    } on Object {
      // Scheduling is best effort; the donor is not told, and the next sign-in or toggle tries again.
    }
  }

  @override
  Future<void> cancel() async {
    if (!supportsBackgroundLocationRefresh) return;
    try {
      await Workmanager().cancelByUniqueName(locationRefreshTaskName);
    } on Object {
      // Nothing to cancel, or the plugin is not ready.
    }
  }
}

/// For the demo, the web and tests: nothing is scheduled.
class NoLocationRefreshScheduler implements LocationRefreshScheduler {
  const NoLocationRefreshScheduler();

  @override
  Future<void> schedule() async {}

  @override
  Future<void> cancel() async {}
}
