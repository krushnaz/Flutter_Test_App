import 'package:flutter/material.dart';

import '../../../data/models/dashboard_filters.dart';

class DurationSelector extends StatelessWidget {
  final DashboardDuration selectedDuration;
  final ValueChanged<DashboardDuration> onChanged;

  const DurationSelector({
    super.key,
    required this.selectedDuration,
    required this.onChanged,
  });

  String _label(DashboardDuration duration) {
    switch (duration) {
      case DashboardDuration.today:
        return 'Today';
      case DashboardDuration.week:
        return 'Week';
      case DashboardDuration.month:
        return 'Month';
      case DashboardDuration.quarter:
        return 'Quarter';
      case DashboardDuration.annual:
        return 'Annual';
      case DashboardDuration.tillDate:
        return 'Till Date';
      case DashboardDuration.dateRange:
        return 'Date Range';
    }
  }

  Future<void> _openDurationMenu(BuildContext context) async {
    final renderBox = context.findRenderObject() as RenderBox;
    final position = renderBox.localToGlobal(Offset.zero);

    const menuWidth = 115.0;
    const rowHeight = 35.0;

    final selected = await showMenu<DashboardDuration>(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx,
        position.dy + renderBox.size.height + 4,
        position.dx + renderBox.size.width,
        0,
      ),
      elevation: 2,
      color: Colors.white,
      surfaceTintColor: Colors.white,
      shadowColor: Colors.black.withValues(alpha: 0.10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
        side: const BorderSide(color: Color(0xFF777777), width: 1),
      ),
      constraints: const BoxConstraints(
        minWidth: menuWidth,
        maxWidth: menuWidth,
      ),
      items: List.generate(DashboardDuration.values.length, (index) {
        final duration = DashboardDuration.values[index];

        return PopupMenuItem<DashboardDuration>(
          value: duration,
          height: rowHeight,
          padding: EdgeInsets.zero,
          child: Container(
            width: menuWidth,
            height: rowHeight,
            padding: const EdgeInsets.symmetric(horizontal: 13),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              border: Border(
                bottom: index == DashboardDuration.values.length - 1
                    ? BorderSide.none
                    : const BorderSide(color: Color(0xFFB0B0B0), width: 1),
              ),
            ),
            child: Text(
              _label(duration),
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: Color(0xFF777777),
              ),
            ),
          ),
        );
      }),
    );

    if (selected != null) {
      onChanged(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openDurationMenu(context),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 9),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFF777777), width: 1),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _label(selectedDuration),
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Color(0xFF555555),
                height: 1,
              ),
            ),
            const SizedBox(width: 7),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 17,
              color: Color(0xFF555555),
            ),
          ],
        ),
      ),
    );
  }
}
