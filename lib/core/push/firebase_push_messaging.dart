import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import 'push_messaging.dart';

/// Starts Firebase from the project file the Android build bakes in (android/app/google-services.json, never committed)
/// and returns the push service, or [NoPushMessaging] when that fails: a phone without Google services, or a build made
/// without the file. The app works the same without push.
Future<PushMessaging> startFirebasePush() async {
  if (!supportsPush) return const NoPushMessaging();
  try {
    await Firebase.initializeApp();
    return FirebasePushMessaging(FirebaseMessaging.instance);
  } on Object catch (error) {
    // In the phone's log only: why push is off for this run (no Google services, or a build without the project file).
    debugPrint('push: Firebase did not start: ${error.runtimeType}');
    return const NoPushMessaging();
  }
}

/// Firebase Cloud Messaging through the `firebase_messaging` plugin. The server sends notification messages, which the
/// phone shows itself when the app is closed, so no code has to run in the background.
class FirebasePushMessaging implements PushMessaging {
  FirebasePushMessaging(this._messaging);

  final FirebaseMessaging _messaging;

  PushPermission _map(AuthorizationStatus status) => switch (status) {
    AuthorizationStatus.authorized ||
    AuthorizationStatus.provisional => PushPermission.granted,
    AuthorizationStatus.notDetermined => PushPermission.notAsked,
    AuthorizationStatus.denied ||
    AuthorizationStatus.deniedPermanently => PushPermission.denied,
  };

  @override
  Future<PushPermission> permission() async =>
      _map((await _messaging.getNotificationSettings()).authorizationStatus);

  @override
  Future<PushPermission> askPermission() async =>
      _map((await _messaging.requestPermission()).authorizationStatus);

  // The classic registration token, not the Installation ID that `register()` and `onRegistered` give (firebase_messaging
  // 17 marks these three as deprecated for it): the server sends through the HTTP v1 API to a registration token, which
  // is what these return.
  @override
  // ignore: deprecated_member_use
  Future<String?> token() => _messaging.getToken();

  @override
  // ignore: deprecated_member_use
  Stream<String> get tokenRefreshes => _messaging.onTokenRefresh;

  @override
  // ignore: deprecated_member_use
  Future<void> forgetToken() => _messaging.deleteToken();

  PushNotice _notice(RemoteMessage message) =>
      PushNotice(message.data['notification_id']?.toString());

  @override
  Stream<PushNotice> get received => FirebaseMessaging.onMessage.map(_notice);

  @override
  Stream<PushNotice> get opened =>
      FirebaseMessaging.onMessageOpenedApp.map(_notice);

  @override
  Future<PushNotice?> launchedBy() async {
    final message = await _messaging.getInitialMessage();
    return message == null ? null : _notice(message);
  }
}
