import 'package:cyberpath/core/data/cybersecurity_fundamentals_roadmap.dart';
import 'package:cyberpath/features/roadmap/topic_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('saves and restores notes for the topic', (tester) async {
    const topic = RoadmapTopic(
      id: 'notes_test_topic',
      title: 'Notes Test Topic',
      description: 'A topic used to verify note persistence.',
      difficulty: 'Beginner',
      objectives: ['Explain the main idea'],
    );

    await tester.pumpWidget(
      const MaterialApp(home: TopicDetailsScreen(topic: topic)),
    );
    await tester.pumpAndSettle();

    final notesField = find.byType(TextField);
    await tester.scrollUntilVisible(notesField, 400);
    await tester.pumpAndSettle();
    await tester.enterText(notesField, 'Review the main idea tomorrow.');
    final saveButton = find.text('Save Notes');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('Notes saved'), findsOneWidget);
    expect(
      (await SharedPreferences.getInstance()).getString(
        'topic_notes_${topic.id}',
      ),
      'Review the main idea tomorrow.',
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await tester.pumpWidget(
      const MaterialApp(home: TopicDetailsScreen(topic: topic)),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.byType(TextField), 400);
    await tester.pumpAndSettle();

    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      'Review the main idea tomorrow.',
    );
  });
}
