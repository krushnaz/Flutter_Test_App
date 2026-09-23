import 'package:flutter/material.dart';

import '../../../data/models/task.dart';
import '../../../data/models/team_member.dart';
import '../cubit/team_tasks_state.dart';
import 'task_list.dart';

class TaskStatusTabView extends StatelessWidget {
  final List<Task> tasks;
  final List<TeamMember> teamMembers;
  final TeamTaskTab selectedTab;
  final ValueChanged<TeamTaskTab> onTabChanged;

  const TaskStatusTabView({
    super.key,
    required this.tasks,
    required this.teamMembers,
    required this.selectedTab,
    required this.onTabChanged,
  });

  void _handleSwipe(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;

    // Ignore very small horizontal movements.
    if (velocity.abs() < 200) {
      return;
    }

    final currentIndex = selectedTab.index;

    // Swipe LEFT → next tab
    if (velocity < 0) {
      if (currentIndex < TeamTaskTab.values.length - 1) {
        onTabChanged(TeamTaskTab.values[currentIndex + 1]);
      }
      return;
    }

    // Swipe RIGHT → previous tab
    if (velocity > 0) {
      if (currentIndex > 0) {
        onTabChanged(TeamTaskTab.values[currentIndex - 1]);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragEnd: _handleSwipe,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (Widget child, Animation<double> animation) {
          return ClipRect(
            child: SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(0.18, 0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
              child: FadeTransition(
                opacity: CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOut,
                ),
                child: child,
              ),
            ),
          );
        },
        child: TaskList(
          key: ValueKey(selectedTab),
          tasks: tasks,
          teamMembers: teamMembers,
        ),
      ),
    );
  }
}
