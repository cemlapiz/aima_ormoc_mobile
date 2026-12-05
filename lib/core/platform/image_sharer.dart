import 'dart:typed_data';
import 'dart:ui' show Rect;

import 'package:share_plus/share_plus.dart';

/// Opens the phone's own share sheet with [png] attached, so the donor can save
/// the card to photos or send it. Returns false when nothing on the phone can
/// take it (a desktop or a browser without the share API).
///
/// [origin] anchors the sheet on iPad/Mac; pass the rect of the button that
/// opened it.
Future<bool> sharePng(
  Uint8List png, {
  required String fileName,
  String? text,
  Rect? origin,
}) async {
  try {
    final result = await SharePlus.instance.share(
      ShareParams(
        files: [XFile.fromData(png, mimeType: 'image/png', name: fileName)],
        text: text,
        sharePositionOrigin: origin,
      ),
    );
    return result.status != ShareResultStatus.unavailable;
  } on Object {
    return false;
  }
}
