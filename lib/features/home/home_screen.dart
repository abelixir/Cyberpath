import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/cybersecurity_fundamentals_roadmap.dart'
    show RoadmapTopic;
import '../../core/data/roadmap_catalog.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/user_prefs.dart';
import '../../core/utils/app_spacing.dart';
import '../roadmap/topic_details_screen.dart' show TopicDetailsScreen;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _name = 'Learner';
  String _career = 'Cybersecurity Fundamentals';
  String _level = 'Complete Beginner';
  bool _loading = true;
  RoadmapTopic? _nextTopic;
  String? _nextStageTitle;
  String _nextTopicStatus = ProgressService.notStarted;
  RoadmapProgress? _roadmapProgress;
  bool _loadingNextTopic = true;
  Object? _nextTopicError;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadNextTopic();
  }

  Future<void> _loadUserData() async {
    final name = await UserPrefs.getName();
    final career = await UserPrefs.getCareer();
    final level = await UserPrefs.getLevel();

    if (!mounted) return;

    setState(() {
      _name = name;
      _career = career;
      _level = level;
      _loading = false;
    });
  }

  Future<void> _loadNextTopic() async {
    setState(() {
      _loadingNextTopic = true;
      _nextTopicError = null;
      _roadmapProgress = null;
    });
    try {
      final career = await UserPrefs.getCareer();
      final roadmap = roadmapForCareer(career);
      final statuses = await ProgressService.getAllStatuses();
      final progress = ProgressService.calculateRoadmapProgress(
        roadmap,
        statuses,
      );
      RoadmapTopic? nextTopic;
      String? stageTitle;
      for (final stage in roadmap.stages) {
        for (final topic in stage.topics) {
          if (statuses[topic.id] != ProgressService.completed) {
            nextTopic = topic;
            stageTitle = stage.title;
            break;
          }
        }
        if (nextTopic != null) break;
      }

      if (!mounted) return;
      setState(() {
        _nextTopic = nextTopic;
        _nextStageTitle = stageTitle;
        _roadmapProgress = progress;
        _nextTopicStatus = nextTopic == null
            ? ProgressService.completed
            : statuses[nextTopic.id] ?? ProgressService.notStarted;
        _nextTopicError = null;
        _loadingNextTopic = false;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _nextTopicError = error;
        _loadingNextTopic = false;
      });
    }
  }

  Future<void> _openNextTopic() async {
    final topic = _nextTopic;
    if (topic == null) return;

    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => TopicDetailsScreen(topic: topic)),
    );
    await _loadNextTopic();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('CyberPath')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome
            Text(
              'Welcome back, $_name',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              'Continue your cybersecurity journey',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: AppSpacing.large),

            // Career Card
            _CareerCard(career: _career, level: _level),
            const SizedBox(height: AppSpacing.medium),

            // Overall Progress
            _OverallProgressCard(
              progress: _roadmapProgress,
              isLoading: _loadingNextTopic,
              error: _nextTopicError,
            ),
            const SizedBox(height: AppSpacing.medium),

            // Continue Learning
            _ContinueLearningCard(
              topic: _nextTopic,
              stageTitle: _nextStageTitle,
              status: _nextTopicStatus,
              isLoading: _loadingNextTopic,
              error: _nextTopicError,
              onPressed: _openNextTopic,
            ),
            const SizedBox(height: AppSpacing.large),

            // Quick Stats
            Text(
              'Your stats',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSpacing.medium),
            _QuickStatsRow(progress: _roadmapProgress),
            const SizedBox(height: AppSpacing.large),

            // Recommendation
            Text(
              'Recommended for you',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSpacing.medium),
            const _RecommendationCard(),
            const SizedBox(height: AppSpacing.medium),
          ],
        ),
      ),
    );
  }
}

class _CareerCard extends StatelessWidget {
  const _CareerCard({required this.career, required this.level});

  final String career;
  final String level;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.shield_outlined,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CURRENT PATH',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.textSecondary,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    career,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    level,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverallProgressCard extends StatelessWidget {
  const _OverallProgressCard({
    required this.progress,
    required this.isLoading,
    required this.error,
  });

  final RoadmapProgress? progress;
  final bool isLoading;
  final Object? error;

  @override
  Widget build(BuildContext context) {
    final value = progress;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Overall progress',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (value != null)
                  Text(
                    '${value.completionPercent}%',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.medium),
            if (isLoading)
              const LinearProgressIndicator()
            else if (error != null)
              Text(
                'Unable to load progress: $error',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              )
            else ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: value?.completion ?? 0,
                  minHeight: 8,
                  backgroundColor: AppColors.background,
                  valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                ),
              ),
              const SizedBox(height: AppSpacing.small),
              Text(
                '${value!.completedTopics} topics completed',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ContinueLearningCard extends StatelessWidget {
  const _ContinueLearningCard({
    required this.topic,
    required this.stageTitle,
    required this.status,
    required this.isLoading,
    required this.error,
    required this.onPressed,
  });

  final RoadmapTopic? topic;
  final String? stageTitle;
  final String status;
  final bool isLoading;
  final Object? error;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isComplete = topic == null && !isLoading && error == null;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.play_circle_outline, color: AppColors.primary),
                const SizedBox(width: AppSpacing.small),
                Text(
                  'Continue Learning',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.medium),
            if (isLoading)
              const LinearProgressIndicator()
            else if (error != null)
              Text(
                'Unable to load your next topic: $error',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              )
            else if (isComplete)
              Text(
                'You have completed every topic in this roadmap.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              )
            else ...[
              Text(
                stageTitle!,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 4),
              Text(
                topic!.title,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
            const SizedBox(height: AppSpacing.medium),
            if (!isLoading && error == null && !isComplete)
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      topic!.difficulty,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  FilledButton.icon(
                    onPressed: onPressed,
                    icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                    label: Text(
                      status == ProgressService.inProgress
                          ? 'Continue'
                          : 'Start',
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _QuickStatsRow extends StatelessWidget {
  const _QuickStatsRow({required this.progress});

  final RoadmapProgress? progress;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: const _QuickStatCard(
            icon: Icons.schedule_rounded,
            value: '0h',
            label: 'Study Time',
          ),
        ),
        SizedBox(width: AppSpacing.small),
        Expanded(
          child: _QuickStatCard(
            icon: Icons.check_circle_outline_rounded,
            value: progress?.completedTopics.toString() ?? '—',
            label: 'Completed',
          ),
        ),
        SizedBox(width: AppSpacing.small),
        Expanded(
          child: _QuickStatCard(
            icon: Icons.play_circle_outline_rounded,
            value: progress?.inProgressTopics.toString() ?? '—',
            label: 'In Progress',
          ),
        ),
      ],
    );
  }
}

class _QuickStatCard extends StatelessWidget {
  const _QuickStatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.small,
          vertical: AppSpacing.medium,
        ),
        child: Column(
          children: [
            Icon(icon, size: 20, color: AppColors.textSecondary),
            const SizedBox(height: AppSpacing.small),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.lightbulb_outline_rounded,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Today's recommendation",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Start with “What Is Cybersecurity?” to build a strong foundation.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
