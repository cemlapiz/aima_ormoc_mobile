import 'package:qr/qr.dart';

/// A real QR code for an identifier (R8.1, R8.2), drawn the way the web's `MarkedQrCode` draws it, so a code reads the same
/// wherever it is shown: the text encoded as given, the highest error correction (level H), a 2-square quiet border, and
/// room in the middle for the system's logo: a white backing one square wider all round, then the logo, 7 squares. The
/// high correction is what lets a scanner read past the logo. For a 36-character id the code is 37 squares a side, and the
/// logo covers about a twentieth of it and stays clear of the three corner squares.
class QrMatrix {
  QrMatrix(String data)
    : _image = QrImage(
        QrCode(
          payload: QrPayload.fromString(data),
          errorCorrectLevel: QrErrorCorrectLevel.high,
        ),
      );

  /// The quiet border on every side, in squares.
  static const quietModules = 2;

  /// The logo's side, in squares, and the white backing one square wider all round.
  static const markModules = 7;
  static const backingModules = markModules + 2;

  final QrImage _image;

  /// The code's own squares along one side, without the border.
  int get modules => _image.moduleCount;

  /// The whole picture's squares along one side, border included.
  int get side => modules + 2 * quietModules;

  /// Where the logo starts, and where its white backing starts, counted from the picture's corner (the same in both
  /// directions: both are centred).
  int get markStart => (side - markModules) ~/ 2;
  int get backingStart => (side - backingModules) ~/ 2;

  /// Whether the square at [row], [column] (counted from the picture's corner, border included) is dark. The border and
  /// the logo's backing are never dark.
  bool isDark(int row, int column) {
    final r = row - quietModules;
    final c = column - quietModules;
    if (r < 0 || c < 0 || r >= modules || c >= modules) return false;
    if (_inBacking(row, column)) return false;
    return _image.isDark(r, c);
  }

  bool _inBacking(int row, int column) =>
      row >= backingStart &&
      row < backingStart + backingModules &&
      column >= backingStart &&
      column < backingStart + backingModules;
}
