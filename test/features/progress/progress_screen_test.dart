import 'package:cyberpath/core/services/progress_service.dart';
import 'package:cyberpath/features/progress/progress_screen.dart';
import 'package:cyberpath/shared/widgets/app_ui_components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('encourages learners before their first completed topic', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ProgressScreen()));
    await tester.pumpAndSettle();

    expect(find.byType(EmptyState), findsOneWidget);
    expect(find.text('Your learning journey starts here'), findsOneWidget);
    expect(find.text('Every expert starts with one topic.'), findsOneWidget);
    expect(find.text('Stage progress'), findsOneWidget);
  });

  testWidgets('refreshes completed topic totals when the token changes', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: ProgressScreen(refreshToken: 0)),
    );
    await tester.pumpAndSettle();
    final completedStat = find.widgetWithText(StatCard, 'Completed');
    expect(
      find.descendant(of: completedStat, matching: find.text('0')),
      findsOneWidget,
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'topic_status_what_is_cybersecurity',
      ProgressService.completed,
    );
    await tester.pumpWidget(
      const MaterialApp(home: ProgressScreen(refreshToken: 1)),
    );
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: completedStat, matching: find.text('1')),
      findsOneWidget,
    );
  });
}
