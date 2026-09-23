import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/mock/mock_team_members.dart';
import '../cubit/team_tasks_cubit.dart';
import '../cubit/team_tasks_state.dart';
import '../widgets/task_filter_bar.dart';
import '../widgets/task_header.dart';
import '../widgets/task_status_tab_view.dart';
import '../widgets/task_status_tabs.dart';

class TeamTasksScreen extends StatelessWidget {
  const TeamTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TeamTasksCubit(),
      child: const _TeamTasksView(),
    );
  }
}

class _TeamTasksView extends StatelessWidget {
  const _TeamTasksView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        child: Column(
          children: [
            // ==============================
            // HEADER
            // ==============================
            TaskHeader(
              onBack: () {
                Navigator.of(context).maybePop();
              },
            ),
            Expanded(
              child: BlocBuilder<TeamTasksCubit, TeamTasksState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  }

                  if (state.errorMessage != null) {
                    return _ErrorState(message: state.errorMessage!);
                  }

                  return _TaskContent(state: state);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskContent extends StatelessWidget {
  final TeamTasksState state;

  const _TaskContent({required this.state});

  @override
  Widget build(BuildContext context) {
    final teamMembers = mockTeamMembers;

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isTablet = constraints.maxWidth >= 600;

        final double horizontalPadding = isTablet ? 40 : 16;

        return Column(
          children: [
            // ==============================
            // STICKY TABS
            // ==============================
            TaskStatusTabs(
              selectedTab: state.selectedTab,
              onChanged: context.read<TeamTasksCubit>().selectTab,
            ),

            // ==============================
            // STICKY FILTER / SORT
            // ==============================
            Padding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                18,
                horizontalPadding,
                18,
              ),
              child: TaskFilterBar(
                selectedSort: state.selectedSort,
                onSortChanged: context.read<TeamTasksCubit>().selectSort,
                teamMembers: teamMembers,
                selectedMemberId: state.selectedMemberId,
                onMemberChanged: context.read<TeamTasksCubit>().selectMember,
              ),
            ),

            // ==============================
            // ONLY TASK LIST SCROLLS
            // ==============================
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  0,
                  horizontalPadding,
                  32,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: TaskStatusTabView(
                    selectedTab: state.selectedTab,
                    tasks: state.filteredTasks,
                    teamMembers: teamMembers,
                    onTabChanged: context.read<TeamTasksCubit>().selectTab,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;

  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 42, color: Color(0xFFE53935)),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
          ],
        ),
      ),
    );
  }
}
