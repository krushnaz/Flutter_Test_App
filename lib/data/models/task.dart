// Task model
enum TaskStatus { open, overdue, closed }

class Task {
  final String id;
  final String title;
  final String assigneeId;
  final DateTime dueDate;
  final TaskStatus status;

  const Task({
    required this.id,
    required this.title,
    required this.assigneeId,
    required this.dueDate,
    required this.status,
  });
}
