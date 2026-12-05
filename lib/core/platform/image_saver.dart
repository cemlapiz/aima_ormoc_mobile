import 'dart:typed_data';

import 'package:gal/gal.dart';

/// Saves [png] to the phone's photo gallery so the donor can show it offline.
/// Returns false when the platform refused or has no gallery.
Future<bool> savePngToGallery(Uint8List png, {required String name}) async {
  try {
    await Gal.putImageBytes(png, name: name);
    return true;
  } on Object {
    return false;
  }
}
