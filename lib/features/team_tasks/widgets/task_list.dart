import 'package:flutter/material.dart';

import '../../../data/models/task.dart';
import '../../../data/models/team_member.dart';
import 'task_card.dart';

class TaskList extends StatelessWidget {
  final List<Task> tasks;
  final List<TeamMember> teamMembers;

  const TaskList({super.key, required this.tasks, required this.teamMembers});

  TeamMember? _findMember(String assigneeId) {
    for (final member in teamMembers) {
      if (member.id == assigneeId) {
        return member;
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const _EmptyTaskState();
    }

    return Column(
      children: [
        for (int index = 0; index < tasks.length; index++) ...[
          _buildTask(tasks[index]),
          if (index != tasks.length - 1) const SizedBox(height: 10),
        ],
      ],
    );
  }

  Widget _buildTask(Task task) {
    final member = _findMember(task.assigneeId);

    if (member == null) {
      return const SizedBox.shrink();
    }

    return TaskCard(key: ValueKey(task.id), task: task, member: member);
  }
}

class _EmptyTaskState extends StatelessWidget {
  const _EmptyTaskState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 42),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE9E9E9)),
      ),
      child: const Column(
        children: [
          Icon(Icons.task_alt_outlined, size: 40, color: Color(0xFFBDBDBD)),

          SizedBox(height: 12),

          Text(
            'No tasks found',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Color(0xFF555555),
            ),
          ),

          SizedBox(height: 5),

          Text(
            'There are no tasks in this category.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Color(0xFF999999),
            ),
          ),
        ],
      ),
    );
  }
}
