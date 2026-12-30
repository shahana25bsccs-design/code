import 'package:flutter/foundation.dart';

import '../models/models.dart';

/// In-memory state provider for saved festival and function plans.
///
/// Uses Flutter's built-in [ChangeNotifier] so the app stays responsive
/// across tabs and screens without extra dependencies.
class PlansProvider extends ChangeNotifier {
  PlansProvider._();

  static final PlansProvider instance = PlansProvider._();

  final List<FestivalPlanModel> _plans = [
    FestivalPlanModel(
      id: 'sample-pongal',
      title: 'Thai Pongal',
      category: 'Festival',
      date: DateTime(2027, 1, 14),
      tasks: const [
        PlanTask(title: 'Clean & decorate home', isCompleted: true),
        PlanTask(title: 'Draw sunrise kolam', isCompleted: true),
        PlanTask(title: 'Prepare sweet Pongal pot', isCompleted: false),
      ],
      notes: 'Invite grandparents for morning pooja and feast.',
    ),
    FestivalPlanModel(
      id: 'sample-kalyanam',
      title: 'Kalyanam Engagement',
      category: 'Function',
      date: DateTime(2027, 2, 22),
      tasks: const [
        PlanTask(title: 'Confirm auspicious muhurtham', isCompleted: true),
        PlanTask(title: 'Book catering & florist', isCompleted: false),
        PlanTask(title: 'Send family invitations', isCompleted: false),
      ],
    ),
  ];

  List<FestivalPlanModel> get plans => List.unmodifiable(_plans);

  void addPlan(FestivalPlanModel plan) {
    _plans.insert(0, plan);
    notifyListeners();
  }

  void updatePlan(FestivalPlanModel updated) {
    final index = _plans.indexWhere((p) => p.id == updated.id);
    if (index == -1) return;
    _plans[index] = updated;
    notifyListeners();
  }

  void toggleTask(String planId, int taskIndex) {
    final index = _plans.indexWhere((p) => p.id == planId);
    if (index == -1) return;

    final plan = _plans[index];
    final updatedTasks = List<PlanTask>.from(plan.tasks);
    final task = updatedTasks[taskIndex];
    updatedTasks[taskIndex] = task.copyWith(isCompleted: !task.isCompleted);

    _plans[index] = plan.copyWith(tasks: updatedTasks);
    notifyListeners();
  }

  void deletePlan(String planId) {
    _plans.removeWhere((p) => p.id == planId);
    notifyListeners();
  }
}
