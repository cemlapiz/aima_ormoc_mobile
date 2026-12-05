import 'package:url_launcher/url_launcher.dart';

/// Whether the app will open [uri] outside itself: a web link, or a phone number to call (`tel:`, which only opens the
/// dialer for the donor to confirm). Anything else (a `file:`, `intent:`, `sms:` or custom scheme) is refused, so a link
/// can never be used to start something the donor did not expect.
bool isOpenableLink(Uri uri) {
  if (uri.scheme == 'https' || uri.scheme == 'http') return uri.host.isNotEmpty;
  if (uri.scheme == 'tel') return uri.path.isNotEmpty;
  return false;
}

/// Opens [uri] in the phone's own app for it (the maps app, the browser, the dialer). Returns false when the link is
/// refused or nothing on the phone can open it.
Future<bool> openExternalLink(Uri uri) async {
  if (!isOpenableLink(uri)) return false;
  try {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } on Object {
    return false;
  }
}
