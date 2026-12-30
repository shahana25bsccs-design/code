import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/theme.dart';
import '../utils/utils.dart';
import 'login_screen.dart';

/// Three-page onboarding flow introducing festival planning, function planning,
/// and family celebrations.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<_OnboardingPageData> _pages = [
    _OnboardingPageData(
      eyebrow: 'FESTIVAL PLANNING',
      title: 'Celebrate Every Sacred Festival',
      description:
          'Organize poojas, temple rituals, festive menus, and auspicious timings '
          'effortlessly so every celebration feels serene and joyful.',
      illustration: _IllustrationType.festival,
    ),
    _OnboardingPageData(
      eyebrow: 'FUNCTION PLANNING',
      title: 'Plan Grand Functions With Ease',
      description:
          'Manage weddings, engagements, ear-piercings, and milestone events with '
          'checklists, guest lists, and vendor coordination in one place.',
      illustration: _IllustrationType.function,
    ),
    _OnboardingPageData(
      eyebrow: 'FAMILY CELEBRATIONS',
      title: 'Bring Every Generation Together',
      description:
          'Share invitations, assign family responsibilities, and preserve cherished '
          'memories from every gathering for years to come.',
      illustration: _IllustrationType.family,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToLogin() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => const LoginScreen(),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    } else {
      _goToLogin();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isLastPage = _currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with brand label and Skip button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppConstants.appName,
                    style: textTheme.titleMedium?.copyWith(
                      fontFamily: AppTextStyles.displayFontFamily,
                      color: AppColors.maroon,
                      letterSpacing: 2.2,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextButton(
                    onPressed: _goToLogin,
                    child: Text(
                      isLastPage ? '' : 'Skip',
                      style: const TextStyle(
                        color: AppColors.maroon,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // PageView with 3 onboarding pages
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  return _OnboardingPageView(data: _pages[index]);
                },
              ),
            ),
            // Bottom indicator dots + action button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_pages.length, (index) {
                      final isActive = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutCubic,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: isActive ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isActive
                              ? AppColors.maroon
                              : AppColors.goldBorder.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: isLastPage
                        ? ElevatedButton(
                            onPressed: _goToLogin,
                            child: const Text('Get Started'),
                          )
                        : ElevatedButton(
                            onPressed: _nextPage,
                            child: const Text('Next'),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _IllustrationType { festival, function, family }

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.illustration,
  });

  final String eyebrow;
  final String title;
  final String description;
  final _IllustrationType illustration;
}

class _OnboardingPageView extends StatelessWidget {
  const _OnboardingPageView({required this.data});

