import 'package:flutter/material.dart';

import '../models/models.dart';
import '../providers/providers.dart';
import '../theme/theme.dart';

/// Complete wedding planner covering venue, catering, decoration, photography,
/// invitations, and clothing, with dates, budget tracking, and task checklists.
class WeddingPlannerScreen extends StatefulWidget {
  const WeddingPlannerScreen({super.key});

  @override
  State<WeddingPlannerScreen> createState() => _WeddingPlannerScreenState();
}

class _WeddingPlannerScreenState extends State<WeddingPlannerScreen> {
  final _titleController = TextEditingController(text: 'Royal Family Wedding');
  final _totalBudgetController = TextEditingController(text: '1000000');
  DateTime _weddingDate = DateTime.now().add(const Duration(days: 90));

  late final List<_WeddingSection> _sections = [
    _WeddingSection(
      title: 'Venue',
      icon: Icons.location_city_rounded,
      allocatedBudget: 250000,
      tasks: [
        const PlanTask(title: 'Shortlist & visit marriage halls'),
        const PlanTask(title: 'Confirm muhurtham date availability'),
      ],
    ),
    _WeddingSection(
      title: 'Catering',
      icon: Icons.restaurant_rounded,
      allocatedBudget: 300000,
      tasks: [
        const PlanTask(title: 'Finalize traditional banana-leaf menu'),
        const PlanTask(title: 'Confirm guest headcount & tasting'),
      ],
    ),
    _WeddingSection(
      title: 'Decoration',
      icon: Icons.local_florist_rounded,
      allocatedBudget: 120000,
      tasks: [
        const PlanTask(title: 'Select mandap floral theme & backdrop'),
        const PlanTask(title: 'Arrange entrance thoranam & lighting'),
      ],
    ),
    _WeddingSection(
      title: 'Photography',
      icon: Icons.camera_alt_rounded,
      allocatedBudget: 90000,
      tasks: [
        const PlanTask(title: 'Book candid photo & video team'),
        const PlanTask(title: 'Plan pre-wedding & family portrait list'),
      ],
    ),
    _WeddingSection(
      title: 'Invitations',
      icon: Icons.mail_outline_rounded,
      allocatedBudget: 40000,
      tasks: [
        const PlanTask(title: 'Design traditional printed & e-invites'),
        const PlanTask(title: 'Distribute invitations to elders & relatives'),
      ],
    ),
    _WeddingSection(
      title: 'Clothing',
      icon: Icons.checkroom_rounded,
      allocatedBudget: 200000,
      tasks: [
        const PlanTask(title: 'Shop muhurtham silk saree & veshti'),
        const PlanTask(title: 'Schedule tailoring & blouse fittings'),
      ],
    ),
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _totalBudgetController.dispose();
    super.dispose();
  }

  int get _totalBudget =>
      int.tryParse(_totalBudgetController.text.replaceAll(',', '').trim()) ?? 0;

  int get _allocatedBudget =>
      _sections.fold(0, (sum, section) => sum + section.allocatedBudget);

  int get _remainingBudget => _totalBudget - _allocatedBudget;

