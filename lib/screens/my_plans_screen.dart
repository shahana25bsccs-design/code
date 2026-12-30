import 'package:flutter/material.dart';

import '../models/models.dart';
import '../providers/providers.dart';
import '../theme/theme.dart';
import 'festival_planner_screen.dart';

/// My Plans screen showing Upcoming and Completed festival & function plans
/// separately, with View, Edit, Delete, and task completion controls.
class MyPlansScreen extends StatefulWidget {
  const MyPlansScreen({super.key});

  @override
  State<MyPlansScreen> createState() => _MyPlansScreenState();
}

class _MyPlansScreenState extends State<MyPlansScreen> {
  static const List<String> _filters = ['All', 'Festival', 'Function'];
  String _selectedFilter = 'All';

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  void _openPlanner() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const FestivalPlannerScreen()),
    );
  }

  Future<void> _viewPlan(FestivalPlanModel plan) async {
    final textTheme = Theme.of(context).textTheme;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      plan.title,
                      style: textTheme.headlineSmall?.copyWith(
                        color: AppColors.maroon,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              Text(
                '${plan.category}  •  ${_formatDate(plan.date)}',
                style: textTheme.labelSmall?.copyWith(
                  color: AppColors.goldDark,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (plan.notes.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(plan.notes, style: textTheme.bodyMedium),
              ],
              const SizedBox(height: 14),
              Text(
                'Tasks (${plan.tasks.where((t) => t.isCompleted).length}/${plan.tasks.length})',
                style: textTheme.titleSmall?.copyWith(color: AppColors.maroon),
              ),
              const SizedBox(height: 8),
              ...plan.tasks.map(
                (task) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        task.isCompleted
                            ? Icons.check_circle_rounded
                            : Icons.radio_button_unchecked_rounded,
                        size: 18,
                        color: task.isCompleted
                            ? AppColors.success
                            : AppColors.goldDark,
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(task.title)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _editPlan(FestivalPlanModel plan) async {
    final titleController = TextEditingController(text: plan.title);
    final notesController = TextEditingController(text: plan.notes);

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Plan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Plan Title'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: notesController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Notes'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true && titleController.text.trim().isNotEmpty) {
      PlansProvider.instance.updatePlan(
        FestivalPlanModel(
          id: plan.id,
          title: titleController.text.trim(),
          category: plan.category,
          date: plan.date,
          tasks: plan.tasks,
          notes: notesController.text.trim(),
        ),
      );
    }

    titleController.dispose();
    notesController.dispose();
  }

  Future<void> _confirmDelete(FestivalPlanModel plan) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Plan?'),
        content: Text('Remove "${plan.title}" from My Plans?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      PlansProvider.instance.deletePlan(plan.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(
          title: const Text('My Plans'),
          bottom: const TabBar(
            labelColor: AppColors.goldSoft,
            unselectedLabelColor: AppColors.creamBorder,
            indicatorColor: AppColors.goldBright,
            indicatorWeight: 3,
            tabs: [
              Tab(text: 'Upcoming'),
              Tab(text: 'Completed'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _openPlanner,
          icon: const Icon(Icons.add_rounded),
          label: const Text('New Plan'),
        ),
        body: SafeArea(
          child: ListenableBuilder(
            listenable: PlansProvider.instance,
            builder: (context, _) {
              final allPlans = PlansProvider.instance.plans;
              final filtered = _selectedFilter == 'All'
                  ? allPlans
                  : allPlans
                      .where((p) => p.category == _selectedFilter)
                      .toList();

              final upcoming =
                  filtered.where((p) => p.progress < 1.0).toList();
              final completed =
                  filtered.where((p) => p.progress >= 1.0).toList();

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Wrap(
                        spacing: 8,
                        children: _filters.map((filter) {
                          final selected = filter == _selectedFilter;
                          return ChoiceChip(
                            label: Text(filter),
                            selected: selected,
                            selectedColor: AppColors.maroon,
                            labelStyle: TextStyle(
                              color: selected
                                  ? AppColors.goldSoft
                                  : AppColors.textPrimaryLight,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) =>
                                setState(() => _selectedFilter = filter),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildPlanList(upcoming, 'No upcoming plans yet.'),
                        _buildPlanList(completed, 'No completed plans yet.'),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPlanList(List<FestivalPlanModel> plans, String emptyMessage) {
    final textTheme = Theme.of(context).textTheme;

    if (plans.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.event_note_outlined,
                size: 44,
                color: AppColors.goldDark,
              ),
              const SizedBox(height: 8),
              Text(
                emptyMessage,
                style: textTheme.titleMedium?.copyWith(color: AppColors.maroon),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
      itemCount: plans.length,
      itemBuilder: (context, index) {
        final plan = plans[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        plan.title,
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColors.maroon,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.goldSoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        plan.status,
                        style: textTheme.labelSmall?.copyWith(
                          color: AppColors.maroonDark,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${plan.category}  •  ${_formatDate(plan.date)}',
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: plan.progress,
                    minHeight: 7,
                    backgroundColor: AppColors.creamWarm,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      plan.progress >= 1.0
                          ? AppColors.success
                          : AppColors.maroon,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () => _viewPlan(plan),
                      icon: const Icon(Icons.visibility_outlined, size: 18),
                      label: const Text('View'),
                    ),
                    TextButton.icon(
                      onPressed: () => _editPlan(plan),
                      icon: const Icon(Icons.edit_outlined, size: 18),
                      label: const Text('Edit'),
                    ),
                    TextButton.icon(
                      onPressed: () => _confirmDelete(plan),
                      icon: const Icon(Icons.delete_outline_rounded, size: 18),
                      label: const Text('Delete'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
