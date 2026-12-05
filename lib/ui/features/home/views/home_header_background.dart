import 'dart:math' as math;

import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/app_theme.dart';

/// Paints the reference pattern behind the entire header, including its toolbar.
class HomeHeaderBackground extends StatelessWidget {
  const HomeHeaderBackground({
    super.key,
    required this.child,
    this.theme,
    this.background,
    this.pattern,
  });

  final Widget child;
  final M3EThemeData? theme;

  /// Overrides for screens that reuse the pattern on a different surface
  /// (the donor QR page paints it on the primary color).
  final Color? background;
  final Color? pattern;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme;
    final colors = HomeHeaderColors.fromTheme(theme ?? M3ETheme.of(context));
    final body = ColoredBox(
      color: background ?? colors.background,
      child: ClipRect(
        child: CustomPaint(
          painter: _HeaderPatternPainter(pattern ?? colors.pattern),
          child: child,
        ),
      ),
    );
    return theme == null ? body : M3ETheme(data: theme, child: body);
  }
}

class _HeaderPatternPainter extends CustomPainter {
  const _HeaderPatternPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // Reference artboard: one 168 x 363 panel, excluding the gutter.
    canvas.save();
    final scale = math.max(size.width / 168, size.height / 363);
    canvas.translate((size.width - 168 * scale) / 2, 0);
    canvas.scale(scale);
    final paint = Paint()..color = color;
    canvas.drawPath(
      Path()
        ..moveTo(0, 38)
        ..cubicTo(17, 29, 32, 42, 30, 64)
        ..cubicTo(46, 63, 51, 78, 45, 90)
        ..cubicTo(70, 91, 70, 119, 51, 130)
        ..cubicTo(53, 148, 38, 153, 26, 145)
        ..cubicTo(21, 158, 10, 158, 0, 153)
        ..lineTo(0, 170)
        ..close(),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(168, 0)
        ..lineTo(134, 62)
        ..cubicTo(120, 88, 138, 89, 168, 88)
        ..close(),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(168, 151)
        ..cubicTo(127, 158, 94, 198, 94, 235)
        ..quadraticBezierTo(94, 251, 111, 251)
        ..lineTo(168, 251)
        ..close(),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, 248)
        ..cubicTo(61, 242, 81, 299, 30, 321)
        ..cubicTo(52, 329, 62, 346, 59, 363)
        ..lineTo(0, 363)
        ..close(),
      paint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_HeaderPatternPainter oldDelegate) =>
      color != oldDelegate.color;
}
