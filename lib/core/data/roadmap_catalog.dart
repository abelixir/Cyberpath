import 'cybersecurity_fundamentals_roadmap.dart';
import 'linux_sysadmin_roadmap.dart';
import 'networking_fundamentals_roadmap.dart';
import 'penetration_testing_roadmap.dart';
import 'soc_analyst_roadmap.dart';
import 'web_security_roadmap.dart';

const _cataloguedRoadmaps = [
  cybersecurityFundamentalsRoadmap,
  networkingFundamentalsRoadmap,
  penetrationTestingRoadmap,
  socAnalystRoadmap,
  webSecurityRoadmap,
  linuxSysadminRoadmap,
];

const comingSoonCareers = <String>{};

int recommendedStartStage(String level, int stageCount) {
  if (stageCount <= 0) return 0;
  final index = switch (level) {
    'Some Knowledge' => 1,
    'Intermediate' => 2,
    _ => 0,
  };
  return index.clamp(0, stageCount - 1);
}

CareerRoadmap roadmapForCareer(String careerName) {
  switch (careerName) {
    case 'Networking Fundamentals':
      return networkingFundamentalsRoadmap;
    case 'Penetration Testing':
      return penetrationTestingRoadmap;
    case 'SOC Analyst / Blue Team':
      return socAnalystRoadmap;
    case 'Web Application Security':
      return webSecurityRoadmap;
    case 'Linux and System Administration':
      return linuxSysadminRoadmap;
    default:
      return cybersecurityFundamentalsRoadmap;
  }
}

String? topicTitleForId(String topicId) {
  for (final roadmap in _cataloguedRoadmaps) {
    for (final stage in roadmap.stages) {
      for (final topic in stage.topics) {
        if (topic.id == topicId) return topic.title;
      }
    }
  }
  return null;
}
