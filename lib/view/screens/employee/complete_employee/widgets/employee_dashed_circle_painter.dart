import 'dart:math' as math;

import 'package:flutter/material.dart';

class EmployeeDashedCirclePainter extends CustomPainter {
  const EmployeeDashedCirclePainter({
    required this.color,
    this.strokeWidth = 1.6,
    this.dashCount = 24,
    this.gapFraction = 0.35,
  });

  final Color color;
  final double strokeWidth;
  final int dashCount;
  final double gapFraction;

  @override
  void paint(final Canvas canvas, final Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Rect rect = Offset.zero & size;
    final Rect deflated = rect.deflate(strokeWidth / 2);
    final double sweepPerSegment = (2 * math.pi) / dashCount;
    final double dashSweep = sweepPerSegment * (1 - gapFraction);

    for (int index = 0; index < dashCount; index++) {
      final double startAngle = index * sweepPerSegment;
      canvas.drawArc(deflated, startAngle, dashSweep, false, paint);
    }
  }

  @override
  bool shouldRepaint(covariant final EmployeeDashedCirclePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dashCount != dashCount ||
        oldDelegate.gapFraction != gapFraction;
  }
}
