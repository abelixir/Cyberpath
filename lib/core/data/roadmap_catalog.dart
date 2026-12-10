import 'cybersecurity_fundamentals_roadmap.dart';
import 'networking_fundamentals_roadmap.dart';
import 'penetration_testing_roadmap.dart';

const _cataloguedRoadmaps = [
  cybersecurityFundamentalsRoadmap,
  networkingFundamentalsRoadmap,
  penetrationTestingRoadmap,
];

CareerRoadmap roadmapForCareer(String careerName) {
  switch (careerName) {
    case 'Networking Fundamentals':
      return networkingFundamentalsRoadmap;
    case 'Penetration Testing':
      return penetrationTestingRoadmap;
    case 'Cybersecurity Fundamentals':
    case 'SOC Analyst / Blue Team':
    case 'Web Application Security':
    case 'Linux and System Administration':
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
