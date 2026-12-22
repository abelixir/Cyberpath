import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

class UserPrefs {
  static const _keyOnboardingDone = 'onboarding_done';
  static const _keyName = 'user_name';
  static const _keyCareer = 'user_career';
  static const _keyLevel = 'user_level';
  static const _keyTheme = 'app_theme';
  static const _keyRemindersEnabled = 'study_reminders_enabled';

  static Future<bool> isOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyOnboardingDone) ?? false;
  }

  static Future<void> saveOnboarding({
    required String name,
    required String career,
    required String level,
  }) async {
    final trimmedName = name.trim();
    final trimmedCareer = career.trim();
    final trimmedLevel = level.trim();
    if (trimmedName.isEmpty || trimmedCareer.isEmpty || trimmedLevel.isEmpty) {
      throw ArgumentError('Name, career, and experience level are required.');
    }

    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setBool(_keyOnboardingDone, false) ||
        !await prefs.setString(_keyName, trimmedName) ||
        !await prefs.setString(_keyCareer, trimmedCareer) ||
        !await prefs.setString(_keyLevel, trimmedLevel) ||
        !await prefs.setBool(_keyOnboardingDone, true)) {
      throw StateError('Unable to save onboarding preferences.');
    }
  }

  static Future<String> getName() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(_keyName)?.trim();
    return name == null || name.isEmpty ? 'Learner' : name;
  }

  static Future<String> getCareer() async {
    final prefs = await SharedPreferences.getInstance();
    final career = prefs.getString(_keyCareer)?.trim();
    return career == null || career.isEmpty
        ? 'Cybersecurity Fundamentals'
        : career;
  }

  static Future<void> saveCareer(String career) async {
    final trimmedCareer = career.trim();
    if (trimmedCareer.isEmpty) {
      throw ArgumentError.value(career, 'career', 'Must not be empty.');
    }

    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setString(_keyCareer, trimmedCareer)) {
      throw StateError('Unable to save your career path.');
    }
  }

  static Future<String> getLevel() async {
    final prefs = await SharedPreferences.getInstance();
    final level = prefs.getString(_keyLevel)?.trim();
    return level == null || level.isEmpty ? 'Complete Beginner' : level;
  }

  static Future<AppThemeMode> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_keyTheme);
    return AppThemeMode.values.firstWhere(
      (mode) => mode.name == value,
      orElse: () => AppThemeMode.blue,
    );
  }

  static Future<void> saveThemeMode(AppThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setString(_keyTheme, mode.name)) {
      throw StateError('Unable to save your theme preference.');
    }
  }

  static Future<bool> areRemindersEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyRemindersEnabled) ?? true;
  }

  static Future<void> saveRemindersEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setBool(_keyRemindersEnabled, enabled)) {
      throw StateError('Unable to save your reminder preference.');
    }
  }

  static Future<void> saveName(String name) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Must not be empty.');
    }

    final prefs = await SharedPreferences.getInstance();
    final saved = await prefs.setString(_keyName, trimmedName);
    if (!saved) {
      throw Exception('Unable to save your name.');
    }
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
