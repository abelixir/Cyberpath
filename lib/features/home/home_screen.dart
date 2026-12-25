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
    final colors = theme.colorScheme;
    final topic = _nextTopic;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.medium,
        AppSpacing.large,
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
          const SizedBox(height: AppSpacing.xsmall),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.route_outlined,
                size: 18,
                color: colors.onSurfaceVariant,
              ),
              const SizedBox(width: AppSpacing.small),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _career,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      _level,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.large),
          Card(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.large),
              child: topic == null
                  ? _buildCompletedLearningCard(theme)
                  : _buildContinueLearningCard(theme, topic),
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.medium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your progress',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xsmall),
                            Text(
                              '${progress.completedTopics} of '
                              '${progress.totalTopics} topics completed',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.small),
                      Text(
                        '${progress.completionPercent}%',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.medium),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress.completion.clamp(0, 1),
                      minHeight: 8,
                      backgroundColor: colors.surfaceContainerHighest,
                      valueColor: AlwaysStoppedAnimation(colors.primary),
                    ),
                  ),
                  if (progress.completedTopics == 0 &&
                      progress.inProgressTopics == 0) ...[
                    const SizedBox(height: AppSpacing.small),
                    const EmptyState(
                      icon: Icons.flag_outlined,
                      title: 'Your first milestone starts here',
                      message:
                          'Complete the recommended topic above to begin '
                          'tracking your progress.',
                    ),
                  ],
                  const SizedBox(height: AppSpacing.medium),
                  Row(
                    children: [
                      Expanded(
                        child: _HomeStat(
                          icon: Icons.check_circle_outline,
                          value: '${progress.completedTopics}',
                          label: 'Completed',
                        ),
                      ),
                      const SizedBox(
                        height: 52,
                        child: VerticalDivider(width: 1),
                      ),
                      Expanded(
                        child: _HomeStat(
                          icon: Icons.timelapse_outlined,
                          value: '${progress.inProgressTopics}',
                          label: 'In progress',
                        ),
                      ),
                      const SizedBox(
                        height: 52,
                        child: VerticalDivider(width: 1),
                      ),
                      Expanded(
                        child: _HomeStat(
                          icon: Icons.schedule_outlined,
                          value: _studyTime,
                          label: 'Study time',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueLearningCard(ThemeData theme, RoadmapTopic topic) {
    final colors = theme.colorScheme;
    final description = _nextStatus == ProgressService.inProgress
        ? 'Pick up where you left off'
        : _isRecommendedStart
        ? 'Recommended start for your level'
        : 'Next in your roadmap';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.menu_book_outlined,
                color: colors.onPrimary,
                size: 24,
              ),
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Text(
                'CONTINUE LEARNING',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.onPrimaryContainer.withValues(alpha: 0.76),
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.large),
        Text(
          description,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onPrimaryContainer.withValues(alpha: 0.8),
          ),
        ),
        const SizedBox(height: AppSpacing.xsmall),
        Text(
          topic.title,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: colors.onPrimaryContainer,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.xsmall),
        Text(
          '$_nextStage · ${topic.difficulty}',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onPrimaryContainer.withValues(alpha: 0.76),
          ),
        ),
        const SizedBox(height: AppSpacing.large),
        FilledButton.icon(
          onPressed: _openNextTopic,
          icon: const Icon(Icons.arrow_forward_outlined),
          label: const Text('Continue Learning'),
        ),
      ],
    );
  }

  Widget _buildCompletedLearningCard(ThemeData theme) {
    final colors = theme.colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: colors.primary,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(Icons.check_rounded, color: colors.onPrimary, size: 26),
        ),
        const SizedBox(width: AppSpacing.medium),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ROADMAP COMPLETE',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.onPrimaryContainer.withValues(alpha: 0.76),
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: AppSpacing.xsmall),
              Text(
                'A great achievement, $_name.',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: colors.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.xsmall),
              Text(
                'You completed every topic in $_career. '
                'Take a moment to celebrate your progress.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onPrimaryContainer.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HomeStat extends StatelessWidget {
  const _HomeStat({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.onSurfaceVariant),
        const SizedBox(height: AppSpacing.xsmall),
        Text(
          value,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.xsmall),
        Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
