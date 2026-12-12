import 'package:cyberpath/core/data/cybersecurity_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/linux_sysadmin_roadmap.dart';
import 'package:cyberpath/core/data/networking_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/penetration_testing_roadmap.dart';
import 'package:cyberpath/core/data/soc_analyst_roadmap.dart';
import 'package:cyberpath/core/data/topic_activities.dart';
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
  final topicIds = roadmaps
      .expand((roadmap) => roadmap.stages)
      .expand((stage) => stage.topics)
      .map((topic) => topic.id)
      .toSet();

  test('every roadmap topic has exactly three valid activities', () {
    for (final topicId in topicIds) {
      expect(topicActivities, contains(topicId), reason: 'Missing $topicId');

      final activities = topicActivities[topicId]!;
      expect(activities, hasLength(3), reason: 'Topic $topicId');
      for (final activity in activities) {
        expect(activity.trim(), isNotEmpty, reason: 'Topic $topicId');
      }
      expect(
        activities.toSet(),
        hasLength(3),
        reason: 'Repeated activity in $topicId',
      );
    }
  });

  test('every activity key is a real roadmap topic ID', () {
    for (final topicId in topicActivities.keys) {
      expect(topicIds, contains(topicId), reason: 'Unknown topic ID: $topicId');
    }
  });
}
