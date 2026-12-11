import 'package:shared_preferences/shared_preferences.dart';

import '../data/cybersecurity_fundamentals_roadmap.dart';

class ProgressService {
  ProgressService._();

  static const notStarted = 'not_started';
  static const inProgress = 'in_progress';
  static const completed = 'completed';

  static const _topicStatusPrefix = 'topic_status_';
  static const _topicNotesPrefix = 'topic_notes_';
  static const _validStatuses = {notStarted, inProgress, completed};

  static Future<String> getTopicStatus(String topicId) async {
    final prefs = await SharedPreferences.getInstance();
    final status = prefs.getString('$_topicStatusPrefix$topicId');
    return _validStatuses.contains(status) ? status! : notStarted;
  }

  static Future<void> setTopicStatus(String topicId, String status) async {
    if (topicId.trim().isEmpty) {
      throw ArgumentError.value(topicId, 'topicId', 'Must not be empty.');
    }
    if (!_validStatuses.contains(status)) {
      throw ArgumentError.value(status, 'status', 'Unknown topic status.');
    }

    final prefs = await SharedPreferences.getInstance();
    final saved = await prefs.setString('$_topicStatusPrefix$topicId', status);
    if (!saved) {
      throw StateError('Unable to save progress for topic "$topicId".');
    }
  }

  static Future<Map<String, String>> getAllStatuses() async {
    final prefs = await SharedPreferences.getInstance();
    final statuses = <String, String>{};
    for (final key in prefs.getKeys()) {
      if (!key.startsWith(_topicStatusPrefix)) continue;
      final status = prefs.getString(key);
      statuses[key.substring(_topicStatusPrefix.length)] =
          _validStatuses.contains(status) ? status! : notStarted;
    }
    return statuses;
  }

  /// Removes all topic statuses and topic notes.
  static Future<void> clearAllStatuses() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs
        .getKeys()
        .where(
          (key) =>
              key.startsWith(_topicStatusPrefix) ||
              key.startsWith(_topicNotesPrefix),
        )
        .toList();
    for (final key in keys) {
      if (!await prefs.remove(key)) {
        throw Exception('Unable to reset saved data for "$key".');
      }
    }
  }

  static Future<int> getCompletedCount(Iterable<RoadmapTopic> topics) async {
    final statuses = await getAllStatuses();
    return topics.where((topic) => statuses[topic.id] == completed).length;
  }

  static RoadmapProgress calculateRoadmapProgress(
    CareerRoadmap roadmap,
    Map<String, String> statuses,
  ) {
    final stages = roadmap.stages.map((stage) {
      final completedTopics = stage.topics
          .where((topic) => statuses[topic.id] == completed)
          .length;
      final inProgressTopics = stage.topics
          .where((topic) => statuses[topic.id] == inProgress)
          .length;
      return RoadmapStageProgress(
        title: stage.title,
        totalTopics: stage.topics.length,
        completedTopics: completedTopics,
        inProgressTopics: inProgressTopics,
      );
    }).toList();

    final totalTopics = stages.fold<int>(
      0,
      (total, stage) => total + stage.totalTopics,
    );
    final completedTopics = stages.fold<int>(
      0,
      (total, stage) => total + stage.completedTopics,
    );
    final inProgressTopics = stages.fold<int>(
      0,
      (total, stage) => total + stage.inProgressTopics,
    );

    return RoadmapProgress(
      totalTopics: totalTopics,
      completedTopics: completedTopics,
      inProgressTopics: inProgressTopics,
      stages: stages,
    );
  }
}

class RoadmapProgress {
  const RoadmapProgress({
    required this.totalTopics,
    required this.completedTopics,
    required this.inProgressTopics,
    required this.stages,
  });

  final int totalTopics;
  final int completedTopics;
  final int inProgressTopics;
  final List<RoadmapStageProgress> stages;

  int get remainingTopics => totalTopics - completedTopics - inProgressTopics;
  double get completion => totalTopics == 0 ? 0 : completedTopics / totalTopics;
  int get completionPercent => (completion * 100).round();
}

class RoadmapStageProgress {
  const RoadmapStageProgress({
    required this.title,
    required this.totalTopics,
    required this.completedTopics,
    required this.inProgressTopics,
  });

  final String title;
  final int totalTopics;
  final int completedTopics;
  final int inProgressTopics;

  double get completion => totalTopics == 0 ? 0 : completedTopics / totalTopics;
  int get completionPercent => (completion * 100).round();
}
