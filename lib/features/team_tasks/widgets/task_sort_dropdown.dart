import 'package:flutter/material.dart';

import '../cubit/team_tasks_state.dart';

class TaskSortDropdown extends StatelessWidget {
  final TaskSort selected;
  final ValueChanged<TaskSort> onChanged;

  const TaskSortDropdown({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  String _label(TaskSort sort) {
    switch (sort) {
      case TaskSort.newest:
        return 'Newest';
      case TaskSort.oldest:
        return 'Oldest';
      case TaskSort.title:
        return 'Title';
    }
  }

  Future<void> _openMenu(BuildContext context) async {
    final renderBox = context.findRenderObject() as RenderBox;

    final position = renderBox.localToGlobal(Offset.zero);

    const menuWidth = 115.0;
    const rowHeight = 35.0;

    final result = await showMenu<TaskSort>(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx,
        position.dy + renderBox.size.height + 4,
        0,
        0,
      ),
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
        side: const BorderSide(color: Color(0xFF777777), width: 1),
      ),
      constraints: const BoxConstraints(
        minWidth: menuWidth,
        maxWidth: menuWidth,
      ),
      items: List.generate(TaskSort.values.length, (index) {
        final sort = TaskSort.values[index];
        final isSelected = sort == selected;

        return PopupMenuItem<TaskSort>(
          value: sort,
          height: rowHeight,
          padding: EdgeInsets.zero,
          child: Container(
            width: menuWidth,
            height: rowHeight,
            padding: const EdgeInsets.symmetric(horizontal: 13),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              border: Border(
                bottom: index == TaskSort.values.length - 1
                    ? BorderSide.none
                    : const BorderSide(color: Color(0xFFB0B0B0), width: 1),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _label(sort),
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      fontWeight: isSelected
                          ? FontWeight.w500
                          : FontWeight.w400,
                      color: const Color(0xFF777777),
                    ),
                  ),
                ),
                if (isSelected)
                  const Icon(Icons.check, size: 15, color: Color(0xFF555555)),
              ],
            ),
          ),
        );
      }),
    );

    if (result != null) {
      onChanged(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openMenu(context),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 41,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFD9DEE5), width: 1),
          borderRadius: BorderRadius.circular(21),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.swap_vert, size: 19, color: Color(0xFF333333)),
            SizedBox(width: 10),
            Text(
              'Sort',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: Color(0xFF444444),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
