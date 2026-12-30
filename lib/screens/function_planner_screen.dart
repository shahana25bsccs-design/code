import 'package:flutter/material.dart';

import '../models/models.dart';
import '../providers/providers.dart';
import '../theme/theme.dart';

/// Planner for birthdays, engagements, baby showers, and family events.
///
/// Allows entering event name, date, venue, and details, saves each plan to
/// [PlansProvider], and displays all saved function plans below.
class FunctionPlannerScreen extends StatefulWidget {
  const FunctionPlannerScreen({super.key});

  @override
  State<FunctionPlannerScreen> createState() => _FunctionPlannerScreenState();
}

class _FunctionPlannerScreenState extends State<FunctionPlannerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _venueController = TextEditingController();
  final _detailsController = TextEditingController();

  static const List<String> _eventTypes = [
    'Birthday',
    'Engagement',
    'Baby Shower',
    'Family Event',
  ];

  String _selectedType = 'Birthday';
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 14));

  @override
  void dispose() {
    _nameController.dispose();
    _venueController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 1095)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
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

  void _saveFunctionPlan() {
    if (!_formKey.currentState!.validate()) return;

    final name = _nameController.text.trim();
    final venue = _venueController.text.trim();
    final details = _detailsController.text.trim();

    final summaryNotes = [
      'Type: $_selectedType',
      if (venue.isNotEmpty) 'Venue: $venue',
      if (details.isNotEmpty) details,
    ].join('\n');

    final plan = FestivalPlanModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: name,
      category: 'Function',
      date: _selectedDate,
      tasks: const [
        PlanTask(title: 'Finalize guest list'),
        PlanTask(title: 'Confirm venue & decor'),
        PlanTask(title: 'Arrange catering & sweets'),
      ],
      notes: summaryNotes,
    );

    PlansProvider.instance.addPlan(plan);

    _nameController.clear();
    _venueController.clear();
    _detailsController.clear();

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$name saved to Function Plans & My Plans!')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Function Planner')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Plan a Celebration',
                        style: textTheme.headlineSmall?.copyWith(
                          color: AppColors.maroon,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Birthdays, engagements, baby showers & family gatherings.',
                        style: textTheme.bodySmall,
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _eventTypes.map((type) {
                          final selected = type == _selectedType;
                          return ChoiceChip(
                            label: Text(type),
                            selected: selected,
                            selectedColor: AppColors.maroon,
                            labelStyle: TextStyle(
                              color: selected
                                  ? AppColors.goldSoft
                                  : AppColors.textPrimaryLight,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) =>
                                setState(() => _selectedType = type),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter an event name.';
                          }
                          return null;
                        },
                        decoration: const InputDecoration(
                          labelText: 'Event Name',
                          hintText: 'e.g., Meera’s Baby Shower',
                          prefixIcon: Icon(Icons.celebration_rounded),
                        ),
                      ),
                      const SizedBox(height: 14),
                      InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: _pickDate,
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            labelText: 'Event Date',
                            prefixIcon: Icon(Icons.calendar_today_rounded),
                            suffixIcon: Icon(Icons.edit_calendar_rounded),
                          ),
                          child: Text(
                            _formatDate(_selectedDate),
                            style: textTheme.bodyLarge,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _venueController,
                        textCapitalization: TextCapitalization.words,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter a venue.';
                          }
                          return null;
                        },
                        decoration: const InputDecoration(
                          labelText: 'Venue',
                          hintText: 'e.g., Sri Lakshmi Mahal, Chennai',
                          prefixIcon: Icon(Icons.location_on_outlined),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _detailsController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Details & Notes',
                          hintText:
                              'Theme, timings, catering preferences, guest notes...',
                          alignLabelWithHint: true,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _saveFunctionPlan,
                        icon: const Icon(Icons.save_rounded),
                        label: const Text('Save Function Plan'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              'Saved Function Plans',
              style: textTheme.titleLarge?.copyWith(color: AppColors.maroon),
            ),
            const SizedBox(height: 8),
            ListenableBuilder(
              listenable: PlansProvider.instance,
              builder: (context, _) {
                final functionPlans = PlansProvider.instance.plans
                    .where((p) => p.category == 'Function')
                    .toList();

                if (functionPlans.isEmpty) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        'No function plans saved yet.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondaryLight,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                return Column(
                  children: functionPlans.map((plan) {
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
                                IconButton(
                                  tooltip: 'Delete function plan',
                                  iconSize: 18,
                                  onPressed: () =>
                                      PlansProvider.instance.deletePlan(plan.id),
                                  icon: const Icon(
                                    Icons.delete_outline_rounded,
                                    color: AppColors.textSecondaryLight,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              _formatDate(plan.date),
                              style: textTheme.labelSmall?.copyWith(
                                color: AppColors.goldDark,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            if (plan.notes.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text(plan.notes, style: textTheme.bodySmall),
                            ],
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
