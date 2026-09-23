import 'package:flutter/material.dart';

class TaskSummaryCard extends StatelessWidget {
  final String title;
  final int count;

  const TaskSummaryCard({super.key, required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    final bool isOpen = title == 'Open';
    final bool isOverdue = title == 'Overdue';

    final Color iconBackground;
    final Color iconColor;
    final IconData icon;

    if (isOpen) {
      iconBackground = const Color(0xFFFFF5D8);
      iconColor = const Color(0xFFF0C64D);
      icon = Icons.description_outlined;
    } else if (isOverdue) {
      iconBackground = const Color(0xFFFFE8EF);
      iconColor = const Color(0xFFE65D86);
      icon = Icons.access_time;
    } else {
      iconBackground = const Color(0xFFEAF8E7);
      iconColor = const Color(0xFF65C95B);
      icon = Icons.check;
    }

    return Container(
      width: double.infinity,
      height: 108,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$count',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF222222),
                  height: 1,
                ),
              ),
              const SizedBox(width: 16),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 19, color: iconColor),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xFF777777),
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}
