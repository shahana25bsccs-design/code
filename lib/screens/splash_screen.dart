import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/theme.dart';
import '../utils/utils.dart';
import 'onboarding_screen.dart';

/// Traditional Indian splash screen for THIRUVILA.
///
/// Displays a gilded lotus/mandala emblem, the app name, and tagline on a deep
/// maroon backdrop, then navigates to [OnboardingScreen] after a short delay.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _scaleAnimation = Tween<double>(begin: 0.88, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();

    _navigationTimer = Timer(AppConstants.splashDuration, _goToOnboarding);
  }

  void _goToOnboarding() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => const OnboardingScreen(),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.15),
              radius: 1.15,
              colors: [
                AppColors.maroonLight,
                AppColors.maroon,
                AppColors.maroonDark,
              ],
            ),
          ),
          child: Stack(
            children: [
              // Subtle background mandala pattern
              const Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(painter: _MandalaPatternPainter()),
                ),
              ),
              // Royal double gold border frame
              Positioned.fill(
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.gold.withValues(alpha: 0.45),
                          width: 1.2,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.goldBright.withValues(alpha: 0.25),
                              width: 0.8,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Center brand emblem, name, and tagline
              SafeArea(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: ScaleTransition(
                        scale: _scaleAnimation,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Sacred lotus / diya medallion
                            Container(
                              width: 112,
                              height: 112,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.maroonDark.withValues(
                                  alpha: 0.55,
                                ),
                                border: Border.all(
                                  color: AppColors.goldBright,
                                  width: 1.8,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.gold.withValues(
                                      alpha: 0.25,
                                    ),
                                    blurRadius: 24,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: const CustomPaint(
                                painter: _LotusEmblemPainter(),
                              ),
                            ),
                            const SizedBox(height: 28),
                            // App Name
                            Text(
                              AppConstants.appName,
                              style: const TextStyle(
                                fontFamily: AppTextStyles.displayFontFamily,
                                fontSize: 38,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 6,
                                color: AppColors.goldSoft,
                                shadows: [
                                  Shadow(
                                    color: Color(0x66000000),
                                    offset: Offset(0, 2),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 14),
                            // Ornamental gold divider
                            const _OrnamentalDivider(),
                            const SizedBox(height: 16),
                            // Tagline
                            Text(
                              AppConstants.appTagline,
                              style: TextStyle(
                                fontFamily: AppTextStyles.displayFontFamily,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.6,
                                height: 1.45,
                                color: AppColors.cream.withValues(alpha: 0.92),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Subtle bottom loading indicator
              Positioned(
                left: 0,
                right: 0,
                bottom: 52,
                child: SafeArea(
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: const Center(
                      child: SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.goldBright,
                          ),
                        ),
                      ),
                    ),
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

class _OrnamentalDivider extends StatelessWidget {
  const _OrnamentalDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 48,
          height: 1,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.transparent, AppColors.goldBright],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Transform.rotate(
          angle: math.pi / 4,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: AppColors.goldBright,
              border: Border.all(color: AppColors.goldSoft, width: 0.6),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 48,
          height: 1,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.goldBright, Colors.transparent],
            ),
          ),
        ),
      ],
    );
  }
}

/// Paints subtle concentric mandala rings in the splash backdrop.
class _MandalaPatternPainter extends CustomPainter {
  const _MandalaPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.45);
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = AppColors.gold.withValues(alpha: 0.12);

    final petalPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = AppColors.goldBright.withValues(alpha: 0.10);

    final radii = [
      size.shortestSide * 0.34,
      size.shortestSide * 0.48,
      size.shortestSide * 0.62,
    ];

    for (final r in radii) {
      canvas.drawCircle(center, r, ringPaint);
    }

    const petalCount = 12;
    final outerRadius = size.shortestSide * 0.48;
    for (int i = 0; i < petalCount; i++) {
      final angle = (2 * math.pi / petalCount) * i;
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);
      final path = Path()
        ..moveTo(0, -outerRadius * 0.68)
        ..quadraticBezierTo(
          outerRadius * 0.14,
          -outerRadius * 0.86,
          0,
          -outerRadius,
        )
        ..quadraticBezierTo(
          -outerRadius * 0.14,
          -outerRadius * 0.86,
          0,
          -outerRadius * 0.68,
        );
      canvas.drawPath(path, petalPaint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Paints a stylized sacred lotus emblem in royal gold.
class _LotusEmblemPainter extends CustomPainter {
  const _LotusEmblemPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 + 6);
    final goldFill = Paint()
      ..style = PaintingStyle.fill
      ..color = AppColors.goldBright.withValues(alpha: 0.9);
    final goldOutline = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = AppColors.goldSoft;

    void drawPetal(double angle, double length, double width) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);
      final path = Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(width, -length * 0.5, 0, -length)
        ..quadraticBezierTo(-width, -length * 0.5, 0, 0);
      canvas.drawPath(path, goldFill);
      canvas.drawPath(path, goldOutline);
      canvas.restore();
    }

    // Outer petals
    drawPetal(-0.95, 34, 10);
    drawPetal(0.95, 34, 10);
    // Mid petals
    drawPetal(-0.48, 38, 12);
    drawPetal(0.48, 38, 12);
    // Center petal
    drawPetal(0, 42, 13);

    // Golden base arc
    final basePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..color = AppColors.goldSoft;
    canvas.drawArc(
      Rect.fromCenter(center: Offset(center.dx, center.dy - 2), width: 46, height: 18),
      0.15,
      math.pi - 0.3,
      false,
      basePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
