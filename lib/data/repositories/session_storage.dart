import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Where the donor's token and device id are kept, shared by the app and the background location job (B126b).
///
/// On iOS the keychain items are readable after the phone's first unlock, not only while it is unlocked, so the
/// background job can read the token when the phone is locked (owner, 2026-11-07). It is a small trade-off: the token
/// is available while the phone is locked, after the first unlock. An iPhone signed in before this change has its
/// token under the older setting and signs in again once.
const sessionSecureStorage = FlutterSecureStorage(
  iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
);

const deviceIdStorageKey = 'aima_device_id';
const accessTokenStorageKey = 'aima_access_token';
const donorSessionStorageKey = 'aima_donor_session';
