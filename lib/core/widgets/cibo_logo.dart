import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Custom-painted CIBO & Semut Hitam emblem: twin mountain peaks with an
/// orange inner ridge and a stylized black-ant accent.
class CiboLogo extends StatelessWidget {
  const CiboLogo({
    super.key,
    this.size = 76,
    this.darkSurface = true,
  });

  final double size;
  final bool darkSurface;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: darkSurface ? AppColors.obsidianSurface : AppColors.surface,
        borderRadius: BorderRadius.circular(size * 0.24),
        border: Border.all(
          color: AppColors.primaryOrange,
          width: size >= 60 ? 2.2 : 1.5,
        ),
      ),
      padding: EdgeInsets.all(size * 0.14),
      child: CustomPaint(
        painter: _CiboEmblemPainter(darkSurface: darkSurface),
      ),
    );
  }
}

class _CiboEmblemPainter extends CustomPainter {
  _CiboEmblemPainter({required this.darkSurface});

  final bool darkSurface;

  @override
  void paint(Canvas canvas, Size size) {
    final strokeColor = darkSurface ? Colors.white : AppColors.obsidian;
    final strokeW = size.width * 0.055;

    final mountainPaint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final orangeStroke = Paint()
      ..color = AppColors.primaryOrange
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW * 1.05
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final orangeFill = Paint()..color = AppColors.primaryOrange;
    final bodyFill = Paint()..color = strokeColor;

    // Main twin mountain silhouette
    final mountain = Path()
      ..moveTo(size.width * 0.08, size.height * 0.80)
      ..lineTo(size.width * 0.42, size.height * 0.20)
      ..lineTo(size.width * 0.62, size.height * 0.54)
      ..lineTo(size.width * 0.72, size.height * 0.34)
      ..lineTo(size.width * 0.94, size.height * 0.80)
      ..close();
    canvas.drawPath(mountain, mountainPaint);

    // Inner orange ridge peak
    final innerPeak = Path()
      ..moveTo(size.width * 0.30, size.height * 0.58)
      ..lineTo(size.width * 0.42, size.height * 0.38)
      ..lineTo(size.width * 0.53, size.height * 0.58);
    canvas.drawPath(innerPeak, orangeStroke);

    // Stylized ant icon centered along the base
    final cx = size.width * 0.49;
    final cy = size.height * 0.78;
    final legPaint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW * 0.72
      ..strokeCap = StrokeCap.round;

    // Legs (3 per side)
    canvas.drawLine(Offset(cx - size.width * 0.08, cy - size.height * 0.04),
        Offset(cx - size.width * 0.20, cy - size.height * 0.14), legPaint);
    canvas.drawLine(Offset(cx + size.width * 0.08, cy - size.height * 0.04),
        Offset(cx + size.width * 0.20, cy - size.height * 0.14), legPaint);
    canvas.drawLine(Offset(cx - size.width * 0.08, cy + size.height * 0.01),
        Offset(cx - size.width * 0.22, cy + size.height * 0.03), legPaint);
    canvas.drawLine(Offset(cx + size.width * 0.08, cy + size.height * 0.01),
        Offset(cx + size.width * 0.22, cy + size.height * 0.03), legPaint);
    canvas.drawLine(Offset(cx - size.width * 0.07, cy + size.height * 0.06),
        Offset(cx - size.width * 0.18, cy + size.height * 0.16), legPaint);
    canvas.drawLine(Offset(cx + size.width * 0.07, cy + size.height * 0.06),
        Offset(cx + size.width * 0.18, cy + size.height * 0.16), legPaint);

    // Thorax + head + abdomen
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, cy - size.height * 0.07),
        width: size.width * 0.11,
        height: size.height * 0.11,
      ),
      bodyFill,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, cy + size.height * 0.08),
        width: size.width * 0.17,
        height: size.height * 0.19,
      ),
      orangeFill,
    );
  }

  @override
  bool shouldRepaint(covariant _CiboEmblemPainter oldDelegate) =>
      oldDelegate.darkSurface != darkSurface;
}
