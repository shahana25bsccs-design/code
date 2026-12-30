import 'package:flutter/material.dart';

import '../models/models.dart';
import '../theme/theme.dart';
import 'festival_planner_screen.dart';
import 'special_festival_planner_screen.dart';

/// Detailed view for a selected Indian festival.
class FestivalDetailScreen extends StatelessWidget {
  const FestivalDetailScreen({super.key, required this.festival});

  final FestivalModel festival;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(festival.name)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            // Hero visual banner
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    festival.accentColor,
                    AppColors.maroon,
                    AppColors.maroonDark,
                  ],
                ),
                border: Border.all(color: AppColors.gold, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.maroon.withValues(alpha: 0.2),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -20,
                    bottom: -20,
                    child: Icon(
                      festival.icon,
                      size: 160,
                      color: AppColors.goldBright.withValues(alpha: 0.14),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.goldSoft,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                festival.category.toUpperCase(),
                                style: textTheme.labelSmall?.copyWith(
                                  color: AppColors.maroonDark,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.1,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.maroonDark.withValues(
                                  alpha: 0.65,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: AppColors.goldBright.withValues(
                                    alpha: 0.6,
                                  ),
                                ),
                              ),
                              child: Text(
                                festival.month,
                                style: textTheme.labelSmall?.copyWith(
                                  color: AppColors.goldSoft,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          festival.name,
                          style: textTheme.displaySmall?.copyWith(
                            color: AppColors.goldSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // About card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About the Festival',
                      style: textTheme.titleLarge?.copyWith(
                        color: AppColors.maroon,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      festival.fullDescription,
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Key traditions card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Key Traditions & Rituals',
                      style: textTheme.titleLarge?.copyWith(
                        color: AppColors.maroon,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...festival.traditions.map(
                      (tradition) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 3),
                              child: Icon(
                                Icons.auto_awesome_rounded,
                                size: 16,
                                color: AppColors.goldDark,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                tradition,
                                style: textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: () {
                final Widget destination;
                if (festival.id == 'pongal') {
                  destination = SpecialFestivalPlannerScreen.pongal();
                } else if (festival.id == 'deepavali') {
                  destination = SpecialFestivalPlannerScreen.diwali();
                } else {
                  destination =
                      FestivalPlannerScreen(initialFestival: festival.name);
                }
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => destination),
                );
              },
              icon: const Icon(Icons.event_available_rounded),
              label: Text('Plan ${festival.name}'),
            ),
          ],
        ),
      ),
    );
  }
}
