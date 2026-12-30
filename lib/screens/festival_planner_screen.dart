import 'package:flutter/material.dart';

import '../models/models.dart';
import '../providers/providers.dart';
import '../theme/theme.dart';

/// Interactive screen for creating and saving a festival celebration plan.
class FestivalPlannerScreen extends StatefulWidget {
  const FestivalPlannerScreen({super.key, this.initialFestival});

  final String? initialFestival;

  @override
  State<FestivalPlannerScreen> createState() => _FestivalPlannerScreenState();
}

class _FestivalPlannerScreenState extends State<FestivalPlannerScreen> {
  static const List<String> _festivalOptions = [
    'Thai Pongal',
    'Deepavali',
    'Navaratri & Golu',
    'Holi',
    'Onam',
    'Maha Shivaratri',
    'Tamil New Year',
  ];

  static const List<String> _defaultTasks = [
    'Clean & decorate home',
    'Buy pooja items & flowers',
    'Draw kolam / rangoli',
    'Prepare festive meal & sweets',
    'Invite family & friends',
  ];

  late String _selectedFestival;
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 7));
  final Set<String> _selectedTasks = {
    'Clean & decorate home',
    'Buy pooja items & flowers',
    'Prepare festive meal & sweets',
  };
  final List<String> _availableTasks = List<String>.from(_defaultTasks);
  final TextEditingController _customTaskController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedFestival =
        widget.initialFestival != null &&
                _festivalOptions.contains(widget.initialFestival)
            ? widget.initialFestival!
            : _festivalOptions.first;
  }

  @override
  void dispose() {
    _customTaskController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 730)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _addCustomTask() {
    final text = _customTaskController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      if (!_availableTasks.contains(text)) {
        _availableTasks.add(text);
      }
      _selectedTasks.add(text);
      _customTaskController.clear();
    });
  }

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

  void _savePlan() {
    final tasks = _selectedTasks
        .map((title) => PlanTask(title: title))
        .toList();

    final plan = FestivalPlanModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: _selectedFestival,
      category: 'Festival',
      date: _selectedDate,
      tasks: tasks,
      notes: _notesController.text.trim(),
    );

    PlansProvider.instance.addPlan(plan);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$_selectedFestival plan saved to My Plans!'),
        ),
      );

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Festival Planner')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            // Festival selection
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Festival',
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.maroon,
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedFestival,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.temple_hindu_rounded),
                      ),
                      items: _festivalOptions
                          .map(
                            (name) => DropdownMenuItem<String>(
                              value: name,
                              child: Text(name),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedFestival = value);
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Celebration Date',
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.maroon,
                      ),
                    ),
                    const SizedBox(height: 8),
                    InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: _pickDate,
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.calendar_today_rounded),
                          suffixIcon: Icon(Icons.edit_calendar_rounded),
                        ),
                        child: Text(
                          _formatDate(_selectedDate),
                          style: textTheme.bodyLarge,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Tasks checklist
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Celebration Tasks',
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.maroon,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Select tasks to include in your checklist.',
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    ..._availableTasks.map((task) {
                      final isChecked = _selectedTasks.contains(task);
                      return CheckboxListTile(
                        value: isChecked,
                        contentPadding: EdgeInsets.zero,
                        activeColor: AppColors.maroon,
                        title: Text(task, style: textTheme.bodyMedium),
                        onChanged: (checked) {
                          setState(() {
                            if (checked == true) {
                              _selectedTasks.add(task);
                            } else {
                              _selectedTasks.remove(task);
                            }
                          });
                        },
                      );
                    }),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _customTaskController,
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) => _addCustomTask(),
                            decoration: const InputDecoration(
                              hintText: 'Add a custom task...',
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: _addCustomTask,
                          child: const Text('Add'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Notes
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Notes',
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.maroon,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _notesController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText:
                            'Add timings, menu ideas, guest reminders...',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _savePlan,
              icon: const Icon(Icons.save_rounded),
              label: const Text('Save Festival Plan'),
            ),
          ],
        ),
      ),
    );
  }
}
