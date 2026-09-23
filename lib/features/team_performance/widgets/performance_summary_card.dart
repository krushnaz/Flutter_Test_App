// Performance summary card
import 'package:flutter/material.dart';

class PerformanceSummaryCard extends StatelessWidget {
  final int total;
  final int open;
  final int overdue;
  final int closed;

  const PerformanceSummaryCard({
    super.key,
    required this.total,
    required this.open,
    required this.overdue,
    required this.closed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Performance Summary',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _StatItem(label: 'Total', value: total),
                _StatItem(label: 'Open', value: open),
                _StatItem(label: 'Overdue', value: overdue),
                _StatItem(label: 'Closed', value: closed),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final int value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            '$value',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: Colors.grey.shade600)),
        ],
      ),
    );
  }
}
