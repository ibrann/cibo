import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Paints subtle topographic contour lines and elevation rings used on the
/// Splash screen and Explore basin map card.
class TopoBackgroundPainter extends CustomPainter {
  const TopoBackgroundPainter({
    this.lineColor = AppColors.topoLine,
    this.showGrid = false,
    this.showRings = true,
  });

  final Color lineColor;
  final bool showGrid;
  final bool showRings;

  @override
  void paint(Canvas canvas, Size size) {
    if (showGrid) {
      final gridPaint = Paint()
        ..color = Colors.white.withOpacity(0.05)
        ..strokeWidth = 0.8;
      for (var i = 1; i < 6; i++) {
        final x = size.width * i / 6;
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
      }
      for (var i = 1; i < 4; i++) {
        final y = size.height * i / 4;
        canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
      }
    }

    final paint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    if (showRings) {
      // Top-right and bottom-left subtle contour circles
      final topCenter = Offset(size.width * 0.82, size.height * 0.17);
      canvas.drawCircle(topCenter, size.width * 0.10, paint);
      canvas.drawCircle(topCenter, size.width * 0.16, paint);

      final bottomCenter = Offset(size.width * 0.18, size.height * 0.80);
      canvas.drawCircle(bottomCenter, size.width * 0.14, paint);
    }

    // Flowing contour waves
    final bands = showGrid
        ? [0.30, 0.50, 0.72]
        : [0.13, 0.19, 0.25, 0.30, 0.72, 0.78, 0.84, 0.89];

    for (var i = 0; i < bands.length; i++) {
      final baseY = size.height * bands[i];
      final amp = showGrid ? 14.0 : 12.0 + (i % 3) * 3.0;
      final path = Path()..moveTo(0, baseY);
      path.cubicTo(
        size.width * 0.28,
        baseY + (i.isEven ? amp : -amp),
        size.width * 0.65,
        baseY + (i.isEven ? -amp : amp),
        size.width,
        baseY + (i.isEven ? amp * 0.3 : -amp * 0.3),
      );
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant TopoBackgroundPainter oldDelegate) =>
      oldDelegate.lineColor != lineColor ||
      oldDelegate.showGrid != showGrid ||
      oldDelegate.showRings != showRings;
}
