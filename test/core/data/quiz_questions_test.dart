import 'package:cyberpath/core/data/cybersecurity_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/linux_sysadmin_quiz_questions.dart';
import 'package:cyberpath/core/data/linux_sysadmin_roadmap.dart';
import 'package:cyberpath/core/data/networking_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/penetration_testing_roadmap.dart';
import 'package:cyberpath/core/data/quiz_questions.dart';
import 'package:cyberpath/core/data/soc_analyst_quiz_questions.dart';
import 'package:cyberpath/core/data/soc_analyst_roadmap.dart';
import 'package:cyberpath/core/data/topic_resources.dart';
import 'package:cyberpath/core/data/web_security_quiz_questions.dart';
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
        expect(
          question.options,
          contains(question.correctAnswer),
          reason: 'Quiz ${entry.key}: invalid correct answer',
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

  test('every topic resource entry has secure unique URLs', () {
    for (final entry in topicResources.entries) {
      expect(
        entry.value.length,
        greaterThanOrEqualTo(2),
        reason: 'Topic ${entry.key} has too few resources',
      );
      final urls = entry.value.map((resource) => resource.url).toList();
      expect(
        urls.every((url) => url.startsWith('https://')),
        isTrue,
        reason: 'Topic ${entry.key} has a non-HTTPS URL',
      );
      expect(
        urls.toSet(),
        hasLength(urls.length),
        reason: 'Topic ${entry.key} repeats a resource URL',
      );
    }
  });

  test('new quiz options avoid silly vocabulary', () {
    final quizMaps = [
      socAnalystQuizQuestions,
      webSecurityQuizQuestions,
      linuxSysadminQuizQuestions,
    ];
    const banned = [
      'wallpaper',
      'desk',
      'printer',
      'font',
      'colour',
      'color',
      'furniture',
      'monitor calibration',
    ];

    for (final quizMap in quizMaps) {
      for (final entry in quizMap.entries) {
        for (final question in entry.value) {
          for (final option in question.options) {
            final lower = option.toLowerCase();
            for (final word in banned) {
              expect(
                lower,
                isNot(contains(word)),
                reason: 'Topic ${entry.key} contains "$word" in "$option"',
              );
            }
          }
        }
      }
    }
  });

  test('new quiz correct options are not disproportionately long', () {
    final quizMaps = [
      socAnalystQuizQuestions,
      webSecurityQuizQuestions,
      linuxSysadminQuizQuestions,
    ];

    for (final quizMap in quizMaps) {
      for (final entry in quizMap.entries) {
        for (final question in entry.value) {
          final correctLength = question.correctAnswer.length;
          final longestWrongLength = question.options
              .where((option) => option != question.correctAnswer)
              .map((option) => option.length)
              .reduce((a, b) => a > b ? a : b);
          expect(
            correctLength,
            lessThanOrEqualTo(longestWrongLength * 1.6),
            reason:
                'Topic ${entry.key}: correct option is too long for ${question.question}',
          );
        }
      }
    }
  });
}
