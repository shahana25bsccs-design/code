import 'package:flutter/material.dart';

import '../services/services.dart';
import '../theme/theme.dart';
import '../utils/utils.dart';
import 'function_planner_screen.dart';
import 'login_screen.dart';

/// Main THIRUVILA home dashboard with welcome banner, upcoming festivals,
/// quick actions, festival planning, function planning, and My Plans sections.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<_FestivalItem> _upcomingFestivals = [
    _FestivalItem(
      name: 'Thai Pongal',
      date: 'Jan 14, 2027',
      daysLeft: '15 days left',
      icon: Icons.wb_sunny_rounded,
    ),
    _FestivalItem(
      name: 'Maha Shivaratri',
      date: 'Mar 6, 2027',
      daysLeft: '66 days left',
      icon: Icons.local_fire_department_rounded,
    ),
    _FestivalItem(
      name: 'Tamil New Year',
      date: 'Apr 14, 2027',
      daysLeft: '105 days left',
      icon: Icons.auto_awesome_rounded,
    ),
  ];

  static const List<_QuickActionItem> _quickActions = [
    _QuickActionItem(label: 'New Plan', icon: Icons.add_circle_outline_rounded),
    _QuickActionItem(label: 'Guest List', icon: Icons.groups_rounded),
    _QuickActionItem(label: 'Checklist', icon: Icons.checklist_rounded),
    _QuickActionItem(label: 'Budget', icon: Icons.account_balance_wallet_rounded),
  ];

  static const List<_PlanSummary> _myPlans = [
    _PlanSummary(
      title: 'Pongal Family Feast',
      category: 'Festival',
      date: 'Jan 14, 2027',
      progress: 0.65,
      status: 'In Progress',
    ),
    _PlanSummary(
      title: 'Kalyanam Engagement',
      category: 'Function',
      date: 'Feb 22, 2027',
      progress: 0.35,
      status: 'Planning',
    ),
    _PlanSummary(
      title: 'Housewarming Pooja',
      category: 'Ceremony',
      date: 'Apr 18, 2027',
      progress: 0.15,
      status: 'Just Started',
    ),
  ];

  String _greetingName() {
    final user = SupabaseService.instance.currentUser;
    final metaName = user?.userMetadata?['full_name'] as String?;
    if (metaName != null && metaName.trim().isNotEmpty) {
      return metaName.trim().split(' ').first;
    }
    return 'Friend';
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$feature will be available soon.')),
      );
  }

  Future<void> _signOut(BuildContext context) async {
    await SupabaseService.instance.signOut();
    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => _showComingSoon(context, 'Notifications'),
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            tooltip: 'Sign out',
            onPressed: () => _signOut(context),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            // Welcome Banner Card
            Container(
              padding: const EdgeInsets.all(20),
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
                boxShadow: [
                  BoxShadow(
                    color: AppColors.maroon.withValues(alpha: 0.2),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Vanakkam, ${_greetingName()}!',
                          style: textTheme.headlineMedium?.copyWith(
                            color: AppColors.goldSoft,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          AppConstants.appTagline,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.cream.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.gold.withValues(alpha: 0.18),
                      border: Border.all(color: AppColors.goldBright, width: 1.2),
                    ),
                    child: const Icon(
                      Icons.celebration_rounded,
                      color: AppColors.goldBright,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Upcoming Festivals
            _SectionHeader(
              title: 'Upcoming Festivals',
              actionLabel: 'See All',
              onAction: () => _showComingSoon(context, 'All Festivals'),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 136,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _upcomingFestivals.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final festival = _upcomingFestivals[index];
                  return _FestivalCard(
                    festival: festival,
                    onTap: () => _showComingSoon(context, festival.name),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // Quick Actions
            const _SectionHeader(title: 'Quick Actions'),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _quickActions.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.88,
              ),
              itemBuilder: (context, index) {
                final action = _quickActions[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => _showComingSoon(context, action.label),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.goldBorder,
                        width: 0.9,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: AppColors.goldSoft,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            action.icon,
                            color: AppColors.maroon,
                            size: 20,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          action.label,
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.textPrimaryLight,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),

            // Festival Planning & Function Planning Sections
            const _SectionHeader(title: 'Planning Spaces'),
            const SizedBox(height: 8),
            _PlanningCard(
              title: 'Festival Planning',
              subtitle:
                  'Organize poojas, temple rituals, festive menus, and auspicious timings.',
              icon: Icons.temple_hindu_rounded,
              badgeText: 'Rituals & Poojas',
              onTap: () => _showComingSoon(context, 'Festival Planning'),
            ),
            _PlanningCard(
              title: 'Function Planning',
              subtitle:
                  'Coordinate weddings, engagements, ear-piercings, guests, and vendors.',
              icon: Icons.diversity_3_rounded,
              badgeText: 'Events & Guests',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const FunctionPlannerScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // My Plans Section
            _SectionHeader(
              title: 'My Plans',
              actionLabel: 'View All',
              onAction: () => _showComingSoon(context, 'My Plans'),
            ),
            const SizedBox(height: 8),
            ..._myPlans.map(
              (plan) => _MyPlanCard(
                plan: plan,
                onTap: () => _showComingSoon(context, plan.title),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: textTheme.titleLarge?.copyWith(color: AppColors.maroon),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

class _FestivalItem {
  const _FestivalItem({
    required this.name,
    required this.date,
    required this.daysLeft,
    required this.icon,
  });

  final String name;
  final String date;
  final String daysLeft;
  final IconData icon;
}

class _FestivalCard extends StatelessWidget {
  const _FestivalCard({required this.festival, required this.onTap});

  final _FestivalItem festival;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        width: 176,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.goldBorder, width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.maroon.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    color: AppColors.maroonSoft,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    festival.icon,
                    size: 18,
                    color: AppColors.maroon,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.goldSoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    festival.daysLeft,
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.maroonDark,
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              festival.name,
              style: textTheme.titleMedium?.copyWith(color: AppColors.maroon),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              festival.date,
              style: textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionItem {
  const _QuickActionItem({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

class _PlanningCard extends StatelessWidget {
  const _PlanningCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.badgeText,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String badgeText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: AppColors.maroon,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.gold, width: 1.2),
                ),
                child: Icon(icon, color: AppColors.goldBright, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      badgeText.toUpperCase(),
                      style: textTheme.labelSmall?.copyWith(
                        color: AppColors.goldDark,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.maroon,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.goldDark,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlanSummary {
  const _PlanSummary({
    required this.title,
    required this.category,
    required this.date,
    required this.progress,
    required this.status,
  });

  final String title;
  final String category;
  final String date;
  final double progress;
  final String status;
}

class _MyPlanCard extends StatelessWidget {
  const _MyPlanCard({required this.plan, required this.onTap});

  final _PlanSummary plan;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      plan.title,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.maroon,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
                      border: Border.all(
                        color: AppColors.goldBorder,
                        width: 0.7,
                      ),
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
              const SizedBox(height: 6),
              Text(
                '${plan.category}  •  ${plan.date}',
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: plan.progress,
                  minHeight: 7,
                  backgroundColor: AppColors.creamWarm,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.maroon,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
