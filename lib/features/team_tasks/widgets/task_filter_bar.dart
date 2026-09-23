import 'package:flutter/material.dart';

import '../../../data/models/team_member.dart';
import '../cubit/team_tasks_state.dart';
import 'task_sort_dropdown.dart';

class TaskFilterBar extends StatelessWidget {
  final TaskSort selectedSort;
  final ValueChanged<TaskSort> onSortChanged;

  final List<TeamMember> teamMembers;
  final String? selectedMemberId;
  final ValueChanged<String?> onMemberChanged;

  const TaskFilterBar({
    super.key,
    required this.selectedSort,
    required this.onSortChanged,
    required this.teamMembers,
    required this.selectedMemberId,
    required this.onMemberChanged,
  });

  TeamMember? get selectedMember {
    for (final member in teamMembers) {
      if (member.id == selectedMemberId) {
        return member;
      }
    }

    return null;
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));

    if (parts.isEmpty || parts.first.isEmpty) {
      return 'AB';
    }

    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }

    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  Widget _memberAvatar({required TeamMember member, double radius = 16}) {
    if (member.avatarAsset != null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: const Color(0xFFE9EDF2),
        backgroundImage: AssetImage(member.avatarAsset!),
      );
    }

    if (member.avatarUrl != null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: const Color(0xFFE9EDF2),
        backgroundImage: NetworkImage(member.avatarUrl!),
      );
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: const Color(0xFFF0F2F5),
      child: Text(
        _initials(member.name),
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: radius * 0.38,
          color: const Color(0xFF333333),
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Future<void> _openFilterMenu(BuildContext context) async {
    final renderBox = context.findRenderObject() as RenderBox;

    final position = renderBox.localToGlobal(Offset.zero);

    const menuWidth = 230.0;
    const rowHeight = 56.0;

    final result = await showMenu<String?>(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx,
        position.dy + renderBox.size.height + 5,
        position.dx + renderBox.size.width - menuWidth,
        0,
      ),
      elevation: 2,
      color: Colors.white,
      surfaceTintColor: Colors.white,
      shadowColor: Colors.black.withValues(alpha: 0.10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(7),
        side: const BorderSide(color: Color(0xFFD9D9D9), width: 1),
      ),
      constraints: const BoxConstraints(
        minWidth: menuWidth,
        maxWidth: menuWidth,
      ),
      items: [
        PopupMenuItem<String?>(
          value: null,
          height: rowHeight,
          padding: EdgeInsets.zero,
          child: _AllMembersMenuItem(selected: selectedMemberId == null),
        ),

        ...teamMembers.map((member) {
          final isSelected = member.id == selectedMemberId;

          return PopupMenuItem<String?>(
            value: member.id,
            height: rowHeight,
            padding: EdgeInsets.zero,
            child: SizedBox(
              width: menuWidth,
              height: rowHeight,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    _memberAvatar(member: member, radius: 18),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Text(
                        member.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          fontWeight: isSelected
                              ? FontWeight.w500
                              : FontWeight.w400,
                          color: const Color(0xFF303030),
                        ),
                      ),
                    ),
                    if (isSelected)
                      const Icon(
                        Icons.check,
                        size: 18,
                        color: Color(0xFF5D5D5D),
                      ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );

    // null means All Members or menu dismissed.
    // Selecting All Members should clear the filter.
    onMemberChanged(result);
  }

  @override
  Widget build(BuildContext context) {
    final member = selectedMember;

    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => _openFilterMenu(context),
            behavior: HitTestBehavior.opaque,
            child: Container(
              height: 41,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: member != null
                      ? const Color(0xFF6177FF)
                      : const Color(0xFFD9DEE5),
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(21),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (member != null)
                    _memberAvatar(member: member, radius: 14)
                  else
                    const Icon(
                      Icons.filter_alt_outlined,
                      size: 18,
                      color: Color(0xFF333333),
                    ),

                  const SizedBox(width: 8),

                  Flexible(
                    child: Text(
                      member?.name ?? 'All Members',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: member != null
                            ? FontWeight.w500
                            : FontWeight.w400,
                        color: member != null
                            ? const Color(0xFF6177FF)
                            : const Color(0xFF444444),
                      ),
                    ),
                  ),

                  const SizedBox(width: 3),

                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 18,
                    color: Color(0xFF555555),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(width: 24),

        Expanded(
          child: TaskSortDropdown(
            selected: selectedSort,
            onChanged: onSortChanged,
          ),
        ),
      ],
    );
  }
}

class _AllMembersMenuItem extends StatelessWidget {
  final bool selected;

  const _AllMembersMenuItem({required this.selected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 230,
      height: 56,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 18,
              backgroundColor: Color(0xFFE8EBF1),
              child: Icon(
                Icons.groups_outlined,
                size: 19,
                color: Color(0xFF555555),
              ),
            ),

            const SizedBox(width: 11),

            const Expanded(
              child: Text(
                'All Members',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF303030),
                ),
              ),
            ),

            if (selected)
              const Icon(Icons.check, size: 18, color: Color(0xFF5D5D5D)),
          ],
        ),
      ),
    );
  }
}
