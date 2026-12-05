import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:aima_ormoc_mobile/ui/core/donor_qr_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zxing2/qrcode.dart';

void main() {
  testWidgets(
    'what the donor QR widget actually paints, logo included, scans back as the donor id (R8.1)',
    (tester) async {
      const id = '9b2f6c1e-3d4a-4f5b-8a7c-1e2d3c4b5a69';
      final key = GlobalKey();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: RepaintBoundary(
                key: key,
                child: const DonorQrWidget(donorId: id, size: 300),
              ),
            ),
          ),
        ),
      );
      // The logo is an asset: let it load before the picture is taken.
      await tester.runAsync(() async {
        final element = tester.element(find.byType(Image));
        final image = element.widget as Image;
        await precacheImage(image.image, element);
      });
      await tester.pump();

      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final picture = await tester.runAsync(
        () => boundary.toImage(pixelRatio: 3),
      );
      final bytes = (await tester.runAsync(
        () => picture!.toByteData(format: ui.ImageByteFormat.rawRgba),
      ))!;

      // RGBA bytes to the ARGB integers the reader takes.
      final rgba = bytes.buffer.asUint8List();
      final pixels = Int32List(picture!.width * picture.height);
      for (var i = 0; i < pixels.length; i++) {
        pixels[i] =
            (rgba[i * 4 + 3] << 24) |
            (rgba[i * 4] << 16) |
            (rgba[i * 4 + 1] << 8) |
            rgba[i * 4 + 2];
      }
      final bitmap = BinaryBitmap(
        GlobalHistogramBinarizer(
          RGBLuminanceSource(picture.width, picture.height, pixels),
        ),
      );

      expect(QRCodeReader().decode(bitmap).text, id);
    },
  );
}
