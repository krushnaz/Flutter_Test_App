import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_app/features/team_performance/screens/team_performance_screen.dart';

import '../cubit/team_dashboard_cubit.dart';
import '../cubit/team_dashboard_state.dart';
import '../widgets/dashboard_action_button.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_tabs.dart';
import '../widgets/duration_selector.dart';
import '../widgets/opportunity_stats_section.dart';
import '../widgets/property_stats_section.dart';
import '../widgets/task_stats_section.dart';
import '../widgets/team_member_selector.dart';

class TeamDashboardScreen extends StatelessWidget {
  const TeamDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TeamDashboardCubit(),
      child: const _TeamDashboardView(),
    );
  }
}

class _TeamDashboardView extends StatefulWidget {
  const _TeamDashboardView();

  @override
  State<_TeamDashboardView> createState() => _TeamDashboardViewState();
}

class _TeamDashboardViewState extends State<_TeamDashboardView> {
  int selectedTab = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            const DashboardHeader(),

            Expanded(
              child: BlocBuilder<TeamDashboardCubit, TeamDashboardState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.errorMessage != null) {
                    return Center(child: Text(state.errorMessage!));
                  }

                  return _DashboardContent(
                    state: state,
                    selectedTab: selectedTab,
                    onTabChanged: (index) {
                      setState(() {
                        selectedTab = index;
                      });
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

class _DashboardContent extends StatelessWidget {
  final TeamDashboardState state;
  final int selectedTab;
  final ValueChanged<int> onTabChanged;

  const _DashboardContent({
    required this.state,
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth > 600 ? 40.0 : 28.0;

        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            26,
            horizontalPadding,
            40,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Dashboard title + team selector
                  _DashboardTitle(state: state),

                  const SizedBox(height: 20),

                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: Color(0xFFE0E0E0),
                  ),

                  const SizedBox(height: 20),

                  // My Tasks / Teams
                  DashboardTabs(
                    selectedIndex: selectedTab,
                    onChanged: onTabChanged,
                  ),

                  const SizedBox(height: 36),

                  // Tasks heading + duration
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Expanded(
                        child: Text(
                          'Tasks',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF333333),
                          ),
                        ),
                      ),

                      DurationSelector(
                        selectedDuration: state.selectedDuration,
                        onChanged: context
                            .read<TeamDashboardCubit>()
                            .selectDuration,
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // Open + Overdue in first row
                  // Closed in a full-width second row
                  TaskStatsSection(
                    open: state.openTasks,
                    overdue: state.overdueTasks,
                    closed: state.closedTasks,
                  ),

                  const SizedBox(height: 20),

                  // Team performance button
                  DashboardActionButton(
                    title: 'VIEW TEAM PERFORMANCE',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TeamPerformanceScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 34),

                  // Properties
                  const PropertyStatsSection(
                    allListings: 8,
                    underOnboarding: 5,
                  ),

                  const SizedBox(height: 34),

                  // Opportunities
                  const OpportunityStatsSection(rentIn: 12, leaseOut: 4),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DashboardTitle extends StatelessWidget {
  final TeamDashboardState state;

  const _DashboardTitle({required this.state});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Expanded(
          child: Text(
            'Dashboard',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111111),
            ),
          ),
        ),

        TeamMemberSelector(
          members: state.teamMembers,
          selectedMemberId: state.selectedMemberId,
          onChanged: context.read<TeamDashboardCubit>().selectMember,
        ),
      ],
    );
  }
}
