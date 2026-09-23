import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../data/models/team_member.dart';

class PerformanceMemberCard extends StatelessWidget {
  final TeamMember member;
  final int total;
  final int open;
  final int overdue;
  final int closed;

  const PerformanceMemberCard({
    super.key,
    required this.member,
    required this.total,
    required this.open,
    required this.overdue,
    required this.closed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 220,
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDDE1E6), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _MemberHeader(member: member),

          const SizedBox(height: 4),

          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 6,
                  child: Center(
                    child: _PerformanceRing(
                      total: total,
                      open: open,
                      overdue: overdue,
                      closed: closed,
                    ),
                  ),
                ),

                const SizedBox(width: 4),

                Expanded(
                  flex: 4,
                  child: Center(
                    child: _PerformanceLegend(
                      open: open,
                      overdue: overdue,
                      closed: closed,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberHeader extends StatelessWidget {
  final TeamMember member;

  const _MemberHeader({required this.member});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _MemberAvatar(member: member),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            member.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF222222),
              height: 1.15,
            ),
          ),
        ),
      ],
    );
  }
}

class _MemberAvatar extends StatelessWidget {
  final TeamMember member;

  const _MemberAvatar({required this.member});

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));

    if (parts.isEmpty || parts.first.isEmpty) {
      return '?';
    }

    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }

    return '${parts.first.substring(0, 1)}'
            '${parts.last.substring(0, 1)}'
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    const radius = 14.0;

    if (member.avatarAsset != null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: const Color(0xFFE9EDF2),
        backgroundImage: AssetImage(member.avatarAsset!),
      );
    }

    if (member.avatarUrl != null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: const Color(0xFFE9EDF2),
        backgroundImage: NetworkImage(member.avatarUrl!),
      );
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: const Color(0xFFE9EDF2),
      child: Text(
        _initials(member.name),
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 9,
          color: Color(0xFF333333),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _PerformanceRing extends StatelessWidget {
  final int total;
  final int open;
  final int overdue;
  final int closed;

  const _PerformanceRing({
    required this.total,
    required this.open,
    required this.overdue,
    required this.closed,
  });

  @override
  Widget build(BuildContext context) {
    const size = 138.0;

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _PerformanceRingPainter(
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
                  fontFamily: 'Poppins',
                  fontSize: 34,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                  height: 1,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                'Tasks',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF9999A6),
                  height: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PerformanceRingPainter extends CustomPainter {
  final int open;
  final int overdue;
  final int closed;

  _PerformanceRingPainter({
    required this.open,
    required this.overdue,
    required this.closed,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    const strokeWidth = 9.0;
    final radius = (size.width / 2) - 7;

    final total = open + overdue + closed;

    if (total <= 0) {
      final backgroundPaint = Paint()
        ..color = const Color(0xFFE7E7E7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;

      canvas.drawCircle(center, radius, backgroundPaint);

      return;
    }

    final values = <int>[open, overdue, closed];

    final colors = <Color>[
      const Color(0xFFFFC83D),
      const Color(0xFFFF2028),
      const Color(0xFF3D8430),
    ];

    final rect = Rect.fromCircle(center: center, radius: radius);

    const gapRadians = 0.20;

    double currentAngle = -math.pi / 2;

    for (var i = 0; i < values.length; i++) {
      final value = values[i];

      if (value <= 0) {
        continue;
      }

      final percentage = value / total;
      final fullSweep = percentage * 2 * math.pi;

      final startAngle = currentAngle + (gapRadians / 2);

      final sweepAngle = fullSweep - gapRadians;

      if (sweepAngle > 0) {
        final paint = Paint()
          ..color = colors[i]
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round
          ..isAntiAlias = true;

        canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      }

      currentAngle += fullSweep;
    }
  }

  @override
  bool shouldRepaint(covariant _PerformanceRingPainter oldDelegate) {
    return oldDelegate.open != open ||
        oldDelegate.overdue != overdue ||
        oldDelegate.closed != closed;
  }
}

class _PerformanceLegend extends StatelessWidget {
  final int open;
  final int overdue;
  final int closed;

  const _PerformanceLegend({
    required this.open,
    required this.overdue,
    required this.closed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _LegendItem(color: const Color(0xFFFFC83D), label: 'Open', value: open),

        const SizedBox(height: 15),

        _LegendItem(
          color: const Color(0xFFFF2028),
          label: 'Overdue',
          value: overdue,
        ),

        const SizedBox(height: 15),

        _LegendItem(
          color: const Color(0xFF3D8430),
          label: 'Closed',
          value: closed,
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final int value;

  const _LegendItem({
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),

        const SizedBox(width: 7),

        RichText(
          maxLines: 1,
          text: TextSpan(
            children: [
              TextSpan(
                text: '$label ',
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF9999A6),
                ),
              ),
              TextSpan(
                text: '$value',
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF555555),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
