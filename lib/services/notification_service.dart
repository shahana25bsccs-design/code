import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Represents a locally scheduled reminder.
class ScheduledReminder {
  const ScheduledReminder({
    required this.id,
    required this.title,
    required this.scheduledAt,
  });

  final String id;
  final String title;
  final DateTime scheduledAt;
}

/// Lightweight local reminder & notification permission service.
///
/// Handles permission prompting gracefully and stores scheduled reminders
/// in memory without requiring extra platform plugin setup.
class NotificationService extends ChangeNotifier {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  bool _permissionGranted = false;
  final List<ScheduledReminder> _reminders = [];

  bool get permissionGranted => _permissionGranted;
  List<ScheduledReminder> get reminders => List.unmodifiable(_reminders);

  /// Prompts the user for notification permission if it has not been granted.
  Future<bool> requestPermission(BuildContext context) async {
    if (_permissionGranted) return true;

    final granted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Allow Notifications?'),
        content: const Text(
          'THIRUVILA would like to send local reminders for upcoming '
          'festivals, family functions, and task deadlines.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Not Now'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.maroon,
              foregroundColor: AppColors.white,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Allow'),
          ),
        ],
      ),
    );

    if (granted == true) {
      _permissionGranted = true;
      notifyListeners();
    }
    return _permissionGranted;
  }

  /// Schedules a local reminder for [scheduledAt].
  void scheduleReminder({
    required String title,
    required DateTime scheduledAt,
  }) {
    _reminders.insert(
      0,
      ScheduledReminder(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        scheduledAt: scheduledAt,
      ),
    );
    notifyListeners();
  }

  void cancelReminder(String id) {
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
  }
}
