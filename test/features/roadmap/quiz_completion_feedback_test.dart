import 'package:cyberpath/core/data/cybersecurity_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/quiz_questions.dart';
import 'package:cyberpath/core/services/progress_service.dart';
import 'package:cyberpath/features/roadmap/topic_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('passing a quiz confirms completion and returns to the topic', (
    tester,
  ) async {
    final topic = cybersecurityFundamentalsRoadmap.stages.first.topics.first;
    final questions = quizQuestions[topic.id]!;

    await tester.pumpWidget(
      MaterialApp(home: TopicDetailsScreen(topic: topic)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start Quiz'));
    await tester.pumpAndSettle();

    for (final question in questions) {
      final answer = find.text(question.correctAnswer);
      await tester.scrollUntilVisible(
        answer,
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      await tester.tap(answer);
      await tester.pumpAndSettle();
    }

    await tester.ensureVisible(find.text('Submit'));
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Quiz passed'), findsOneWidget);
    expect(find.text('Topic marked completed'), findsOneWidget);
    expect(find.text('Answer review'), findsOneWidget);
    expect(
      await ProgressService.getTopicStatus(topic.id),
      ProgressService.completed,
    );

    await tester.scrollUntilVisible(
      find.text('Back to Topic'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Back to Topic'));
    await tester.pumpAndSettle();

    expect(find.text('Topic completed'), findsOneWidget);
    expect(find.text('Retake Quiz'), findsOneWidget);
  });
}
