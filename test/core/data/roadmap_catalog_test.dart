import 'package:cyberpath/core/data/cybersecurity_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/linux_sysadmin_roadmap.dart';
import 'package:cyberpath/core/data/networking_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/penetration_testing_roadmap.dart';
import 'package:cyberpath/core/data/roadmap_catalog.dart';
import 'package:cyberpath/core/data/soc_analyst_roadmap.dart';
import 'package:cyberpath/core/data/web_security_roadmap.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('selects all career roadmaps', () {
    expect(
      roadmapForCareer('Cybersecurity Fundamentals'),
      same(cybersecurityFundamentalsRoadmap),
    );
    expect(
      roadmapForCareer('Networking Fundamentals'),
      same(networkingFundamentalsRoadmap),
    );
    expect(
      roadmapForCareer('Penetration Testing'),
      same(penetrationTestingRoadmap),
    );
    expect(
      roadmapForCareer('SOC Analyst / Blue Team'),
      same(socAnalystRoadmap),
    );
    expect(
      roadmapForCareer('Web Application Security'),
      same(webSecurityRoadmap),
    );
    expect(
      roadmapForCareer('Linux and System Administration'),
      same(linuxSysadminRoadmap),
    );
    expect(
      roadmapForCareer('Unknown career'),
      same(cybersecurityFundamentalsRoadmap),
    );
  });

  test('roadmap topic IDs and prerequisites are valid and unique', () {
    final roadmaps = [
      cybersecurityFundamentalsRoadmap,
      networkingFundamentalsRoadmap,
      penetrationTestingRoadmap,
      socAnalystRoadmap,
      webSecurityRoadmap,
      linuxSysadminRoadmap,
    ];
    final topics = roadmaps
        .expand((roadmap) => roadmap.stages)
        .expand((stage) => stage.topics)
        .toList();
    final topicIds = topics.map((topic) => topic.id).toSet();

    expect(topicIds, hasLength(topics.length));
    for (final topic in topics) {
      expect(topic.id, matches(RegExp(r'^[a-z][a-z0-9_]*$')));
      expect(
        topic.prerequisites.every(topicIds.contains),
        isTrue,
        reason: '${topic.title} has an unknown prerequisite',
      );
      expect(
        topic.difficulty,
        anyOf('Beginner', 'Intermediate'),
        reason: '${topic.title} has an invalid difficulty',
      );
      if (topic.id.startsWith('net_') || topic.id.startsWith('pentest_')) {
        expect(topic.objectives.length, inInclusiveRange(3, 6));
      }
    }
  });

  test('recommended start stage follows experience level', () {
    expect(recommendedStartStage('Complete Beginner', 3), 0);
    expect(recommendedStartStage('Some Knowledge', 3), 1);
    expect(recommendedStartStage('Intermediate', 3), 2);
    expect(recommendedStartStage('Intermediate', 1), 0);
  });
}
