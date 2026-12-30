import 'package:flutter_test/flutter_test.dart';
import 'package:thiruvila/main.dart';
import 'package:thiruvila/screens/screens.dart';
import 'package:thiruvila/utils/utils.dart';

void main() {
  testWidgets('SplashScreen navigates to OnboardingScreen and LoginScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ThiruvilaApp());

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('Celebrate Every Sacred Festival'), findsOneWidget);

    // Advance to page 2
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Plan Grand Functions With Ease'), findsOneWidget);

    // Advance to page 3
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Bring Every Generation Together'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    // Tap Get Started to navigate to LoginScreen
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
