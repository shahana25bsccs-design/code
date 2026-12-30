import 'package:flutter/material.dart';

import '../providers/providers.dart';
import '../services/services.dart';
import '../theme/theme.dart';

/// Calendar and reminders screen displaying event dates, task deadlines,
/// and locally scheduled reminders with permission prompting.
class CalendarRemindersScreen extends StatefulWidget {
  const CalendarRemindersScreen({super.key});

  @override
  State<CalendarRemindersScreen> createState() =>
      _CalendarRemindersScreenState();
}

class _CalendarRemindersScreenState extends State<CalendarRemindersScreen> {
  DateTime _selectedDate = DateTime.now();

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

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

  Future<void> _scheduleReminder() async {
    final granted =
        await NotificationService.instance.requestPermission(context);
    if (!granted || !mounted) return;

    final titleController = TextEditingController();
    var reminderDate = _selectedDate;

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Schedule Reminder'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Reminder Title',
                  hintText: 'e.g., Buy Pongal sugarcane',
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: reminderDate,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 730)),
                  );
                  if (picked != null) {
                    setDialogState(() => reminderDate = picked);
                  }
                },
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Reminder Date',
                    prefixIcon: Icon(Icons.notifications_active_outlined),
                  ),
                  child: Text(_formatDate(reminderDate)),
                ),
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
              child: const Text('Schedule'),
            ),
          ],
        ),
      ),
    );

    final title = titleController.text.trim();
    titleController.dispose();

    if (saved != true || title.isEmpty || !mounted) return;

    NotificationService.instance.scheduleReminder(
      title: title,
      scheduledAt: reminderDate,
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Reminder scheduled for ${_formatDate(reminderDate)}.',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Calendar & Reminders')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _scheduleReminder,
        icon: const Icon(Icons.alarm_add_rounded),
        label: const Text('Add Reminder'),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: Listenable.merge([
            PlansProvider.instance,
            TasksProvider.instance,
            NotificationService.instance,
          ]),
          builder: (context, _) {
            final dayPlans = PlansProvider.instance.plans
                .where((p) => _isSameDay(p.date, _selectedDate))
                .toList();
            final dayTasks = TasksProvider.instance.tasks
                .where((t) => _isSameDay(t.deadline, _selectedDate))
                .toList();
            final reminders = NotificationService.instance.reminders;

            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
              children: [
                Card(
                  child: CalendarDatePicker(
                    initialDate: _selectedDate,
                    firstDate: DateTime(2025, 1, 1),
                    lastDate: DateTime(2030, 12, 31),
                    onDateChanged: (date) =>
                        setState(() => _selectedDate = date),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'On ${_formatDate(_selectedDate)}',
                  style: textTheme.titleLarge?.copyWith(color: AppColors.maroon),
                ),
                const SizedBox(height: 8),
                if (dayPlans.isEmpty && dayTasks.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'No events or task deadlines on this date.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondaryLight,
                        ),
                      ),
                    ),
                  ),
                ...dayPlans.map(
                  (plan) => Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.celebration_rounded,
                        color: AppColors.maroon,
                      ),
                      title: Text(plan.title),
                      subtitle: Text('${plan.category} event'),
                    ),
                  ),
                ),
                ...dayTasks.map(
                  (task) => Card(
                    child: ListTile(
                      leading: Icon(
                        task.isCompleted
                            ? Icons.check_circle_rounded
                            : Icons.task_alt_rounded,
                        color: task.isCompleted
                            ? AppColors.success
                            : AppColors.goldDark,
                      ),
                      title: Text(task.title),
                      subtitle: const Text('Task deadline'),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Scheduled Reminders',
                  style: textTheme.titleLarge?.copyWith(color: AppColors.maroon),
                ),
                const SizedBox(height: 8),
                if (reminders.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'No reminders scheduled yet. Tap Add Reminder to create one.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondaryLight,
                        ),
                      ),
                    ),
                  )
                else
                  ...reminders.map(
                    (reminder) => Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.notifications_active_rounded,
                          color: AppColors.maroon,
                        ),
                        title: Text(reminder.title),
                        subtitle: Text(_formatDate(reminder.scheduledAt)),
                        trailing: IconButton(
                          tooltip: 'Cancel reminder',
                          onPressed: () => NotificationService.instance
                              .cancelReminder(reminder.id),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
