import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/dashboard_filters.dart';
import '../cubit/team_performance_cubit.dart';
import '../cubit/team_performance_state.dart';
import '../widgets/performance_header.dart';
import '../widgets/performance_member_card.dart';

class TeamPerformanceScreen extends StatelessWidget {
  const TeamPerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TeamPerformanceCubit(),
      child: const _TeamPerformanceView(),
    );
  }
}

class _TeamPerformanceView extends StatelessWidget {
  const _TeamPerformanceView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            const PerformanceHeader(),

            Expanded(
              child: BlocBuilder<TeamPerformanceCubit, TeamPerformanceState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.errorMessage != null) {
                    return Center(
                      child: Text(
                        state.errorMessage!,
                        style: const TextStyle(fontSize: 15, color: Colors.red),
                      ),
                    );
                  }

                  return LayoutBuilder(
                    builder: (context, constraints) {
                      // Figma uses approximately 16px horizontal
                      // content spacing on the mobile layout.
                      final horizontalPadding = constraints.maxWidth > 700
                          ? 40.0
                          : 16.0;

                      return SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          30,
                          horizontalPadding,
                          40,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _DurationDropdown(
                              selectedDuration: state.selectedDuration,
                              onChanged: context
                                  .read<TeamPerformanceCubit>()
                                  .selectDuration,
                            ),

                            const SizedBox(height: 30),

                            ...state.teamMembers.map((member) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 28),
                                child: PerformanceMemberCard(
                                  member: member,
                                  total: state.totalForMember(member.id),
                                  open: state.openForMember(member.id),
                                  overdue: state.overdueForMember(member.id),
                                  closed: state.closedForMember(member.id),
                                ),
                              );
                            }),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DurationDropdown extends StatelessWidget {
  final DashboardDuration selectedDuration;
  final ValueChanged<DashboardDuration> onChanged;

  const _DurationDropdown({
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

  Future<void> _openMenu(BuildContext context) async {
    final renderBox = context.findRenderObject() as RenderBox;

    final position = renderBox.localToGlobal(Offset.zero);

    // Only the popup menu is compact.
    const menuWidth = 115.0;
    const rowHeight = 35.0;

    final result = await showMenu<DashboardDuration>(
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
        // Keep the selector FULL WIDTH.
        width: double.infinity,
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFF777777), width: 1),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                _label(selectedDuration),
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF666666),
                ),
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 19,
              color: Color(0xFF555555),
            ),
          ],
        ),
      ),
    );
  }
}
