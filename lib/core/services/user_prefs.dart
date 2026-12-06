import 'package:shared_preferences/shared_preferences.dart';

class UserPrefs {
  static const _keyOnboardingDone = 'onboarding_done';
  static const _keyName = 'user_name';
  static const _keyCareer = 'user_career';
  static const _keyLevel = 'user_level';

  static Future<bool> isOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyOnboardingDone) ?? false;
  }

  static Future<void> saveOnboarding({
    required String name,
    required String career,
    required String level,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOnboardingDone, true);
    await prefs.setString(_keyName, name.trim());
    await prefs.setString(_keyCareer, career);
    await prefs.setString(_keyLevel, level);
  }

  static Future<String> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyName) ?? 'Learner';
  }

  static Future<String> getCareer() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyCareer) ?? 'Cybersecurity Fundamentals';
  }

  static Future<String> getLevel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLevel) ?? 'Complete Beginner';
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}