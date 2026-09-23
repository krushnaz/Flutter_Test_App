import 'package:flutter/material.dart';

import '../../../data/models/task.dart';

class TaskStatusBadge extends StatelessWidget {
  final TaskStatus status;

  const TaskStatusBadge({super.key, required this.status});

  Color get _color {
    switch (status) {
      case TaskStatus.open:
        return const Color(0xFFF3C63F);

      case TaskStatus.overdue:
        return const Color(0xFFE94B4B);

      case TaskStatus.closed:
        return const Color(0xFF5B9E4A);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(color: _color, shape: BoxShape.circle),
    );
  }
}
