import 'package:shared_preferences/shared_preferences.dart';

import '../data/cybersecurity_fundamentals_roadmap.dart';

class ProgressService {
  ProgressService._();

  static const notStarted = 'not_started';
  static const inProgress = 'in_progress';
  static const completed = 'completed';

  static const _topicStatusPrefix = 'topic_status_';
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

  static Future<int> getCompletedCount(Iterable<RoadmapTopic> topics) async {
    final statuses = await getAllStatuses();
    return topics.where((topic) => statuses[topic.id] == completed).length;
  }
}
