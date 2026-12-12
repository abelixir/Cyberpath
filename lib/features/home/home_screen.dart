import 'package:flutter/material.dart';

import '../../core/data/cybersecurity_fundamentals_roadmap.dart';
import '../../core/data/roadmap_catalog.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/schedule_service.dart';
import '../../core/services/user_prefs.dart';
import '../../core/utils/app_spacing.dart';
import '../roadmap/topic_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onMenuPressed});

  final VoidCallback? onMenuPressed;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _name = 'Learner';
  String _career = 'Cybersecurity Fundamentals';
  String _level = 'Complete Beginner';
  RoadmapProgress? _progress;
  RoadmapTopic? _nextTopic;
  String _nextStage = '';
  String _nextStatus = ProgressService.notStarted;
  bool _isRecommendedStart = false;
  int _studyMinutes = 0;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final name = await UserPrefs.getName();
      final career = await UserPrefs.getCareer();
      final level = await UserPrefs.getLevel();
      final statuses = await ProgressService.getAllStatuses();
      final sessions = await ScheduleService.getSessions();
      final roadmap = roadmapForCareer(career);

      RoadmapTopic? nextTopic;
      var nextStage = '';
      var isRecommendedStart = false;
      final hasProgress = roadmap.stages
          .expand((stage) => stage.topics)
          .any(
            (topic) =>
                statuses[topic.id] == ProgressService.completed ||
                statuses[topic.id] == ProgressService.inProgress,
          );
      if (!hasProgress) {
        final stageIndex = recommendedStartStage(level, roadmap.stages.length);
        final stage = roadmap.stages[stageIndex];
        if (stage.topics.isNotEmpty) {
          nextTopic = stage.topics.first;
          nextStage = stage.title;
          isRecommendedStart = true;
        }
      } else {
        for (final stage in roadmap.stages) {
          for (final topic in stage.topics) {
            if (nextTopic == null &&
                statuses[topic.id] != ProgressService.completed) {
              nextTopic = topic;
              nextStage = stage.title;
            }
          }
        }
      }

      if (!mounted) return;
      setState(() {
        _name = name;
        _career = career;
        _level = level;
        _progress = ProgressService.calculateRoadmapProgress(roadmap, statuses);
        _nextTopic = nextTopic;
        _nextStage = nextStage;
        _nextStatus = statuses[nextTopic?.id] ?? ProgressService.notStarted;
        _isRecommendedStart = isRecommendedStart;
        _studyMinutes = sessions
            .where((session) => session.isCompleted)
            .fold(0, (total, session) => total + session.durationMinutes);
        _error = null;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() => _error = error);
    }
  }

  Future<void> _openNextTopic() async {
    final topic = _nextTopic;
    if (topic == null) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => TopicDetailsScreen(topic: topic)),
    );
    await _load();
  }

  String get _studyTime {
    final hours = _studyMinutes ~/ 60;
    final minutes = _studyMinutes % 60;
    if (hours == 0) return '${minutes}m';
    return minutes == 0 ? '${hours}h' : '${hours}h ${minutes}m';
  }

  @override
  Widget build(BuildContext context) {
    final progress = _progress;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Open navigation menu',
          onPressed: widget.onMenuPressed,
          icon: const Icon(Icons.more_vert),
        ),
        title: const Text('CyberPath'),
      ),
      body: _error != null
          ? Center(child: Text('Unable to load your data: $_error'))
          : progress == null
          ? const Center(child: CircularProgressIndicator())
          : _buildContent(Theme.of(context), progress),
    );
  }

  Widget _buildContent(ThemeData theme, RoadmapProgress progress) {
    final heading = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final topic = _nextTopic;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Welcome back, $_name',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Text('Continue your cybersecurity journey', style: muted),
          const SizedBox(height: AppSpacing.large),
          Card(
            child: ListTile(
              leading: const Icon(Icons.shield_outlined),
              title: Text(_career, style: heading),
              subtitle: Text(_level, style: muted),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.medium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Overall progress · ${progress.completionPercent}%',
                    style: heading,
                  ),
                  const SizedBox(height: AppSpacing.medium),
                  LinearProgressIndicator(
                    value: progress.completion,
                    minHeight: 8,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    '${progress.completedTopics} topics completed',
                    style: muted,
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.medium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Continue Learning', style: heading),
                  const SizedBox(height: AppSpacing.medium),
                  if (topic == null)
                    const Text('You have completed every topic.')
                  else ...[
                    Text(_nextStage, style: muted),
                    if (_isRecommendedStart) ...[
                      Text(
                        'Recommended start for your level',
                        style: muted?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                    Text(topic.title, style: theme.textTheme.titleSmall),
                    const SizedBox(height: AppSpacing.medium),
                    Row(
                      children: [
                        Text(topic.difficulty, style: muted),
                        const Spacer(),
                        FilledButton.icon(
                          onPressed: _openNextTopic,
                          icon: const Icon(Icons.arrow_forward_rounded),
                          label: Text(
                            _nextStatus == ProgressService.inProgress
                                ? 'Continue'
                                : 'Start',
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          Text('Your stats', style: heading),
          const SizedBox(height: AppSpacing.small),
          Row(
            children: [
              for (final stat in [
                ('Study Time', _studyTime),
                ('Completed', '${progress.completedTopics}'),
                ('In Progress', '${progress.inProgressTopics}'),
              ])
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.small),
                      child: Column(
                        children: [
                          Text(stat.$2, style: heading),
                          Text(stat.$1, style: muted),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.medium),
          Card(
            child: ListTile(
              leading: const Icon(Icons.lightbulb_outline_rounded),
              title: const Text("Today's recommendation"),
              subtitle: Text(
                topic == null
                    ? 'Review your notes to keep your knowledge fresh.'
                    : 'Study “${topic.title}” next.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
