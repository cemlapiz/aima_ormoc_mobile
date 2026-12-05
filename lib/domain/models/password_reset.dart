/// The answer to asking for a new password (R1.9): the sentence to show, and how the donor will get it. The app is sent
/// a 6-digit code either way (texted to a mobile number, emailed to an email address, B177), so it tells nothing about
/// whether an account matched.
class PasswordResetAsked {
  const PasswordResetAsked({required this.message, required this.usesCode});

  final String message;

  /// True when a code was sent and the donor types it in the app; false when a link was emailed and is opened in a
  /// browser (the server does not send one to this app now).
  final bool usesCode;
}
