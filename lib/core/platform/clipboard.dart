import 'package:flutter/services.dart';

/// Copies [text] and reports whether the platform accepted the write.
Future<bool> copyTextToClipboard(String text) async {
  try {
    await Clipboard.setData(ClipboardData(text: text));
    return true;
  } on PlatformException {
    return false;
  } on MissingPluginException {
    return false;
  }
}
