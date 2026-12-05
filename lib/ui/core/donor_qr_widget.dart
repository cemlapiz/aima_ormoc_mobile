import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'qr_matrix.dart';
import 'top_alert.dart';

/// A QR code display widget (R8.1): the donor's own permanent `donor_accounts.id`, or a request's reference.
///
/// It is a real QR code, drawn as the web's is (see [QrMatrix]): the identifier encoded as given, the highest error
/// correction, and the system's logo in the middle. It encodes nothing mutable and no timestamp. Includes a copy button
/// so donors can still provide their ID if scanning encounters difficulty.
class DonorQrWidget extends StatefulWidget {
  const DonorQrWidget({
    super.key,
    required this.donorId,
    this.size = 200,
    this.label = 'Donor ID',
    this.displayId,
  });

  /// What is encoded (the donor's id, or a request's reference).
  final String donorId;
  final double size;

  /// What the encoded value is called in the copy message.
  final String label;

  /// What is printed under the code when it should not be the whole value (a masked donor id); the copy button still
  /// copies [donorId].
  final String? displayId;

  @override
  State<DonorQrWidget> createState() => _DonorQrWidgetState();
}

class _DonorQrWidgetState extends State<DonorQrWidget> {
  late QrMatrix _matrix = QrMatrix(widget.donorId);

  @override
  void didUpdateWidget(DonorQrWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.donorId != widget.donorId) {
      _matrix = QrMatrix(widget.donorId);
    }
  }

  void _copyToClipboard(BuildContext context) {
    Clipboard.setData(ClipboardData(text: widget.donorId));
    TopAlert.show(
      context,
      '${widget.label} ${widget.donorId} copied to clipboard.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final picture = widget.size - 32;
    final square = picture / _matrix.side;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: widget.size,
          height: widget.size,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: colors.outlineVariant.withValues(alpha: 0.8),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Semantics(
            image: true,
            label: 'QR code for ${widget.label} ${widget.donorId}',
            child: ExcludeSemantics(
              child: SizedBox.square(
                dimension: picture,
                child: Stack(
                  children: [
                    CustomPaint(
                      size: Size.square(picture),
                      painter: _QrPainter(
                        matrix: _matrix,
                        color: const Color(0xFF1B1B1F),
                      ),
                    ),
                    // The logo, on the white the painter left for it in the middle.
                    Positioned(
                      left: square * _matrix.markStart,
                      top: square * _matrix.markStart,
                      width: square * QrMatrix.markModules,
                      height: square * QrMatrix.markModules,
                      child: Image.asset(
                        'assets/images/aima_logo_transparent.png',
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.medium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          constraints: const BoxConstraints(maxWidth: 340),
          decoration: BoxDecoration(
            color: colors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SelectableText(
                    widget.displayId ?? widget.donorId,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      fontFamily: 'monospace',
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                tooltip: 'Copy ${widget.label}',
                icon: const Icon(Icons.copy_rounded, size: 16),
                onPressed: () => _copyToClipboard(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Draws the dark squares of [matrix] as one shape, so no hairline shows between neighbours at any size.
class _QrPainter extends CustomPainter {
  const _QrPainter({required this.matrix, required this.color});

  final QrMatrix matrix;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final square = size.width / matrix.side;
    final path = Path();
    for (var row = 0; row < matrix.side; row++) {
      for (var column = 0; column < matrix.side; column++) {
        if (matrix.isDark(row, column)) {
          path.addRect(
            Rect.fromLTWH(column * square, row * square, square, square),
          );
        }
      }
    }
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _QrPainter oldDelegate) =>
      oldDelegate.matrix != matrix || oldDelegate.color != color;
}
