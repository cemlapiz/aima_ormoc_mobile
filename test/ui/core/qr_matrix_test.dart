import 'dart:typed_data';

import 'package:aima_ormoc_mobile/ui/core/qr_matrix.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zxing2/qrcode.dart';

const _donorId = '9b2f6c1e-3d4a-4f5b-8a7c-1e2d3c4b5a69';

/// The code as a picture a scanner would see: each square [scale] pixels, the quiet border around it, the white backing
/// in the middle, and the logo's square painted [markDark] (black, the worst case for a logo with a lot of ink) or left
/// white.
Result _scan(QrMatrix matrix, {required bool markDark, int scale = 8}) {
  final side = matrix.side * scale;
  final pixels = Int32List(side * side);
  for (var y = 0; y < side; y++) {
    for (var x = 0; x < side; x++) {
      final row = y ~/ scale;
      final column = x ~/ scale;
      final inMark =
          row >= matrix.markStart &&
          row < matrix.markStart + QrMatrix.markModules &&
          column >= matrix.markStart &&
          column < matrix.markStart + QrMatrix.markModules;
      final dark = inMark ? markDark : matrix.isDark(row, column);
      pixels[y * side + x] = dark ? 0xFF000000 : 0xFFFFFFFF;
    }
  }
  final bitmap = BinaryBitmap(
    GlobalHistogramBinarizer(RGBLuminanceSource(side, side, pixels)),
  );
  return QRCodeReader().decode(bitmap);
}

void main() {
  group('The donor QR code is a real QR code (R8.1)', () {
    test('it reads back as the donor id, with the logo in the middle', () {
      final matrix = QrMatrix(_donorId);

      // Staff scan it with a handheld scanner: whatever the logo's own ink, the code still reads.
      expect(_scan(matrix, markDark: false).text, _donorId);
      expect(_scan(matrix, markDark: true).text, _donorId);
    });

    test(
      'it is the same code every time, and each id reads back as itself',
      () {
        // The old drawing was built from the text's hash code, which is not even the same on the next start of the app.
        List<bool> squares(QrMatrix matrix) => [
          for (var r = 0; r < matrix.side; r++)
            for (var c = 0; c < matrix.side; c++) matrix.isDark(r, c),
        ];

        expect(squares(QrMatrix(_donorId)), squares(QrMatrix(_donorId)));

        const other = 'aaaaaaaa-0000-4000-8000-000000000001';
        expect(squares(QrMatrix(other)), isNot(squares(QrMatrix(_donorId))));
        expect(_scan(QrMatrix(other), markDark: false).text, other);
      },
    );

    test('it is drawn as the web draws it: the highest error correction, a quiet border and a logo square in the middle', () {
      final matrix = QrMatrix(_donorId);

      // A 36-character id at the highest correction level is 37 squares a side; with the 2-square border, 41.
      expect(matrix.modules, 37);
      expect(QrMatrix.quietModules, 2);
      expect(matrix.side, 41);
      // The logo is 7 squares on a white backing one square wider all round, centred.
      expect(QrMatrix.markModules, 7);
      expect(QrMatrix.backingModules, 9);
      expect(matrix.markStart, (41 - 7) ~/ 2);
      expect(matrix.backingStart, (41 - 9) ~/ 2);
    });

    test('the quiet border and the backing are white, and the logo stays clear of the three corner squares', () {
      final matrix = QrMatrix(_donorId);

      for (var i = 0; i < matrix.side; i++) {
        expect(matrix.isDark(0, i), isFalse);
        expect(matrix.isDark(i, matrix.side - 1), isFalse);
      }
      for (var r = matrix.backingStart; r < matrix.backingStart + 9; r++) {
        for (var c = matrix.backingStart; c < matrix.backingStart + 9; c++) {
          expect(matrix.isDark(r, c), isFalse);
        }
      }
      // The corner squares (7 wide, with their quiet border) lie outside the backing.
      expect(matrix.backingStart, greaterThan(2 + 7));
      expect(matrix.backingStart + 9, lessThan(matrix.side - 2 - 7));
    });
  });
}
