import 'package:flutter/material.dart';

import '../../../data/models/team_member.dart';

class TeamMemberSelector extends StatelessWidget {
  final List<TeamMember> members;
  final String? selectedMemberId;
  final ValueChanged<String?> onChanged;

  const TeamMemberSelector({
    super.key,
    required this.members,
    required this.selectedMemberId,
    required this.onChanged,
  });

  TeamMember? get selectedMember {
    for (final member in members) {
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

  Widget _memberAvatar({required TeamMember member, double radius = 24}) {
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

  Future<void> _openMemberMenu(BuildContext context) async {
    final renderBox = context.findRenderObject() as RenderBox;

    final position = renderBox.localToGlobal(Offset.zero);

    final screenWidth = MediaQuery.sizeOf(context).width;

    // Keep the menu aligned with the selector.
    const horizontalMargin = 16.0;

    final menuWidth = screenWidth - (horizontalMargin * 2);

    final selected = await showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        horizontalMargin,
        position.dy + renderBox.size.height + 5,
        horizontalMargin,
        0,
      ),
      elevation: 2,
      color: Colors.white,
      surfaceTintColor: Colors.white,
      shadowColor: Colors.black.withValues(alpha: 0.10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: const BorderSide(color: Color(0xFFD6D6D6), width: 1),
      ),
      constraints: BoxConstraints(minWidth: menuWidth, maxWidth: menuWidth),
      items: members.map((member) {
        final isSelected = member.id == selectedMemberId;

        return PopupMenuItem<String>(
          value: member.id,
          height: 58,
          padding: EdgeInsets.zero,
          child: SizedBox(
            width: menuWidth,
            height: 58,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  _memberAvatar(member: member, radius: 18),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      member.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF303030),
                      ),
                    ),
                  ),

                  if (isSelected)
                    const Icon(Icons.check, size: 18, color: Color(0xFF5D5D5D)),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );

    if (selected != null) {
      onChanged(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final member = selectedMember;

    return GestureDetector(
      onTap: () {
        _openMemberMenu(context);
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 40,
        padding: const EdgeInsets.only(left: 5, right: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFFAFAFC),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFE1E1E6), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (member != null)
              _memberAvatar(member: member, radius: 16)
            else
              const CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFFE8EBF1),
                child: Text(
                  'AB',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    color: Color(0xFF333333),
                  ),
                ),
              ),

            const SizedBox(width: 7),

            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18,
              color: Color(0xFF222222),
            ),
          ],
        ),
      ),
    );
  }
}
