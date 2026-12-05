import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../../core/background/location_refresh_scheduler.dart';
import '../../../../core/network/api_errors.dart';
import '../../../../core/platform/device_position.dart';

/// What the donor is told after an action, and whether it went through.
typedef SharingResult = ({String message, bool ok});

/// Live location sharing (R2.4, R2.8) as a plain toggle (owner, 2026-11-07): on or off, with nothing about where the
/// donor is, when it was shared, or whether it is already sharing.
///
/// Turning it on asks the phone for a position first and records consent only once there is one, so a refused
/// permission leaves sharing off. (The web records consent first and keeps it when the browser refuses.) Then the
/// position is reported once and forgotten: the server keeps the nearest barangay, at most one an hour, and the
/// position is never held here in state, in a message or in a log. The donor does not update by hand: while sharing is
/// on and the phone lets the app read the location in the background, a background job refreshes it (B126b); the
/// schedule starts when sharing is on with that access and stops otherwise. One action at a time.
///
/// While sharing is on but the phone does not let the app keep reading the location, [needsPermission] is true, so the
/// screen can say so rather than leave the toggle saying "on" while nothing is refreshed.
///
/// After a change reaches the server the switch rests for [restAfterChange] (two seconds, owner, 2026-11-16, B144): the
/// server allows two changes in two seconds, so a donor tapping cannot reach its limit and meet an error. The rest counts
/// as busy, so the screen disables the switch the way it does while a change is on its way.
class LocationSharingViewModel extends ChangeNotifier {
  LocationSharingViewModel({
    required this.loadSharing,
    required this.setConsent,
    required this.report,
    required this.positions,
    this.scheduler = const NoLocationRefreshScheduler(),
    this.restAfterChange = defaultRest,
  });

  /// How long the switch rests after a change.
  static const defaultRest = Duration(seconds: 2);

  final Future<bool> Function() loadSharing;
  final Future<bool> Function(bool consented) setConsent;
  final Future<bool> Function(double latitude, double longitude) report;
  final PositionProvider positions;
  final LocationRefreshScheduler scheduler;
  final Duration restAfterChange;

  bool? _consented;
  bool _locationAllowed = true;
  bool _backgroundAllowed = false;
  bool _explainBackground = false;
  bool _isLoading = false;
  bool _failed = false;
  bool _isBusy = false;
  bool _isResting = false;
  Timer? _restTimer;

  /// Whether sharing is on; null until it has been read.
  bool? get consented => _consented;
  bool get isLoading => _isLoading;
  bool get failed => _failed;

  /// An action is on its way, or the switch is resting after a change.
  bool get isBusy => _isBusy || _isResting;

  /// Sharing is on, but the phone does not let the app keep reading the location, so it will not be refreshed.
  bool get needsPermission =>
      (_consented ?? false) && !(_locationAllowed && _backgroundAllowed);

  /// Sharing has just been turned on without access in the background: the screen explains how to allow it, once.
  bool get shouldExplainBackground => _explainBackground;

  Future<void> load() async {
    _isLoading = true;
    _failed = false;
    notifyListeners();
    try {
      _consented = await loadSharing();
      _locationAllowed = await positions.isAllowed();
      _backgroundAllowed = await positions.hasBackgroundAccess();
      await _syncSchedule();
    } on Object {
      _failed = true;
    }
    _isLoading = false;
    notifyListeners();
  }

  /// Reads the phone's permission again, for when the donor comes back from the phone's settings.
  Future<void> refreshPermission() async {
    final allowed = await positions.isAllowed();
    final background = await positions.hasBackgroundAccess();
    if (allowed == _locationAllowed && background == _backgroundAllowed) return;
    _locationAllowed = allowed;
    _backgroundAllowed = background;
    await _syncSchedule();
    notifyListeners();
  }

  Future<void> openSettings() => positions.openSettings();

  /// Asks the phone to let the app read the location in the background, after the screen explained why.
  Future<void> allowBackground() async {
    _explainBackground = false;
    await positions.requestBackgroundAccess();
    await refreshPermission();
    notifyListeners();
  }

  /// The donor has seen the explanation and chose not to allow it now.
  void dismissBackgroundExplanation() {
    _explainBackground = false;
    notifyListeners();
  }

  /// Turns sharing on: a position from the phone first, then consent, then the report.
  Future<SharingResult?> turnOn() async {
    if (isBusy || (_consented ?? false)) return null;
    _isBusy = true;
    notifyListeners();
    try {
      final DevicePosition position;
      try {
        position = await positions.current();
      } on PositionException catch (error) {
        return (message: _positionMessage(error.failure), ok: false);
      }
      _locationAllowed = true;

      try {
        _consented = await setConsent(true);
      } on ApiActionException catch (error) {
        return (message: error.message, ok: false);
      } finally {
        _startRest();
      }

      _backgroundAllowed = await positions.hasBackgroundAccess();
      await _syncSchedule();
      // Without background access the first location is kept but it will not be refreshed: say how to allow it.
      _explainBackground = !_backgroundAllowed;

      try {
        await report(position.latitude, position.longitude);
      } on ApiActionException catch (error) {
        // Consent is recorded but no location is stored yet; the refresh tries again later.
        return (
          message:
              'Location sharing is on, but your location was not shared: ${error.message}',
          ok: false,
        );
      }
      return (message: 'Location sharing is on.', ok: true);
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  /// Withdraws consent; the server deletes the shared location, and the background job stops.
  Future<SharingResult?> turnOff() async {
    if (isBusy || !(_consented ?? false)) return null;
    _isBusy = true;
    notifyListeners();
    try {
      try {
        _consented = await setConsent(false);
      } on ApiActionException catch (error) {
        return (message: error.message, ok: false);
      } finally {
        _startRest();
      }
      _explainBackground = false;
      await _syncSchedule();
      return (
        message: 'Consent withdrawn. Live location tracking is no longer active for your donor account.',
        ok: true,
      );
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  /// The switch rests from the moment a change has reached the server, refused or not, since a refusal counted too.
  void _startRest() {
    if (restAfterChange <= Duration.zero) return;
    _isResting = true;
    _restTimer?.cancel();
    _restTimer = Timer(restAfterChange, () {
      _isResting = false;
      _restTimer = null;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _restTimer?.cancel();
    super.dispose();
  }

  /// The one rule for the background job: scheduled only while sharing is on and the phone allows it in the background.
  Future<void> _syncSchedule() async {
    try {
      if ((_consented ?? false) && _locationAllowed && _backgroundAllowed) {
        await scheduler.schedule();
      } else {
        await scheduler.cancel();
      }
    } on Object {
      // Scheduling is best effort and never shown to the donor.
    }
  }

  String _positionMessage(PositionFailure failure) => switch (failure) {
    PositionFailure.denied =>
      'Location access was not allowed, so location sharing stays off.',
    PositionFailure.deniedForever => 'Location access is blocked for this app. Allow it in your phone settings, then try again.',
    PositionFailure.servicesOff =>
      "Turn on your phone's location services, then try again.",
    PositionFailure.unavailable =>
      'Your location could not be read. Try again where you have a signal.',
  };
}
