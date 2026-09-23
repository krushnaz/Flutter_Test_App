import '../../../data/models/task.dart';

enum TeamTaskTab { open, overdue, closed }

enum TaskSort { newest, oldest, title }

class TeamTasksState {
  final List<Task> tasks;
  final TeamTaskTab selectedTab;
  final TaskSort selectedSort;
  final String? selectedMemberId;
  final bool isLoading;
  final String? errorMessage;

  const TeamTasksState({
    this.tasks = const [],
    this.selectedTab = TeamTaskTab.open,
    this.selectedSort = TaskSort.newest,
    this.selectedMemberId,
    this.isLoading = false,
    this.errorMessage,
  });

  TeamTasksState copyWith({
    List<Task>? tasks,
    TeamTaskTab? selectedTab,
    TaskSort? selectedSort,
    String? selectedMemberId,
    bool clearMemberFilter = false,
    bool? isLoading,
    String? errorMessage,
  }) {
    return TeamTasksState(
      tasks: tasks ?? this.tasks,
      selectedTab: selectedTab ?? this.selectedTab,
      selectedSort: selectedSort ?? this.selectedSort,
      selectedMemberId: clearMemberFilter
          ? null
          : selectedMemberId ?? this.selectedMemberId,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  List<Task> tasksForTab(TeamTaskTab tab) {
    List<Task> result = tasks.where((task) {
      switch (tab) {
        case TeamTaskTab.open:
          return task.status == TaskStatus.open;

        case TeamTaskTab.overdue:
          return task.status == TaskStatus.overdue;

        case TeamTaskTab.closed:
          return task.status == TaskStatus.closed;
      }
    }).toList();

    // Member filter
    if (selectedMemberId != null) {
      result = result
          .where((task) => task.assigneeId == selectedMemberId)
          .toList();
    }

    // Sorting
    switch (selectedSort) {
      case TaskSort.newest:
        result.sort((a, b) => b.dueDate.compareTo(a.dueDate));
        break;

      case TaskSort.oldest:
        result.sort((a, b) => a.dueDate.compareTo(b.dueDate));
        break;

      case TaskSort.title:
        result.sort((a, b) => a.title.compareTo(b.title));
        break;
    }

    return result;
  }

  // Keeps compatibility with existing code.
  List<Task> get filteredTasks {
    return tasksForTab(selectedTab);
  }
}
