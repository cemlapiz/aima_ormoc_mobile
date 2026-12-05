import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

/// Why the phone could not give a position. The app tells the donor in words (the view-model) and never carries the
/// plugin's own errors further.
enum PositionFailure {
  /// The donor did not allow location access.
  denied,

  /// Location access is blocked for the app; only the phone's settings can allow it.
  deniedForever,

  /// The phone's location services are off.
  servicesOff,

  /// The phone could not work out a position (no signal, or it took too long).
  unavailable,
}

class PositionException implements Exception {
  const PositionException(this.failure);

  final PositionFailure failure;
}

/// A position as the phone reports it. It is passed on to the server once and never kept, logged or shown (R2.8: only
/// the nearest barangay is stored, by the server).
typedef DevicePosition = ({double latitude, double longitude});

/// Where a position comes from. A seam, so the sharing flow is tested without a phone.
abstract interface class PositionProvider {
  /// One position, asking the donor for location access when the phone has not been told yet. Throws
  /// [PositionException].
  Future<DevicePosition> current();

  /// Whether the phone currently lets the app read its location. False once the donor has taken the permission away, so
  /// the toggle is not left saying "on" while nothing is shared.
  Future<bool> isAllowed();

  /// Opens the phone's settings for this app, where the donor can allow location again.
  Future<void> openSettings();

  /// Whether the phone lets the app read the location while it is closed ("Allow all the time"), which the automatic
  /// refresh needs (R2.8, B126b).
  Future<bool> hasBackgroundAccess();

  /// Asks for that access: on iOS the prompt is raised to "Always"; on Android it has to be granted in the phone's
  /// settings, which are opened.
  Future<void> requestBackgroundAccess();
}

/// The phone's own location, through the platform plugin. Approximate is enough: the server keeps the nearest barangay.
class DevicePositionProvider implements PositionProvider {
  const DevicePositionProvider();

  @override
  Future<bool> isAllowed() async {
    try {
      final permission = await Geolocator.checkPermission();
      return permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always;
    } on Object {
      return false;
    }
  }

  @override
  Future<bool> hasBackgroundAccess() async {
    try {
      return await Geolocator.checkPermission() == LocationPermission.always;
    } on Object {
      return false;
    }
  }

  @override
  Future<void> requestBackgroundAccess() async {
    try {
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        await Geolocator.requestPermission();
      } else {
        await Geolocator.openAppSettings();
      }
    } on Object {
      // Nothing more to do; the donor can open the phone's settings themselves.
    }
  }

  @override
  Future<void> openSettings() async {
    try {
      await Geolocator.openAppSettings();
    } on Object {
      // Nothing more to do; the donor can open the phone's settings themselves.
    }
  }

  @override
  Future<DevicePosition> current() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw const PositionException(PositionFailure.servicesOff);
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      switch (permission) {
        case LocationPermission.denied:
          throw const PositionException(PositionFailure.denied);
        case LocationPermission.deniedForever:
          throw const PositionException(PositionFailure.deniedForever);
        case LocationPermission.whileInUse:
        case LocationPermission.always:
        case LocationPermission.unableToDetermine:
          break;
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 20),
        ),
      );
      return (latitude: position.latitude, longitude: position.longitude);
    } on PositionException {
      rethrow;
    } on PermissionDeniedException {
      throw const PositionException(PositionFailure.denied);
    } on LocationServiceDisabledException {
      throw const PositionException(PositionFailure.servicesOff);
    } on Object {
      // A timeout or any other failure of the plugin: the donor is told to try again, never the plugin's text.
      throw const PositionException(PositionFailure.unavailable);
    }
  }
}
