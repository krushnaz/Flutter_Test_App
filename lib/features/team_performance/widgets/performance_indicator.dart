import 'dart:math' as math;

import 'package:flutter/material.dart';

class PerformanceIndicator extends StatelessWidget {
  final int total;
  final int open;
  final int overdue;
  final int closed;

  const PerformanceIndicator({
    super.key,
    required this.total,
    required this.open,
    required this.overdue,
    required this.closed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 180,
      child: CustomPaint(
        painter: _PerformancePainter(
          total: total,
          open: open,
          overdue: overdue,
          closed: closed,
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$total',
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111111),
                  height: 1,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Tasks',
                style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PerformancePainter extends CustomPainter {
  final int total;
  final int open;
  final int overdue;
  final int closed;

  _PerformancePainter({
    required this.total,
    required this.open,
    required this.overdue,
    required this.closed,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (total <= 0) {
      _drawEmpty(canvas, size);
      return;
    }

    final center = Offset(size.width / 2, size.height / 2);

    final radius = math.min(size.width, size.height) / 2 - 14;

    const strokeWidth = 12.0;

    final rect = Rect.fromCircle(center: center, radius: radius);

    final values = [open, overdue, closed];

    final colors = [
      const Color(0xFFFFC83D),
      const Color(0xFFFF1717),
      const Color(0xFF4B8B35),
    ];

    double startAngle = -math.pi / 2;

    for (var i = 0; i < values.length; i++) {
      final value = values[i];

      if (value <= 0) {
        continue;
      }

      final sweepAngle = (value / total) * math.pi * 2;

      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(rect, startAngle, sweepAngle - 0.06, false, paint);

      startAngle += sweepAngle;
    }
  }

  void _drawEmpty(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE4E4E4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12;

    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      math.min(size.width, size.height) / 2 - 14,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _PerformancePainter oldDelegate) {
    return oldDelegate.total != total ||
        oldDelegate.open != open ||
        oldDelegate.overdue != overdue ||
        oldDelegate.closed != closed;
  }
}
