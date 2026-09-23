import 'package:flutter/material.dart';

import '../../../data/models/task.dart';
import '../../../data/models/team_member.dart';
import 'task_assignee.dart';
import 'task_due_date.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final TeamMember member;
  final VoidCallback? onTap;

  const TaskCard({
    super.key,
    required this.task,
    required this.member,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(14, 13, 14, 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE9E9E9), width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TASK TITLE
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _TaskFlag(),

                  const SizedBox(width: 9),

                  Expanded(
                    child: Text(
                      task.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.25,
                        color: Color(0xFF222222),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 13),

              // ASSIGNEE
              TaskAssignee(member: member),

              const SizedBox(height: 9),

              // DUE DATE / STATUS
              TaskDueDate(task: task),
            ],
          ),
        ),
      ),
    );
  }
}

class _TaskFlag extends StatelessWidget {
  const _TaskFlag();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 1),
      child: Icon(Icons.flag, size: 17, color: Color(0xFFF3C63F)),
    );
  }
}
