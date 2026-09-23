import 'package:flutter/material.dart';

import '../../../data/models/task.dart';

class TaskDueDate extends StatelessWidget {
  final Task task;

  const TaskDueDate({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'To do',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: Color(0xFF888888),
            height: 1.2,
          ),
        ),
        const SizedBox(width: 7),
        Container(
          width: 3,
          height: 3,
          decoration: const BoxDecoration(
            color: Color(0xFFB8B8B8),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 7),
        Text(
          _text,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: _color,
            height: 1.2,
          ),
        ),
      ],
    );
  }

  String get _text {
    switch (task.status) {
      case TaskStatus.open:
        return _formatDateTime(task.dueDate);

      case TaskStatus.overdue:
        return _formatOverdue();

      case TaskStatus.closed:
        return 'Closed';
    }
  }

  Color get _color {
    switch (task.status) {
      case TaskStatus.open:
        return const Color(0xFF6177FF);

      case TaskStatus.overdue:
        return const Color(0xFFE53935);

      case TaskStatus.closed:
        return const Color(0xFF4C9A3C);
    }
  }

  String _formatDateTime(DateTime date) {
    final now = DateTime.now();

    final isToday =
        date.year == now.year && date.month == now.month && date.day == now.day;

    if (isToday) {
      return 'Today ${_formatTime(date)}';
    }

    final tomorrow = now.add(const Duration(days: 1));

    final isTomorrow =
        date.year == tomorrow.year &&
        date.month == tomorrow.month &&
        date.day == tomorrow.day;

    if (isTomorrow) {
      return 'Tomorrow ${_formatTime(date)}';
    }

    return '${_month(date.month)} ${date.day}, ${date.year}';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour;
    final minute = date.minute;

    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;
    final minuteText = minute.toString().padLeft(2, '0');

    return '$displayHour:$minuteText$period';
  }

  String _formatOverdue() {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);

    final dueDay = DateTime(
      task.dueDate.year,
      task.dueDate.month,
      task.dueDate.day,
    );

    final days = today.difference(dueDay).inDays;

    if (days <= 0) {
      return 'Overdue';
    }

    if (days == 1) {
      return 'Overdue 1 day';
    }

    return 'Overdue $days days';
  }

  String _month(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return months[month - 1];
  }
}
