import 'package:flutter/material.dart';

import '../models/models.dart';
import '../providers/providers.dart';
import '../theme/theme.dart';

/// Supported special festival planners with curated traditional sections.
enum SpecialFestivalType { pongal, diwali }

/// Dedicated, richly themed planner for Thai Pongal and Deepavali featuring
/// Preparation, Decorations, Food, Shopping, and Pooja Arrangements.
///
/// Supports adding, editing, completing, and deleting tasks inside each section.
class SpecialFestivalPlannerScreen extends StatefulWidget {
  const SpecialFestivalPlannerScreen({super.key, required this.festivalType});

  final SpecialFestivalType festivalType;

  factory SpecialFestivalPlannerScreen.pongal({Key? key}) =>
      SpecialFestivalPlannerScreen(
        key: key,
        festivalType: SpecialFestivalType.pongal,
      );

  factory SpecialFestivalPlannerScreen.diwali({Key? key}) =>
      SpecialFestivalPlannerScreen(
        key: key,
        festivalType: SpecialFestivalType.diwali,
      );

  @override
  State<SpecialFestivalPlannerScreen> createState() =>
      _SpecialFestivalPlannerScreenState();
}

class _SpecialFestivalPlannerScreenState
    extends State<SpecialFestivalPlannerScreen> {
  late final _FestivalPreset _preset;
  late final List<_PlannerSection> _sections;

  @override
  void initState() {
    super.initState();
    _preset = widget.festivalType == SpecialFestivalType.pongal
        ? _FestivalPreset.pongal
        : _FestivalPreset.diwali;
    _sections = _preset.createInitialSections();
  }

  int get _totalTasks =>
      _sections.fold(0, (sum, section) => sum + section.tasks.length);

  int get _completedTasks => _sections.fold(
        0,
        (sum, section) =>
            sum + section.tasks.where((task) => task.isCompleted).length,
      );

  double get _overallProgress =>
      _totalTasks == 0 ? 0 : _completedTasks / _totalTasks;

  Future<void> _showTaskDialog({
    required _PlannerSection section,
    int? editIndex,
  }) async {
    final isEditing = editIndex != null;
    final controller = TextEditingController(
      text: isEditing ? section.tasks[editIndex].title : '',
    );

    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEditing ? 'Edit Task' : 'Add to ${section.title}'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(hintText: 'Enter task details'),
          onSubmitted: (value) => Navigator.of(context).pop(value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(controller.text.trim()),
            child: Text(isEditing ? 'Save' : 'Add'),
          ),
        ],
      ),
    );

    controller.dispose();
    if (result == null || result.isEmpty) return;

    setState(() {
      if (isEditing) {
        section.tasks[editIndex] = section.tasks[editIndex].copyWith(
          title: result,
        );
      } else {
        section.tasks.add(PlanTask(title: result));
      }
    });
  }

  void _toggleTask(_PlannerSection section, int index) {
    setState(() {
      final task = section.tasks[index];
      section.tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
    });
  }

  void _deleteTask(_PlannerSection section, int index) {
    setState(() => section.tasks.removeAt(index));
  }

  void _saveToMyPlans() {
    final allTasks = _sections
        .expand(
          (section) => section.tasks.map(
            (task) => task.copyWith(title: '${section.title}: ${task.title}'),
          ),
        )
        .toList();

    PlansProvider.instance.addPlan(
      FestivalPlanModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: _preset.title,
        category: 'Festival',
        date: _preset.defaultDate,
        tasks: allTasks,
        notes: _preset.subtitle,
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${_preset.title} saved to My Plans!')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text('${_preset.title} Planner'),
        actions: [
          IconButton(
            tooltip: 'Save to My Plans',
            onPressed: _saveToMyPlans,
            icon: const Icon(Icons.bookmark_add_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            // Traditional Festival Hero Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    _preset.accentColor,
                    AppColors.maroon,
                    AppColors.maroonDark,
                  ],
                ),
                border: Border.all(color: AppColors.gold, width: 1.4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.gold.withValues(alpha: 0.2),
                          border: Border.all(color: AppColors.goldBright),
                        ),
                        child: Icon(
                          _preset.icon,
                          color: AppColors.goldBright,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _preset.title,
                              style: textTheme.headlineMedium?.copyWith(
                                color: AppColors.goldSoft,
                              ),
                            ),
                            Text(
                              _preset.subtitle,
                              style: textTheme.bodySmall?.copyWith(
                                color: AppColors.cream.withValues(alpha: 0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Overall Progress',
                        style: textTheme.labelMedium?.copyWith(
                          color: AppColors.goldSoft,
                        ),
                      ),
                      Text(
                        '$_completedTasks / $_totalTasks tasks',
                        style: textTheme.labelMedium?.copyWith(
                          color: AppColors.goldBright,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: _overallProgress,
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
            const SizedBox(height: 16),

            // 5 Traditional Category Sections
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
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              color: AppColors.goldSoft,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              section.icon,
                              color: AppColors.maroon,
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              section.title,
                              style: textTheme.titleMedium?.copyWith(
                                color: AppColors.maroon,
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Add task to ${section.title}',
                            onPressed: () => _showTaskDialog(section: section),
                            icon: const Icon(
                              Icons.add_circle_outline_rounded,
                              color: AppColors.maroon,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 16),
                      if (section.tasks.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            'No tasks yet. Tap + to add one.',
                            style: textTheme.bodySmall,
                          ),
                        )
                      else
                        ...List.generate(section.tasks.length, (index) {
                          final task = section.tasks[index];
                          return Row(
                            children: [
                              Checkbox(
                                value: task.isCompleted,
                                activeColor: AppColors.maroon,
                                onChanged: (_) => _toggleTask(section, index),
                              ),
                              Expanded(
                                child: Text(
                                  task.title,
                                  style: textTheme.bodyMedium?.copyWith(
                                    decoration: task.isCompleted
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: task.isCompleted
                                        ? AppColors.textSecondaryLight
                                        : AppColors.textPrimaryLight,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Edit task',
                                iconSize: 18,
                                onPressed: () => _showTaskDialog(
                                  section: section,
                                  editIndex: index,
                                ),
                                icon: const Icon(
                                  Icons.edit_outlined,
                                  color: AppColors.goldDark,
                                ),
                              ),
                              IconButton(
                                tooltip: 'Delete task',
                                iconSize: 18,
                                onPressed: () => _deleteTask(section, index),
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: AppColors.textSecondaryLight,
                                ),
                              ),
                            ],
                          );
                        }),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: _saveToMyPlans,
              icon: const Icon(Icons.save_rounded),
              label: Text('Save ${_preset.title} Plan'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlannerSection {
  _PlannerSection({
    required this.title,
    required this.icon,
    required this.tasks,
  });

  final String title;
  final IconData icon;
  final List<PlanTask> tasks;
}

class _FestivalPreset {
  const _FestivalPreset({
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.icon,
    required this.defaultDate,
    required this.sectionBuilder,
  });

  final String title;
  final String subtitle;
  final Color accentColor;
  final IconData icon;
  final DateTime defaultDate;
  final List<_PlannerSection> Function() sectionBuilder;

  List<_PlannerSection> createInitialSections() => sectionBuilder();

  static final _FestivalPreset pongal = _FestivalPreset(
    title: 'Thai Pongal',
    subtitle: 'Harvest blessings, sunrise kolam & family feast',
    accentColor: const Color(0xFF9C5214),
    icon: Icons.wb_sunny_rounded,
    defaultDate: DateTime(2027, 1, 14),
    sectionBuilder: () => [
      _PlannerSection(
        title: 'Preparation Tasks',
        icon: Icons.cleaning_services_rounded,
        tasks: [
          const PlanTask(title: 'Deep clean home & courtyard'),
          const PlanTask(title: 'Discard old items on Bhogi morning'),
        ],
      ),
      _PlannerSection(
        title: 'Decorations',
        icon: Icons.auto_awesome_rounded,
        tasks: [
          const PlanTask(title: 'Draw sunrise Sikku kolam at entrance'),
          const PlanTask(title: 'Hang fresh mango leaves & marigold thoranam'),
        ],
      ),
      _PlannerSection(
        title: 'Food & Sweets',
        icon: Icons.restaurant_rounded,
        tasks: [
          const PlanTask(title: 'Cook Sakkarai Pongal & Ven Pongal'),
          const PlanTask(title: 'Prepare festive banana-leaf lunch'),
        ],
      ),
      _PlannerSection(
        title: 'Shopping',
        icon: Icons.shopping_bag_rounded,
        tasks: [
          const PlanTask(title: 'Buy sugarcane, raw rice & jaggery'),
          const PlanTask(title: 'Purchase clay Pongal pot & turmeric plant'),
        ],
      ),
      _PlannerSection(
        title: 'Pooja Arrangements',
        icon: Icons.temple_hindu_rounded,
        tasks: [
          const PlanTask(title: 'Arrange Sun God offering on banana leaf'),
          const PlanTask(title: 'Keep brass lamps, camphor & incense ready'),
        ],
      ),
    ],
  );

  static final _FestivalPreset diwali = _FestivalPreset(
    title: 'Deepavali',
    subtitle: 'Festival of lights, sweets & auspicious Lakshmi pooja',
    accentColor: const Color(0xFF8C2D19),
    icon: Icons.local_fire_department_rounded,
    defaultDate: DateTime(2027, 10, 29),
    sectionBuilder: () => [
      _PlannerSection(
        title: 'Preparation Tasks',
        icon: Icons.cleaning_services_rounded,
        tasks: [
          const PlanTask(title: 'Clean & declutter every room'),
          const PlanTask(title: 'Prepare Ganga Snanam oil & shikakai'),
        ],
      ),
      _PlannerSection(
        title: 'Decorations',
        icon: Icons.auto_awesome_rounded,
        tasks: [
          const PlanTask(title: 'Arrange clay diyas along balcony & doorway'),
          const PlanTask(title: 'Create colorful rangoli & flower garlands'),
        ],
      ),
      _PlannerSection(
        title: 'Food & Sweets',
        icon: Icons.restaurant_rounded,
        tasks: [
          const PlanTask(title: 'Prepare murukku, adhirasam & laddoo'),
          const PlanTask(title: 'Plan festive family dinner menu'),
        ],
      ),
      _PlannerSection(
        title: 'Shopping',
        icon: Icons.shopping_bag_rounded,
        tasks: [
          const PlanTask(title: 'Buy new traditional silk attire'),
          const PlanTask(title: 'Purchase diyas, wicks, sesame oil & gifts'),
        ],
      ),
      _PlannerSection(
        title: 'Pooja Arrangements',
        icon: Icons.temple_hindu_rounded,
        tasks: [
          const PlanTask(title: 'Set up Lakshmi pooja altar & kalash'),
          const PlanTask(title: 'Keep kumkum, turmeric, flowers & fruits ready'),
        ],
      ),
    ],
  );
}
