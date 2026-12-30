import 'package:flutter/material.dart';

import '../models/models.dart';
import '../providers/providers.dart';
import '../theme/theme.dart';

/// Task management screen supporting add, edit, delete, complete, deadline,
/// and priority with separate Pending and Completed tabs.
class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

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

  Color _priorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return AppColors.error;
      case TaskPriority.medium:
        return AppColors.warning;
      case TaskPriority.low:
        return AppColors.success;
    }
  }

  String _priorityLabel(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return 'High';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.low:
        return 'Low';
    }
  }

  Future<void> _showTaskDialog(
    BuildContext context, {
    TaskItemModel? existing,
  }) async {
    final titleController = TextEditingController(text: existing?.title ?? '');
    var selectedDate =
        existing?.deadline ?? DateTime.now().add(const Duration(days: 3));
    var selectedPriority = existing?.priority ?? TaskPriority.medium;

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(existing == null ? 'Add Task' : 'Edit Task'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: titleController,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Task Name',
                  hintText: 'Enter task details',
                ),
              ),
              const SizedBox(height: 14),
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: selectedDate,
                    firstDate:
                        DateTime.now().subtract(const Duration(days: 30)),
                    lastDate: DateTime.now().add(const Duration(days: 730)),
                  );
                  if (picked != null) {
                    setDialogState(() => selectedDate = picked);
                  }
                },
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Deadline',
                    prefixIcon: Icon(Icons.calendar_today_rounded),
                  ),
                  child: Text(_formatDate(selectedDate)),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Priority',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: TaskPriority.values.map((priority) {
                  final isSelected = priority == selectedPriority;
                  return ChoiceChip(
                    label: Text(_priorityLabel(priority)),
                    selected: isSelected,
                    selectedColor: _priorityColor(priority),
                    labelStyle: TextStyle(
                      color: isSelected
                          ? AppColors.white
                          : AppColors.textPrimaryLight,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) {
                      setDialogState(() => selectedPriority = priority);
                    },
                  );
                }).toList(),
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
              child: Text(existing == null ? 'Add' : 'Save'),
            ),
          ],
        ),
      ),
    );

    final title = titleController.text.trim();
    titleController.dispose();

    if (saved != true || title.isEmpty) return;

    if (existing == null) {
      TasksProvider.instance.addTask(
        TaskItemModel(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          title: title,
          deadline: selectedDate,
          priority: selectedPriority,
        ),
      );
    } else {
      TasksProvider.instance.updateTask(
        existing.copyWith(
          title: title,
          deadline: selectedDate,
          priority: selectedPriority,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(
          title: const Text('Tasks'),
          bottom: const TabBar(
            labelColor: AppColors.goldSoft,
            unselectedLabelColor: AppColors.creamBorder,
            indicatorColor: AppColors.goldBright,
            indicatorWeight: 3,
            tabs: [
              Tab(text: 'Pending'),
              Tab(text: 'Completed'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showTaskDialog(context),
          icon: const Icon(Icons.add_task_rounded),
          label: const Text('Add Task'),
        ),
        body: SafeArea(
          child: ListenableBuilder(
            listenable: TasksProvider.instance,
            builder: (context, _) {
              final allTasks = TasksProvider.instance.tasks;
              final pending =
                  allTasks.where((task) => !task.isCompleted).toList();
              final completed =
                  allTasks.where((task) => task.isCompleted).toList();

              return TabBarView(
                children: [
                  _buildTaskList(context, pending, 'No pending tasks!'),
                  _buildTaskList(context, completed, 'No completed tasks yet.'),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTaskList(
    BuildContext context,
    List<TaskItemModel> tasks,
    String emptyMessage,
  ) {
    final textTheme = Theme.of(context).textTheme;

    if (tasks.isEmpty) {
      return Center(
        child: Text(
          emptyMessage,
          style: textTheme.titleMedium?.copyWith(color: AppColors.maroon),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        final pColor = _priorityColor(task.priority);

        return Card(
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            leading: Checkbox(
              value: task.isCompleted,
              activeColor: AppColors.maroon,
              onChanged: (_) => TasksProvider.instance.toggleTask(task.id),
            ),
            title: Text(
              task.title,
              style: textTheme.bodyLarge?.copyWith(
                decoration:
                    task.isCompleted ? TextDecoration.lineThrough : null,
                color: task.isCompleted
                    ? AppColors.textSecondaryLight
                    : AppColors.textPrimaryLight,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 13,
                    color: AppColors.textSecondaryLight,
                  ),
                  const SizedBox(width: 4),
                  Text(_formatDate(task.deadline), style: textTheme.bodySmall),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: pColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      _priorityLabel(task.priority),
                      style: textTheme.labelSmall?.copyWith(
                        color: pColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Edit task',
                  iconSize: 18,
                  onPressed: () => _showTaskDialog(context, existing: task),
                  icon: const Icon(
                    Icons.edit_outlined,
                    color: AppColors.goldDark,
                  ),
                ),
                IconButton(
                  tooltip: 'Delete task',
                  iconSize: 18,
                  onPressed: () => TasksProvider.instance.deleteTask(task.id),
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
