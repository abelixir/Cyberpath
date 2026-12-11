import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cyberpath/core/data/cybersecurity_fundamentals_roadmap.dart';
import 'package:cyberpath/core/services/progress_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('returns not started for topics without a saved status', () async {
    expect(
      await ProgressService.getTopicStatus('topic-1'),
      ProgressService.notStarted,
    );
  });

  test('saves and returns topic statuses', () async {
    await ProgressService.setTopicStatus('topic-1', ProgressService.inProgress);

    expect(
      await ProgressService.getTopicStatus('topic-1'),
      ProgressService.inProgress,
    );
    expect(await ProgressService.getAllStatuses(), {
      'topic-1': ProgressService.inProgress,
    });
  });

  test('counts only completed topics', () async {
    final topics = [
      for (var i = 1; i <= 3; i++)
        RoadmapTopic(
          id: 'topic-$i',
          title: 'Topic $i',
          description: '',
          difficulty: 'Beginner',
          objectives: const [],
        ),
    ];
    await ProgressService.setTopicStatus('topic-1', ProgressService.completed);
    await ProgressService.setTopicStatus('topic-2', ProgressService.inProgress);

    expect(await ProgressService.getCompletedCount(topics), 1);
  });

  test('calculates overall and per-stage roadmap progress', () {
    final progress = ProgressService.calculateRoadmapProgress(
      cybersecurityFundamentalsRoadmap,
      {
        'what_is_cybersecurity': ProgressService.completed,
        'cia_triad': ProgressService.inProgress,
      },
    );

    expect(progress.totalTopics, 11);
    expect(progress.completedTopics, 1);
    expect(progress.inProgressTopics, 1);
    expect(progress.remainingTopics, 9);
    expect(progress.completionPercent, 9);
    expect(progress.stages.first.totalTopics, 4);
    expect(progress.stages.first.completedTopics, 1);
    expect(progress.stages.first.inProgressTopics, 1);
    expect(progress.stages.first.completionPercent, 25);
  });

  test('clears statuses and notes but keeps other preferences', () async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('topic_status_topic-1', ProgressService.completed);
    await prefs.setString('user_name', 'Learner');
    await prefs.setString('topic_notes_topic-1', 'Delete these notes.');

    await ProgressService.clearAllStatuses();

    expect(prefs.getString('topic_status_topic-1'), isNull);
    expect(prefs.getString('topic_notes_topic-1'), isNull);
    expect(prefs.getString('user_name'), 'Learner');
  });

  test('rejects unknown status values', () {
    expect(
      () => ProgressService.setTopicStatus('topic-1', 'unknown'),
      throwsArgumentError,
    );
  });
}
