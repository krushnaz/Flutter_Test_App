import 'package:flutter/material.dart';

import 'task_summary_card.dart';

class TaskStatsSection extends StatelessWidget {
  final int open;
  final int overdue;
  final int closed;

  const TaskStatsSection({
    super.key,
    required this.open,
    required this.overdue,
    required this.closed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // =========================
        // OPEN + OVERDUE
        // =========================
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TaskSummaryCard(title: 'Open', count: open),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: TaskSummaryCard(title: 'Overdue', count: overdue),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // =========================
        // CLOSED - FULL WIDTH
        // =========================
        SizedBox(
          width: double.infinity,
          child: TaskSummaryCard(title: 'Closed', count: closed),
        ),
      ],
    );
  }
}
