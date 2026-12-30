import 'package:flutter/foundation.dart';

import '../models/models.dart';

/// In-memory state provider for standalone task management.
class TasksProvider extends ChangeNotifier {
  TasksProvider._();

  static final TasksProvider instance = TasksProvider._();

  final List<TaskItemModel> _tasks = [
    TaskItemModel(
      id: 'task-1',
      title: 'Order fresh marigold & jasmine garlands',
      deadline: DateTime.now().add(const Duration(days: 3)),
      priority: TaskPriority.high,
    ),
    TaskItemModel(
      id: 'task-2',
      title: 'Confirm catering menu with family',
      deadline: DateTime.now().add(const Duration(days: 7)),
      priority: TaskPriority.medium,
    ),
    TaskItemModel(
      id: 'task-3',
      title: 'Clean brass lamps & pooja plate',
      deadline: DateTime.now().subtract(const Duration(days: 1)),
      priority: TaskPriority.low,
      isCompleted: true,
    ),
  ];

  List<TaskItemModel> get tasks => List.unmodifiable(_tasks);

  void addTask(TaskItemModel task) {
    _tasks.insert(0, task);
    notifyListeners();
  }

  void updateTask(TaskItemModel updated) {
    final index = _tasks.indexWhere((t) => t.id == updated.id);
    if (index == -1) return;
    _tasks[index] = updated;
    notifyListeners();
  }

  void toggleTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    final task = _tasks[index];
    _tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
