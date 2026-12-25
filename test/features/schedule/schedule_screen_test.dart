import 'package:cyberpath/features/schedule/schedule_screen.dart';
import 'package:cyberpath/shared/widgets/app_ui_components.dart';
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
    Future<void> dismissSnackBar() async {
      tester
          .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
          .hideCurrentSnackBar();
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(const MaterialApp(home: ScheduleScreen()));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'No sessions yet; plan your next study block whenever you are ready.',
      ),
      findsOneWidget,
    );
    expect(find.byType(EmptyState), findsNWidgets(2));
    expect(find.text('Make time for your next milestone'), findsOneWidget);
    expect(find.text('Create study session'), findsOneWidget);
    await tester.ensureVisible(find.text('Create study session'));
    await tester.tap(find.text('Create study session'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField),
      'Review network fundamentals',
    );
    await tester.tap(find.text('Create session'));
    await tester.pumpAndSettle();

    expect(find.text('Review network fundamentals'), findsOneWidget);
    await dismissSnackBar();
    final editButton = find.widgetWithIcon(IconButton, Icons.edit_outlined);
    expect(tester.widget<IconButton>(editButton).onPressed, isNotNull);
    await tester.ensureVisible(editButton);
    await tester.tap(editButton);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField),
      'Updated network fundamentals',
    );
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();

    expect(find.text('Review network fundamentals'), findsNothing);
    expect(find.text('Updated network fundamentals'), findsOneWidget);
    final completeButton = find.text('Mark complete');
    await tester.ensureVisible(completeButton);
    await tester.tap(completeButton);
    await tester.pumpAndSettle();

    expect(find.text('Completed'), findsOneWidget);
    await dismissSnackBar();
    final incompleteButton = find.text('Mark incomplete');
    await tester.ensureVisible(incompleteButton);
    await tester.tap(incompleteButton);
    await tester.pumpAndSettle();
    expect(find.text('Mark complete'), findsOneWidget);
    await dismissSnackBar();

    await tester.ensureVisible(find.text('Mark complete'));
    await tester.tap(find.text('Mark complete'));
    await tester.pumpAndSettle();
    await dismissSnackBar();

    final deleteButton = find.widgetWithIcon(IconButton, Icons.delete_outline);
    await tester.ensureVisible(deleteButton);
    await tester.tap(deleteButton);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Updated network fundamentals'), findsNothing);
  });
}
