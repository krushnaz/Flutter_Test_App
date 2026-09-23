import '../../../data/models/dashboard_filters.dart';
import '../../../data/models/task.dart';
import '../../../data/models/team_member.dart';

class TeamPerformanceState {
  final List<Task> tasks;
  final List<TeamMember> teamMembers;
  final DashboardDuration selectedDuration;
  final bool isLoading;
  final String? errorMessage;

  const TeamPerformanceState({
    this.tasks = const [],
    this.teamMembers = const [],
    this.selectedDuration = DashboardDuration.today,
    this.isLoading = false,
    this.errorMessage,
  });

  TeamPerformanceState copyWith({
    List<Task>? tasks,
    List<TeamMember>? teamMembers,
    DashboardDuration? selectedDuration,
    bool? isLoading,
    String? errorMessage,
  }) {
    return TeamPerformanceState(
      tasks: tasks ?? this.tasks,
      teamMembers: teamMembers ?? this.teamMembers,
      selectedDuration: selectedDuration ?? this.selectedDuration,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }

  List<Task> get filteredTasks {
    return tasks.where(_matchesDuration).toList();
  }

  bool _matchesDuration(Task task) {
    final now = DateTime.now();

    switch (selectedDuration) {
      case DashboardDuration.today:
        return _isSameDay(task.dueDate, now);

      case DashboardDuration.week:
        final startOfWeek = DateTime(
          now.year,
          now.month,
          now.day,
        ).subtract(Duration(days: now.weekday - 1));

        final endOfWeek = startOfWeek.add(const Duration(days: 7));

        return !task.dueDate.isBefore(startOfWeek) &&
            task.dueDate.isBefore(endOfWeek);

      case DashboardDuration.month:
        return task.dueDate.year == now.year && task.dueDate.month == now.month;

      case DashboardDuration.quarter:
        final currentQuarter = ((now.month - 1) ~/ 3) + 1;

        final taskQuarter = ((task.dueDate.month - 1) ~/ 3) + 1;

        return task.dueDate.year == now.year && taskQuarter == currentQuarter;

      case DashboardDuration.annual:
        return task.dueDate.year == now.year;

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

  List<Task> tasksForMember(String memberId) {
    return filteredTasks.where((task) => task.assigneeId == memberId).toList();
  }

  int openForMember(String memberId) {
    return tasksForMember(
      memberId,
    ).where((task) => task.status == TaskStatus.open).length;
  }

  int overdueForMember(String memberId) {
    return tasksForMember(
      memberId,
    ).where((task) => task.status == TaskStatus.overdue).length;
  }

  int closedForMember(String memberId) {
    return tasksForMember(
      memberId,
    ).where((task) => task.status == TaskStatus.closed).length;
  }

  int totalForMember(String memberId) {
    return tasksForMember(memberId).length;
  }
}
