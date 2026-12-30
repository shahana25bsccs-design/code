import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/app_strings.dart';

/// Manages the selected app language (`en` or `ta`) and persists it across
/// app restarts using [SharedPreferences].
class LocaleProvider extends ChangeNotifier {
  LocaleProvider._();

  static final LocaleProvider instance = LocaleProvider._();
  static const String _prefKey = 'thiruvila_locale_code';

  Locale _locale = const Locale('en');

  Locale get locale => _locale;
  bool get isTamil => _locale.languageCode == 'ta';

  /// Shorthand translator for the currently active language.
  String tr(String key) => AppStrings.tr(key, isTamil: isTamil);

  /// Loads the persisted language preference on app startup.
  Future<void> loadSavedLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(_prefKey);
      if (code == 'ta' || code == 'en') {
        _locale = Locale(code!);
        notifyListeners();
      }
    } catch (_) {
      // Keep default English locale if preferences are unavailable (e.g. tests).
    }
  }

  /// Updates and persists the selected language.
  Future<void> setLocale(Locale locale) async {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefKey, locale.languageCode);
    } catch (_) {
      // Ignore persistence errors in restricted environments.
    }
  }
}
