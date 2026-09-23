import '../../../data/models/dashboard_filters.dart';
import '../../../data/models/task.dart';
import '../../../data/models/team_member.dart';

class TeamDashboardState {
  final List<Task> tasks;
  final List<TeamMember> teamMembers;
  final String? selectedMemberId;
  final DashboardDuration selectedDuration;
  final bool isLoading;
  final String? errorMessage;

  const TeamDashboardState({
    this.tasks = const [],
    this.teamMembers = const [],
    this.selectedMemberId,
    this.selectedDuration = DashboardDuration.today,
    this.isLoading = false,
    this.errorMessage,
  });

  TeamDashboardState copyWith({
    List<Task>? tasks,
    List<TeamMember>? teamMembers,
    String? selectedMemberId,
    DashboardDuration? selectedDuration,
    bool? isLoading,
    String? errorMessage,
  }) {
    return TeamDashboardState(
      tasks: tasks ?? this.tasks,
      teamMembers: teamMembers ?? this.teamMembers,
      selectedMemberId: selectedMemberId ?? this.selectedMemberId,
      selectedDuration: selectedDuration ?? this.selectedDuration,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }

  List<Task> get filteredTasks {
    var result = tasks;

    // Filter by team member.
    if (selectedMemberId != null) {
      result = result
          .where((task) => task.assigneeId == selectedMemberId)
          .toList();
    }

    // Filter by duration.
    result = result.where(_matchesDuration).toList();

    return result;
  }

  bool _matchesDuration(Task task) {
    final now = DateTime.now();

    switch (selectedDuration) {
      case DashboardDuration.today:
        // Today's tasks + all overdue tasks.
        return task.status == TaskStatus.overdue ||
            _isSameDay(task.dueDate, now);

      case DashboardDuration.week:
        final startOfWeek = now.subtract(Duration(days: now.weekday - 1));

        final start = DateTime(
          startOfWeek.year,
          startOfWeek.month,
          startOfWeek.day,
        );

        final end = start.add(const Duration(days: 7));

        // Include overdue tasks as well.
        return task.status == TaskStatus.overdue ||
            (!task.dueDate.isBefore(start) && task.dueDate.isBefore(end));

      case DashboardDuration.month:
        return task.status == TaskStatus.overdue ||
            (task.dueDate.year == now.year && task.dueDate.month == now.month);

      case DashboardDuration.quarter:
        final currentQuarter = ((now.month - 1) ~/ 3) + 1;

        final taskQuarter = ((task.dueDate.month - 1) ~/ 3) + 1;

        return task.status == TaskStatus.overdue ||
            (task.dueDate.year == now.year && taskQuarter == currentQuarter);

      case DashboardDuration.annual:
        return task.status == TaskStatus.overdue ||
            task.dueDate.year == now.year;

      case DashboardDuration.tillDate:
        return !task.dueDate.isAfter(now);

      case DashboardDuration.dateRange:
        return true;
    }
  }

  bool _isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  int get totalTasks => filteredTasks.length;

  int get openTasks {
    return filteredTasks.where((task) => task.status == TaskStatus.open).length;
  }

  int get overdueTasks {
    return filteredTasks
        .where((task) => task.status == TaskStatus.overdue)
        .length;
  }

  int get closedTasks {
    return filteredTasks
        .where((task) => task.status == TaskStatus.closed)
        .length;
  }
}
