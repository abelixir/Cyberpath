import 'package:cyberpath/core/models/study_session.dart';
import 'package:cyberpath/core/services/progress_service.dart';
import 'package:cyberpath/core/services/schedule_service.dart';
import 'package:cyberpath/core/services/user_prefs.dart';
import 'package:cyberpath/features/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows real profile data and edits the name', (tester) async {
    await UserPrefs.saveOnboarding(
      name: 'Ada Lovelace',
      career: 'Cybersecurity Fundamentals',
      level: 'Beginner',
    );
    await ProgressService.setTopicStatus(
      'what_is_cybersecurity',
      ProgressService.completed,
    );
    await ProgressService.setTopicStatus(
      'cia_triad',
      ProgressService.inProgress,
    );
    await ScheduleService.addSession(
      StudySession(
        id: 'profile-session',
        title: 'Review fundamentals',
        startTime: DateTime(2026, 12, 12, 18),
        durationMinutes: 45,
      ),
    );

    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Ada Lovelace'), findsOneWidget);
    expect(
      find.text('9% roadmap progress · 1 of 11 topics completed'),
      findsOneWidget,
    );
    expect(find.text('Study sessions'), findsOneWidget);

    await tester.tap(find.byTooltip('Edit name'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Grace Hopper');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Grace Hopper'), findsOneWidget);
    expect(await UserPrefs.getName(), 'Grace Hopper');
  });

  testWidgets('changes career path without clearing topic progress', (
    tester,
  ) async {
    await UserPrefs.saveOnboarding(
      name: 'Ada Lovelace',
      career: 'Cybersecurity Fundamentals',
      level: 'Beginner',
    );
    await ProgressService.setTopicStatus(
      'what_is_cybersecurity',
      ProgressService.completed,
    );

    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Change career path'));
    await tester.tap(find.text('Change career path'));
    await tester.pumpAndSettle();

    expect(find.text('SOC Analyst / Blue Team'), findsOneWidget);
    await tester.tap(find.text('Networking Fundamentals'));
    await tester.pumpAndSettle();

    expect(await UserPrefs.getCareer(), 'Networking Fundamentals');
    expect(
      await ProgressService.getTopicStatus('what_is_cybersecurity'),
      ProgressService.completed,
    );
    expect(
      find.text('Career path changed to Networking Fundamentals.'),
      findsOneWidget,
    );
  });
}
