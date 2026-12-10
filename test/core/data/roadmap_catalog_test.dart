import 'package:cyberpath/core/data/cybersecurity_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/networking_fundamentals_roadmap.dart';
import 'package:cyberpath/core/data/penetration_testing_roadmap.dart';
import 'package:cyberpath/core/data/roadmap_catalog.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('selects career roadmaps and falls back for unimplemented careers', () {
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
      same(cybersecurityFundamentalsRoadmap),
    );
    expect(
      roadmapForCareer('Web Application Security'),
      same(cybersecurityFundamentalsRoadmap),
    );
    expect(
      roadmapForCareer('Linux and System Administration'),
      same(cybersecurityFundamentalsRoadmap),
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
      if (topic.id.startsWith('net_') || topic.id.startsWith('pentest_')) {
        expect(topic.objectives.length, inInclusiveRange(3, 6));
      }
    }
  });
}
