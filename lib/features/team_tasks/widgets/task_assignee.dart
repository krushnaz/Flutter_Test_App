import 'package:flutter/material.dart';

import '../../../data/models/team_member.dart';

class TaskAssignee extends StatelessWidget {
  final TeamMember member;

  const TaskAssignee({super.key, required this.member});

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));

    if (parts.isEmpty || parts.first.isEmpty) {
      return '?';
    }

    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }

    return '${parts.first.substring(0, 1)}'
            '${parts.last.substring(0, 1)}'
        .toUpperCase();
  }

  Widget _buildAvatar() {
    if (member.avatarAsset != null) {
      return CircleAvatar(
        radius: 11,
        backgroundColor: const Color(0xFFE9EDF2),
        backgroundImage: AssetImage(member.avatarAsset!),
      );
    }

    if (member.avatarUrl != null) {
      return CircleAvatar(
        radius: 11,
        backgroundColor: const Color(0xFFE9EDF2),
        backgroundImage: NetworkImage(member.avatarUrl!),
      );
    }

    return CircleAvatar(
      radius: 11,
      backgroundColor: const Color(0xFFE9EDF2),
      child: Text(
        _initials(member.name),
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 8,
          fontWeight: FontWeight.w500,
          color: Color(0xFF444444),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildAvatar(),

        const SizedBox(width: 8),

        Flexible(
          child: Text(
            member.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Color(0xFF777777),
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}