  final _OnboardingPageData data;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Framed traditional illustration card
            Container(
              width: 210,
              height: 210,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.gold, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.maroon.withValues(alpha: 0.12),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const RadialGradient(
                      colors: [
                        AppColors.maroonLight,
                        AppColors.maroon,
                        AppColors.maroonDark,
                      ],
                    ),
                    border: Border.all(
                      color: AppColors.goldBright.withValues(alpha: 0.7),
                      width: 1,
                    ),
                  ),
                  child: CustomPaint(
                    painter: _OnboardingIllustrationPainter(data.illustration),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            // Eyebrow label
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.goldSoft,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.goldBorder, width: 0.8),
              ),
              child: Text(
                data.eyebrow,
                style: textTheme.labelSmall?.copyWith(
                  color: AppColors.maroon,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 14),
            // Title
            Text(
              data.title,
              style: textTheme.headlineLarge?.copyWith(color: AppColors.maroon),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            // Description
            Text(
              data.description,
              style: textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondaryLight,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingIllustrationPainter extends CustomPainter {
  const _OnboardingIllustrationPainter(this.type);

  final _IllustrationType type;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Subtle decorative outer ring
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = AppColors.goldBright.withValues(alpha: 0.35);
    canvas.drawCircle(center, size.shortestSide * 0.42, ringPaint);

    switch (type) {
      case _IllustrationType.festival:
        _paintFestivalDiya(canvas, center);
      case _IllustrationType.function:
        _paintFunctionKalash(canvas, center);
      case _IllustrationType.family:
        _paintFamilyCelebration(canvas, center);
    }
  }

  void _paintFestivalDiya(Canvas canvas, Offset center) {
    final goldFill = Paint()..color = AppColors.goldBright;
    final creamFill = Paint()..color = AppColors.goldSoft;
    final maroonStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..color = AppColors.maroonDark;

    // Radiance arcs behind flame
    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = AppColors.goldSoft.withValues(alpha: 0.55);
    canvas.drawCircle(Offset(center.dx, center.dy - 24), 24, glowPaint);
    canvas.drawCircle(Offset(center.dx, center.dy - 24), 36, glowPaint);

    // Flame
    final flamePath = Path()
      ..moveTo(center.dx, center.dy - 48)
      ..quadraticBezierTo(
        center.dx + 18,
        center.dy - 22,
        center.dx,
        center.dy - 2,
      )
      ..quadraticBezierTo(
        center.dx - 18,
        center.dy - 22,
        center.dx,
        center.dy - 48,
      );
    canvas.drawPath(flamePath, goldFill);

    final innerFlame = Path()
      ..moveTo(center.dx, center.dy - 36)
      ..quadraticBezierTo(
        center.dx + 9,
        center.dy - 20,
        center.dx,
        center.dy - 6,
      )
      ..quadraticBezierTo(
        center.dx - 9,
        center.dy - 20,
        center.dx,
        center.dy - 36,
      );
    canvas.drawPath(innerFlame, creamFill);

    // Diya bowl
    final bowlPath = Path()
      ..moveTo(center.dx - 52, center.dy + 6)
      ..quadraticBezierTo(
        center.dx,
        center.dy + 54,
        center.dx + 52,
        center.dy + 6,
      )
      ..quadraticBezierTo(
        center.dx,
        center.dy + 20,
        center.dx - 52,
        center.dy + 6,
      );
    canvas.drawPath(bowlPath, goldFill);
    canvas.drawPath(bowlPath, maroonStroke);

    // Pedestal
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(center.dx, center.dy + 40),
          width: 34,
          height: 8,
        ),
        const Radius.circular(4),
      ),
      creamFill,
    );
  }

  void _paintFunctionKalash(Canvas canvas, Offset center) {
    final goldFill = Paint()..color = AppColors.goldBright;
    final creamFill = Paint()..color = AppColors.goldSoft;
    final leafPaint = Paint()..color = AppColors.gold;

    // Five mango leaves fanning above the pot
    const angles = [-0.85, -0.42, 0.0, 0.42, 0.85];
    for (final angle in angles) {
      canvas.save();
      canvas.translate(center.dx, center.dy - 14);
      canvas.rotate(angle);
      final leaf = Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(11, -22, 0, -40)
        ..quadraticBezierTo(-11, -22, 0, 0);
      canvas.drawPath(leaf, leafPaint);
      canvas.restore();
    }

    // Coconut on top
    canvas.drawCircle(Offset(center.dx, center.dy - 24), 14, creamFill);

    // Kalash pot neck
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(center.dx, center.dy - 4),
          width: 36,
          height: 12,
        ),
        const Radius.circular(6),
      ),
      goldFill,
    );

    // Kalash pot body
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy + 22),
        width: 72,
        height: 56,
      ),
      goldFill,
    );

    // Decorative band across pot
    final bandPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = AppColors.maroonDark;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy + 22),
        width: 68,
        height: 18,
      ),
      0.1,
      math.pi - 0.2,
      false,
      bandPaint,
    );
  }

  void _paintFamilyCelebration(Canvas canvas, Offset center) {
    final goldFill = Paint()..color = AppColors.goldBright;
    final creamFill = Paint()..color = AppColors.goldSoft;

    // Garland arch at top
    final archPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = AppColors.goldBright;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy - 4),
        width: 112,
        height: 84,
      ),
      math.pi,
      math.pi,
      false,
      archPaint,
    );

    // Garland beads along arch
    for (int i = 0; i <= 8; i++) {
      final t = math.pi + (math.pi * i / 8);
      final x = center.dx + 56 * math.cos(t);
      final y = (center.dy - 4) + 42 * math.sin(t);
      canvas.drawCircle(Offset(x, y), i.isEven ? 4 : 3, creamFill);
    }

    // Stylized family silhouette (center taller + two beside)
    void drawPerson(Offset head, double bodyWidth, double bodyHeight) {
      canvas.drawCircle(head, bodyWidth * 0.34, creamFill);
      final body = Path()
        ..moveTo(head.dx - bodyWidth / 2, head.dy + bodyHeight)
        ..quadraticBezierTo(
          head.dx,
          head.dy + bodyWidth * 0.2,
          head.dx + bodyWidth / 2,
          head.dy + bodyHeight,
        )
        ..close();
      canvas.drawPath(body, goldFill);
    }

    drawPerson(Offset(center.dx - 30, center.dy + 4), 28, 38);
    drawPerson(Offset(center.dx + 30, center.dy + 4), 28, 38);
    drawPerson(Offset(center.dx, center.dy - 4), 32, 46);
  }

  @override
  bool shouldRepaint(covariant _OnboardingIllustrationPainter oldDelegate) {
    return oldDelegate.type != type;
  }
}
