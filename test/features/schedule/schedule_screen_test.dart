import 'package:cyberpath/features/schedule/schedule_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('creates, completes, and deletes a study session', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ScheduleScreen()));
    await tester.pumpAndSettle();

    expect(
      find.text('No upcoming sessions. Add one to plan your next study block.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Add Study Session'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField),
      'Review network fundamentals',
    );
    await tester.tap(find.text('Create session'));
    await tester.pumpAndSettle();

    expect(find.text('Review network fundamentals'), findsOneWidget);
    final completeButton = find.text('Mark complete');
    await tester.ensureVisible(completeButton);
    await tester.tap(completeButton);
    await tester.pumpAndSettle();

    expect(find.text('Completed'), findsOneWidget);
    final deleteButton = find.byTooltip('Delete session');
    await tester.ensureVisible(deleteButton);
    await tester.tap(deleteButton);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Review network fundamentals'), findsNothing);
  });
}
