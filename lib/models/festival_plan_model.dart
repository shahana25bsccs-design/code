/// Single checklist task inside a festival or function plan.
class PlanTask {
  const PlanTask({required this.title, this.isCompleted = false});

  final String title;
  final bool isCompleted;

  PlanTask copyWith({String? title, bool? isCompleted}) {
    return PlanTask(
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

/// Saved celebration plan shown in My Plans.
class FestivalPlanModel {
  const FestivalPlanModel({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.tasks,
    this.notes = '',
  });

  final String id;
  final String title;
  final String category;
  final DateTime date;
  final List<PlanTask> tasks;
  final String notes;

  double get progress {
    if (tasks.isEmpty) return 0;
    final done = tasks.where((t) => t.isCompleted).length;
    return done / tasks.length;
  }

  String get status {
    if (progress >= 1.0) return 'Completed';
    if (progress > 0.0) return 'In Progress';
    return 'Planned';
  }

  FestivalPlanModel copyWith({List<PlanTask>? tasks, String? notes}) {
    return FestivalPlanModel(
      id: id,
      title: title,
      category: category,
      date: date,
      tasks: tasks ?? this.tasks,
      notes: notes ?? this.notes,
    );
  }
}
