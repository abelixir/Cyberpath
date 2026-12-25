import 'package:cyberpath/core/services/user_prefs.dart';
import 'package:cyberpath/core/theme/app_theme.dart';
import 'package:cyberpath/features/settings/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('saves a selected theme and applies it immediately', (
    tester,
  ) async {
    AppThemeMode? appliedTheme;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.blue,
        home: SettingsScreen(onThemeChanged: (mode) => appliedTheme = mode),
      ),
    );
    await tester.pumpAndSettle();

    expect(await UserPrefs.getThemeMode(), AppThemeMode.blue);
    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();

    expect(appliedTheme, AppThemeMode.light);
    expect(await UserPrefs.getThemeMode(), AppThemeMode.light);
  });

  testWidgets('persists reminders switch state', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SettingsScreen()));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView), const Offset(0, -200));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(await UserPrefs.areRemindersEnabled(), isFalse);
  });
}
