import 'package:flutter/material.dart';

import '../cubit/team_tasks_state.dart';

class TaskStatusTabs extends StatelessWidget {
  final TeamTaskTab selectedTab;
  final ValueChanged<TeamTaskTab> onChanged;

  const TaskStatusTabs({
    super.key,
    required this.selectedTab,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 43,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE1E1E1), width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabItem(
              title: 'OPEN',
              tab: TeamTaskTab.open,
              selectedTab: selectedTab,
              onTap: onChanged,
            ),
          ),
          Expanded(
            child: _TabItem(
              title: 'OVERDUE',
              tab: TeamTaskTab.overdue,
              selectedTab: selectedTab,
              onTap: onChanged,
            ),
          ),
          Expanded(
            child: _TabItem(
              title: 'CLOSED',
              tab: TeamTaskTab.closed,
              selectedTab: selectedTab,
              onTap: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String title;
  final TeamTaskTab tab;
  final TeamTaskTab selectedTab;
  final ValueChanged<TeamTaskTab> onTap;

  const _TabItem({
    required this.title,
    required this.tab,
    required this.selectedTab,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = tab == selectedTab;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onTap(tab),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: SizedBox(
          height: 43,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Center(
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOut,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected
                        ? const Color(0xFF222222)
                        : const Color(0xFF777777),
                  ),
                  child: Text(title),
                ),
              ),

              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                height: 2,
                width: isSelected ? 146 : 0,
                decoration: BoxDecoration(
                  color: const Color(0xFF6177FF),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
