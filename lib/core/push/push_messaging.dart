import 'package:flutter/foundation.dart';

/// Whether the phone lets the app show notifications: [notAsked] until the donor has been asked once, then their answer.
enum PushPermission { notAsked, granted, denied }

/// A push as the app sees it. It carries no notice text (R6.1): only which notification it is for, to open the list.
class PushNotice {
  const PushNotice(this.notificationId);

  final String? notificationId;
}

/// How the app talks to the push service (Firebase Cloud Messaging), as a seam so the rules for when to register the
/// phone are tested without one (R6.1, B176).
abstract interface class PushMessaging {
  /// The phone's answer so far, without asking.
  Future<PushPermission> permission();

  /// Shows the phone's own question (Android 13 and up) and returns the answer.
  Future<PushPermission> askPermission();

  /// The push service's address for this phone, or null when it has none yet.
  Future<String?> token();

  /// A new address, when the push service changes the phone's.
  Stream<String> get tokenRefreshes;

  /// Drops this phone's address at the push service, so a later sign-in on it is given a fresh one.
  Future<void> forgetToken();

  /// A push that arrived while the app is open: Android does not show it, so the app refreshes its list instead.
  Stream<PushNotice> get received;

  /// A push the donor tapped while the app was open in the background.
  Stream<PushNotice> get opened;

  /// The push the donor tapped to open the app from closed, if that is how it was opened.
  Future<PushNotice?> launchedBy();
}

/// Whether this phone can be pushed to by this app at all: Android only. The web, desktop and iPhone have no push (B176).
bool get supportsPush =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

/// Used where there is no push: the demo build on a computer, a phone without Google services, or Firebase not set up.
class NoPushMessaging implements PushMessaging {
  const NoPushMessaging();

  @override
  Future<PushPermission> permission() async => PushPermission.denied;

  @override
  Future<PushPermission> askPermission() async => PushPermission.denied;

  @override
  Future<String?> token() async => null;

  @override
  Stream<String> get tokenRefreshes => const Stream.empty();

  @override
  Future<void> forgetToken() async {}

  @override
  Stream<PushNotice> get received => const Stream.empty();

  @override
  Stream<PushNotice> get opened => const Stream.empty();

  @override
  Future<PushNotice?> launchedBy() async => null;
}
