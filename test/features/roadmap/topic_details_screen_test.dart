import 'package:cyberpath/core/data/cybersecurity_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/topic_activities.dart';
import 'package:cyberpath/features/roadmap/topic_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows the first practical activity for a topic', (tester) async {
    final topic = cybersecurityFundamentalsRoadmap.stages.first.topics.first;

    await tester.pumpWidget(
      MaterialApp(home: TopicDetailsScreen(topic: topic)),
    );
    await tester.pumpAndSettle();

    final activityFinder = find.text(topicActivities[topic.id]!.first);
    await tester.scrollUntilVisible(activityFinder, 400);
    await tester.pumpAndSettle();

    expect(activityFinder, findsOneWidget);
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
    expect(find.text('Saved notes loaded'), findsOneWidget);
  });

  testWidgets('status actions reflect and persist the current status', (
    tester,
  ) async {
    const topic = RoadmapTopic(
      id: 'status_test_topic',
      title: 'Status Test Topic',
      description: 'A topic used to verify status actions.',
      difficulty: 'Beginner',
      objectives: ['Explain the main idea'],
    );

    await tester.pumpWidget(
      const MaterialApp(home: TopicDetailsScreen(topic: topic)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Topic details'), findsOneWidget);
    expect(find.text('Status Test Topic'), findsOneWidget);
    expect(find.text('Not Started'), findsOneWidget);
    expect(find.text('Mark as In Progress'), findsOneWidget);
    expect(find.text('Mark as Completed'), findsOneWidget);

    await tester.tap(find.text('Mark as In Progress'));
    await tester.pumpAndSettle();

    expect(find.text('Mark as In Progress'), findsNothing);
    expect(find.text('In Progress'), findsWidgets);
    expect(find.text('Mark as Completed'), findsOneWidget);
    expect(
      (await SharedPreferences.getInstance()).getString(
        'topic_status_${topic.id}',
      ),
      'in_progress',
    );

    await tester.tap(find.text('Mark as Completed'));
    await tester.pumpAndSettle();

    expect(find.text('Topic completed'), findsOneWidget);
    expect(
      find.text('Topic completed. Your progress has been saved.'),
      findsOneWidget,
    );
    expect(find.text('Completed'), findsWidgets);
    expect(find.text('Back to In Progress'), findsOneWidget);
    expect(
      (await SharedPreferences.getInstance()).getString(
        'topic_status_${topic.id}',
      ),
      'completed',
    );

    await tester.tap(find.text('Back to In Progress'));
    await tester.pumpAndSettle();

    expect(find.text('In Progress'), findsWidgets);
    expect(find.text('Mark as Completed'), findsOneWidget);
    expect(
      (await SharedPreferences.getInstance()).getString(
        'topic_status_${topic.id}',
      ),
      'in_progress',
    );
  });
}
