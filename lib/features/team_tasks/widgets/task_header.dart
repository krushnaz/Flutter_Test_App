import 'package:flutter/material.dart';

class TaskHeader extends StatelessWidget {
  final VoidCallback? onBack;

  const TaskHeader({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE5E5E5), width: 1)),
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),

          GestureDetector(
            onTap: onBack ?? () => Navigator.of(context).maybePop(),
            behavior: HitTestBehavior.opaque,
            child: const SizedBox(
              width: 40,
              height: 48,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  size: 20,
                  color: Color(0xFF111111),
                ),
              ),
            ),
          ),

          const SizedBox(width: 16),

          const Text(
            "Team’s Task",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Color(0xFF222222),
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}
