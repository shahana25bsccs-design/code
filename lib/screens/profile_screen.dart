import 'package:flutter/material.dart';

import '../providers/providers.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import 'login_screen.dart';
import 'settings_screen.dart';

/// User profile screen with editable display name, settings link, and logout.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? _localDisplayName;

  String get _currentName {
    if (_localDisplayName != null && _localDisplayName!.trim().isNotEmpty) {
      return _localDisplayName!.trim();
    }
    final user = SupabaseService.instance.currentUser;
    final metaName = (user?.userMetadata?['full_name'] as String?)?.trim();
    if (metaName != null && metaName.isNotEmpty) return metaName;
    return 'Guest User';
  }

  Future<void> _editProfile() async {
    final controller = TextEditingController(text: _currentName);
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Full Name',
            prefixIcon: Icon(Icons.person_outline_rounded),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    final nextName = controller.text.trim();
    controller.dispose();

    if (saved == true && nextName.isNotEmpty) {
      setState(() => _localDisplayName = nextName);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Profile updated successfully.')),
        );
    }
  }

  Future<void> _signOut() async {
    await SupabaseService.instance.signOut();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final user = SupabaseService.instance.currentUser;
    final email = user?.email ?? 'Offline preview mode';

    return ListenableBuilder(
      listenable: LocaleProvider.instance,
      builder: (context, _) {
        final loc = LocaleProvider.instance;
        return Scaffold(
          backgroundColor: AppColors.cream,
          appBar: AppBar(title: Text(loc.tr('nav_profile'))),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.maroon,
                            border: Border.all(
                              color: AppColors.gold,
                              width: 1.5,
                            ),
                          ),
                          child: const Icon(
                            Icons.person_rounded,
                            color: AppColors.goldBright,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _currentName,
                                style: textTheme.titleLarge?.copyWith(
                                  color: AppColors.maroon,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(email, style: textTheme.bodySmall),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Edit Profile',
                          onPressed: _editProfile,
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: AppColors.maroon,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.settings_outlined),
                        title: Text(loc.tr('settings')),
                        subtitle: Text(loc.isTamil ? 'தமிழ்' : 'English'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const SettingsScreen(),
                            ),
                          );
                        },
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.info_outline_rounded),
                        title: Text('${loc.tr('about')} ${loc.tr('app_name')}'),
                        subtitle: Text(loc.tr('tagline')),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  onPressed: _signOut,
                  icon: const Icon(Icons.logout_rounded),
                  label: Text(loc.tr('sign_out')),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
