import 'package:flutter/material.dart';

import '../providers/providers.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import 'login_screen.dart';

/// App settings screen with language, notification, and account settings.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _selectLanguage(BuildContext context, Locale locale) async {
    await LocaleProvider.instance.setLocale(locale);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(LocaleProvider.instance.tr('language_updated')),
        ),
      );
  }

  Future<void> _signOut(BuildContext context) async {
    await SupabaseService.instance.signOut();
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: Listenable.merge([
        LocaleProvider.instance,
        NotificationService.instance,
      ]),
      builder: (context, _) {
        final loc = LocaleProvider.instance;
        final notif = NotificationService.instance;

        return Scaffold(
          backgroundColor: AppColors.cream,
          appBar: AppBar(title: Text(loc.tr('settings'))),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Language section
                Text(
                  loc.tr('language'),
                  style: textTheme.titleLarge?.copyWith(color: AppColors.maroon),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(
                          Icons.language_rounded,
                          color: AppColors.maroon,
                        ),
                        title: Text(loc.tr('english')),
                        trailing: Icon(
                          !loc.isTamil
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          color: !loc.isTamil
                              ? AppColors.maroon
                              : AppColors.goldDark,
                        ),
                        onTap: () =>
                            _selectLanguage(context, const Locale('en')),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(
                          Icons.translate_rounded,
                          color: AppColors.maroon,
                        ),
                        title: Text(loc.tr('tamil')),
                        trailing: Icon(
                          loc.isTamil
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          color: loc.isTamil
                              ? AppColors.maroon
                              : AppColors.goldDark,
                        ),
                        onTap: () =>
                            _selectLanguage(context, const Locale('ta')),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Notifications section
                Text(
                  'Notifications',
                  style: textTheme.titleLarge?.copyWith(color: AppColors.maroon),
                ),
                const SizedBox(height: 8),
                Card(
                  child: SwitchListTile(
                    secondary: const Icon(
                      Icons.notifications_active_outlined,
                      color: AppColors.maroon,
                    ),
                    title: const Text('Local Reminders'),
                    subtitle: Text(
                      notif.permissionGranted
                          ? 'Reminders enabled'
                          : 'Tap to allow reminders',
                    ),
                    activeThumbColor: AppColors.maroon,
                    value: notif.permissionGranted,
                    onChanged: (value) async {
                      if (value) {
                        await notif.requestPermission(context);
                      } else {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text(
                                'You can manage notifications in device settings.',
                              ),
                            ),
                          );
                      }
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // Account section
                Text(
                  'Account',
                  style: textTheme.titleLarge?.copyWith(color: AppColors.maroon),
                ),
                const SizedBox(height: 8),
                Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.logout_rounded,
                      color: AppColors.error,
                    ),
                    title: Text(
                      loc.tr('sign_out'),
                      style: const TextStyle(color: AppColors.error),
                    ),
                    onTap: () => _signOut(context),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
