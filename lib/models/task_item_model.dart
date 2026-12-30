/// Priority levels for managed tasks in THIRUVILA.
enum TaskPriority { low, medium, high }

/// Standalone task item with deadline, priority, and completion state.
class TaskItemModel {
  const TaskItemModel({
    required this.id,
    required this.title,
    required this.deadline,
    this.priority = TaskPriority.medium,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final DateTime deadline;
  final TaskPriority priority;
  final bool isCompleted;

  TaskItemModel copyWith({
    String? title,
    DateTime? deadline,
    TaskPriority? priority,
    bool? isCompleted,
  }) {
    return TaskItemModel(
      id: id,
      title: title ?? this.title,
      deadline: deadline ?? this.deadline,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
