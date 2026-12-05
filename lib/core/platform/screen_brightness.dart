import 'package:screen_brightness/screen_brightness.dart';

/// Raises this app's screen to full brightness so a QR can be scanned in a dim
/// room. Returns false where the platform has no brightness control (web,
/// desktop, or a test without the plugin).
Future<bool> boostScreenBrightness() async {
  try {
    await ScreenBrightness.instance.setApplicationScreenBrightness(1);
    return true;
  } on Object {
    return false;
  }
}

/// Hands brightness back to the system setting after the QR closes.
Future<void> restoreScreenBrightness() async {
  try {
    await ScreenBrightness.instance.resetApplicationScreenBrightness();
  } on Object {
    // Nothing to restore: the platform never took control of brightness.
  }
}