  String _formatRupees(int amount) {
    final abs = amount.abs().toString();
    final prefix = amount < 0 ? '-₹' : '₹';
    return '$prefix$abs';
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

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _weddingDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 1460)),
    );
    if (picked != null) {
      setState(() => _weddingDate = picked);
    }
  }

  Future<void> _addTask(_WeddingSection section) async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add ${section.title} Task'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(hintText: 'Enter wedding task'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(controller.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result == null || result.isEmpty) return;

    setState(() => section.tasks.add(PlanTask(title: result)));
  }

  Future<void> _editBudget(_WeddingSection section) async {
    final controller =
        TextEditingController(text: section.allocatedBudget.toString());
    final result = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${section.title} Budget (₹)'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            prefixText: '₹ ',
            hintText: 'Amount in INR',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final value = int.tryParse(controller.text.trim()) ?? 0;
              Navigator.of(context).pop(value);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result == null) return;

    setState(() => section.allocatedBudget = result);
  }

  void _saveWeddingPlan() {
    final title = _titleController.text.trim().isEmpty
        ? 'Wedding Plan'
        : _titleController.text.trim();

    final allTasks = _sections
        .expand(
          (section) => section.tasks.map(
            (task) => task.copyWith(title: '${section.title}: ${task.title}'),
          ),
        )
        .toList();

    final budgetSummary =
        'Total Budget: ${_formatRupees(_totalBudget)} | Allocated: ${_formatRupees(_allocatedBudget)}';

    PlansProvider.instance.addPlan(
      FestivalPlanModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        category: 'Function',
        date: _weddingDate,
        tasks: allTasks,
        notes: budgetSummary,
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$title saved to My Plans!')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final budgetRatio =
        _totalBudget <= 0 ? 0.0 : (_allocatedBudget / _totalBudget).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Wedding Planner'),
        actions: [
          IconButton(
            tooltip: 'Save Wedding Plan',
            onPressed: _saveWeddingPlan,
            icon: const Icon(Icons.bookmark_add_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            // Summary & Budget Header Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.maroonLight,
                    AppColors.maroon,
                    AppColors.maroonDark,
                  ],
                ),
                border: Border.all(color: AppColors.gold, width: 1.4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _titleController,
                    style: textTheme.headlineSmall?.copyWith(
                      color: AppColors.goldSoft,
                    ),
                    decoration: const InputDecoration(
                      filled: false,
                      isDense: true,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: _pickDate,
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_rounded,
                          size: 16,
                          color: AppColors.goldBright,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Wedding Date: ${_formatDate(_weddingDate)}',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.cream,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Allocated: ${_formatRupees(_allocatedBudget)}',
                        style: textTheme.labelMedium?.copyWith(
                          color: AppColors.goldSoft,
                        ),
                      ),
                      Text(
                        'Remaining: ${_formatRupees(_remainingBudget)}',
                        style: textTheme.labelMedium?.copyWith(
                          color: _remainingBudget < 0
                              ? AppColors.errorDark
                              : AppColors.goldBright,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: budgetRatio,
                      minHeight: 8,
                      backgroundColor:
                          AppColors.maroonDark.withValues(alpha: 0.6),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.goldBright,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Total budget input
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: TextField(
                  controller: _totalBudgetController,
                  keyboardType: TextInputType.number,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Total Wedding Budget (₹)',
                    prefixIcon: Icon(Icons.account_balance_wallet_rounded),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // 6 Wedding Categories
            ..._sections.map(
              (section) => Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 10, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: const BoxDecoration(
                              color: AppColors.maroonSoft,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              section.icon,
                              color: AppColors.maroon,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  section.title,
                                  style: textTheme.titleMedium?.copyWith(
                                    color: AppColors.maroon,
                                  ),
                                ),
                                InkWell(
                                  onTap: () => _editBudget(section),
                                  child: Text(
                                    'Budget: ${_formatRupees(section.allocatedBudget)} (tap to edit)',
                                    style: textTheme.labelSmall?.copyWith(
                                      color: AppColors.goldDark,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Add ${section.title} task',
                            onPressed: () => _addTask(section),
                            icon: const Icon(
                              Icons.add_circle_outline_rounded,
                              color: AppColors.maroon,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 16),
                      ...List.generate(section.tasks.length, (index) {
                        final task = section.tasks[index];
                        return CheckboxListTile(
                          value: task.isCompleted,
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          activeColor: AppColors.maroon,
                          title: Text(
                            task.title,
                            style: textTheme.bodyMedium?.copyWith(
                              decoration: task.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          onChanged: (_) {
                            setState(() {
                              section.tasks[index] = task.copyWith(
                                isCompleted: !task.isCompleted,
                              );
                            });
                          },
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: _saveWeddingPlan,
              icon: const Icon(Icons.save_rounded),
              label: const Text('Save Wedding Plan'),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeddingSection {
  _WeddingSection({
    required this.title,
    required this.icon,
    required this.allocatedBudget,
    required this.tasks,
  });

  final String title;
  final IconData icon;
  int allocatedBudget;
  final List<PlanTask> tasks;
}
