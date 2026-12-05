import 'package:dio/dio.dart';

import '../platform/device_position.dart';

/// How one run of the background location refresh ended (R2.8, B126b). Nothing here is shown to the donor.
enum RefreshOutcome {
  /// The position was sent. (The server stores one an hour and ignores a sooner one without saying so.)
  reported,

  /// There is no sign-in to report with, or the server no longer accepts it (401, 403): stop for good.
  signedOut,

  /// The server says sharing is off: stop for good.
  notSharing,

  /// The phone no longer lets the app read its location. Left as it is; the donor may allow it again.
  noAccess,

  /// The phone could not give a position this time. Tried again at the next run.
  noPosition,

  /// The server could not be reached, or asked to slow down. Tried again at the next run.
  retryLater,

  /// The server refused this position (for example outside the Philippines). Ignored.
  rejected,
}

extension RefreshOutcomeStops on RefreshOutcome {
  /// The job should cancel its schedule: there is nothing more it may do until the donor signs in or turns sharing on.
  bool get stopsTheJob =>
      this == RefreshOutcome.signedOut || this == RefreshOutcome.notSharing;
}

/// One run of the automatic location refresh (R2.8): read the position once and report it, silently.
///
/// It decides nothing about timing, which is the server's (at most one stored an hour, B125), and it never retries a
/// write. It never raises: every failure becomes an [RefreshOutcome]. The position is passed to [report] and then
/// forgotten: it is not stored, returned, logged or put in an error.
class LocationRefreshJob {
  const LocationRefreshJob({
    required this.hasSignIn,
    required this.positions,
    required this.report,
  });

  /// Whether a token and a device id are saved to report with.
  final Future<bool> Function() hasSignIn;
  final PositionProvider positions;

  /// Sends the position; throws [DioException] when the server refuses or cannot be reached.
  final Future<bool> Function(double latitude, double longitude) report;

  Future<RefreshOutcome> run() async {
    try {
      if (!await hasSignIn()) return RefreshOutcome.signedOut;
      if (!await positions.isAllowed()) return RefreshOutcome.noAccess;

      final DevicePosition position;
      try {
        position = await positions.current();
      } on PositionException {
        return RefreshOutcome.noPosition;
      }

      final consented = await report(position.latitude, position.longitude);
      return consented ? RefreshOutcome.reported : RefreshOutcome.notSharing;
    } on DioException catch (error) {
      return _classify(error);
    } on Object {
      // Anything unforeseen: nothing was reported, and nothing is said.
      return RefreshOutcome.retryLater;
    }
  }

  RefreshOutcome _classify(DioException error) {
    final status = error.response?.statusCode;
    if (status == 401 || status == 403) return RefreshOutcome.signedOut;
    if (status == 422) {
      final data = error.response?.data;
      final errors = data is Map ? data['errors'] : null;
      // The report endpoint says `consent` when sharing is not turned on; a refused position says `latitude` or
      // `longitude`.
      if (errors is Map && errors.containsKey('consent')) {
        return RefreshOutcome.notSharing;
      }
      return RefreshOutcome.rejected;
    }
    return RefreshOutcome.retryLater;
  }
}
