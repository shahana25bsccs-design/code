import 'package:flutter/material.dart';

import 'providers/providers.dart';
import 'screens/screens.dart';
import 'services/services.dart';
import 'theme/theme.dart';
import 'utils/utils.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocaleProvider.instance.loadSavedLocale();
  await SupabaseService.instance.initialize();
  runApp(const ThiruvilaApp());
}

class ThiruvilaApp extends StatelessWidget {
  const ThiruvilaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: LocaleProvider.instance,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appName,
          locale: LocaleProvider.instance.locale,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.system,
          home: const SplashScreen(),
        );
      },
    );
  }
}
