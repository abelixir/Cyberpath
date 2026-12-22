import 'package:flutter/material.dart';

import '../../core/data/cybersecurity_fundamentals_roadmap.dart';
import '../../core/data/roadmap_catalog.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/schedule_service.dart';
import '../../core/services/user_prefs.dart';
import '../../core/utils/app_spacing.dart';
import '../../shared/widgets/app_ui_components.dart';
import '../roadmap/topic_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.refreshToken = 0, this.onMenuPressed});

  final int refreshToken;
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

  @override
  void didUpdateWidget(HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshToken != widget.refreshToken) _load();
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
        leading: AppMenuButton(onPressed: widget.onMenuPressed),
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
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final topic = _nextTopic;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.medium,
        AppSpacing.medium,
        AppSpacing.medium,
        AppSpacing.xlarge,
      ),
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
          SectionHeader(title: 'Your current path'),
          const SizedBox(height: AppSpacing.small),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.medium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const AppListIcon(
                        icon: Icons.shield_outlined,
                        size: 44,
                        iconSize: 23,
                      ),
                      const SizedBox(width: AppSpacing.medium),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _career,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xsmall),
                            Chip(
                              label: Text(_level),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.large),
                  ProgressCardHeader(
                    completion: progress.completion,
                    completedTopics: progress.completedTopics,
                    totalTopics: progress.totalTopics,
                    subtitle: '${progress.completedTopics} topics completed',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.large),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.medium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(title: 'Continue learning'),
                  const SizedBox(height: AppSpacing.medium),
                  if (topic == null)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppListIcon(
                          icon: Icons.celebration_outlined,
                          size: 44,
                          iconSize: 24,
                        ),
                        const SizedBox(width: AppSpacing.medium),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Roadmap complete!',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xsmall),
                              Text(
                                'Amazing work completing every topic. '
                                'Review your notes to keep your skills sharp.',
                                style: muted,
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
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
                    Text(
                      topic.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Wrap(
                          spacing: AppSpacing.small,
                          runSpacing: AppSpacing.xsmall,
                          children: [
                            StatusChip(status: _statusFor(_nextStatus)),
                            Chip(
                              label: Text(topic.difficulty),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.small),
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: FilledButton.icon(
                            onPressed: _openNextTopic,
                            icon: const Icon(Icons.arrow_forward_outlined),
                            label: Text(
                              _nextStatus == ProgressService.inProgress
                                  ? 'Continue'
                                  : 'Start',
                            ),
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
          const SectionHeader(title: 'Your stats'),
          const SizedBox(height: AppSpacing.small),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final stat in [
                (Icons.schedule_outlined, _studyTime, 'Study time'),
                (
                  Icons.check_circle,
                  '${progress.completedTopics}',
                  'Completed',
                ),
                (
                  Icons.timelapse_outlined,
                  '${progress.inProgressTopics}',
                  'In progress',
                ),
              ])
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.small),
                    child: StatCard(
                      icon: stat.$1,
                      value: stat.$2,
                      label: stat.$3,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.medium),
          Card(
            child: ListTile(
              leading: const AppListIcon(
                icon: Icons.lightbulb_outline,
                size: 40,
              ),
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

  AppStatus _statusFor(String status) => switch (status) {
    ProgressService.completed => AppStatus.completed,
    ProgressService.inProgress => AppStatus.inProgress,
    _ => AppStatus.notStarted,
  };
}
