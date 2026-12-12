import 'package:cyberpath/core/data/cybersecurity_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/linux_sysadmin_roadmap.dart';
import 'package:cyberpath/core/data/networking_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/penetration_testing_roadmap.dart';
import 'package:cyberpath/core/data/quiz_questions.dart';
import 'package:cyberpath/core/data/soc_analyst_roadmap.dart';
import 'package:cyberpath/core/data/topic_resources.dart';
import 'package:cyberpath/core/data/web_security_roadmap.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final roadmaps = [
    cybersecurityFundamentalsRoadmap,
    networkingFundamentalsRoadmap,
    penetrationTestingRoadmap,
    socAnalystRoadmap,
    webSecurityRoadmap,
    linuxSysadminRoadmap,
  ];

  test('every roadmap topic has a quiz', () {
    final topicIds = roadmaps
        .expand((roadmap) => roadmap.stages)
        .expand((stage) => stage.topics)
        .map((topic) => topic.id)
        .toSet();

    for (final topicId in topicIds) {
      expect(
        quizQuestions,
        contains(topicId),
        reason: 'Missing quiz for $topicId',
      );
    }
  });

  test('all quizzes have valid questions', () {
    for (final entry in quizQuestions.entries) {
      expect(entry.value, hasLength(4), reason: 'Quiz ${entry.key}');

      for (final question in entry.value) {
        expect(
          question.options.toSet().length,
          greaterThanOrEqualTo(3),
          reason: 'Quiz ${entry.key}: ${question.question}',
        );
        expect(
          question.explanation.trim(),
          isNotEmpty,
          reason: 'Quiz ${entry.key}: ${question.question}',
        );
      }
    }
  });

  test('every quiz key is a real roadmap topic ID', () {
    final topicIds = roadmaps
        .expand((roadmap) => roadmap.stages)
        .expand((stage) => stage.topics)
        .map((topic) => topic.id)
        .toSet();

    for (final quizKey in quizQuestions.keys) {
      expect(topicIds, contains(quizKey), reason: 'Unknown topic ID: $quizKey');
    }
  });

  test('every new topic has at least two resources', () {
    final newRoadmaps = [
      socAnalystRoadmap,
      webSecurityRoadmap,
      linuxSysadminRoadmap,
    ];
    final topicIds = newRoadmaps
        .expand((roadmap) => roadmap.stages)
        .expand((stage) => stage.topics)
        .map((topic) => topic.id);

    for (final topicId in topicIds) {
      expect(
        topicResources[topicId]?.length,
        greaterThanOrEqualTo(2),
        reason: 'Missing resources for $topicId',
      );
    }
  });
}
