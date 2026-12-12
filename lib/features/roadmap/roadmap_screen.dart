import 'package:flutter/material.dart';

import '../../core/data/cybersecurity_fundamentals_roadmap.dart';
import '../../core/data/roadmap_catalog.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/user_prefs.dart';
import '../../core/utils/app_spacing.dart';
import 'topic_details_screen.dart';

class RoadmapScreen extends StatefulWidget {
  const RoadmapScreen({super.key, this.refreshToken = 0, this.onMenuPressed});

  final int refreshToken;
  final VoidCallback? onMenuPressed;

  @override
  State<RoadmapScreen> createState() => _RoadmapScreenState();
}

class _RoadmapScreenState extends State<RoadmapScreen> {
  Map<String, String> _statuses = {};
  CareerRoadmap? _roadmap;
  String _level = 'Complete Beginner';
  bool _isLoading = true;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _loadStatuses();
  }

  @override
  void didUpdateWidget(RoadmapScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshToken != widget.refreshToken) _loadStatuses();
  }

  Future<void> _loadStatuses() async {
    try {
      final career = await UserPrefs.getCareer();
      final level = await UserPrefs.getLevel();
      final statuses = await ProgressService.getAllStatuses();
      final roadmap = roadmapForCareer(career);
      if (!mounted) return;
      setState(() {
        _level = level;
        _statuses = statuses;
        _roadmap = roadmap;
        _isLoading = false;
        _loadError = null;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError = error;
      });
    }
  }

  Future<void> _openTopic(RoadmapTopic topic) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => TopicDetailsScreen(topic: topic)),
    );
    await _loadStatuses();
  }

  @override
  Widget build(BuildContext context) {
    final roadmap = _roadmap;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Open navigation menu',
          onPressed: widget.onMenuPressed,
          icon: const Icon(Icons.more_vert),
        ),
        title: const Text('Roadmap'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: Text('Unable to load roadmap progress: $_loadError'),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.medium),
              children: [
                Text(
                  roadmap!.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.small),
                Text(
                  roadmap.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.large),

                // Stages
                for (var i = 0; i < roadmap.stages.length; i++) ...[
                  _StageCard(
                    number: i + 1,
                    stage: roadmap.stages[i],
                    isFirst: i == 0,
                    initiallyExpanded:
                        i ==
                        recommendedStartStage(_level, roadmap.stages.length),
                    isRecommended:
                        i ==
                        recommendedStartStage(_level, roadmap.stages.length),
                    statuses: _statuses,
                    onTopicTap: _openTopic,
                  ),
                  if (i != roadmap.stages.length - 1)
                    const SizedBox(height: AppSpacing.small),
                ],
                const SizedBox(height: AppSpacing.medium),
              ],
            ),
    );
  }
}

class _StageCard extends StatelessWidget {
  const _StageCard({
    required this.number,
    required this.stage,
    required this.isFirst,
    required this.initiallyExpanded,
    required this.isRecommended,
    required this.statuses,
    required this.onTopicTap,
  });

  final int number;
  final RoadmapStage stage;
  final bool isFirst;
  final bool initiallyExpanded;
  final bool isRecommended;
  final Map<String, String> statuses;
  final ValueChanged<RoadmapTopic> onTopicTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalTopics = stage.topics.length;
    final completedTopics = stage.topics
        .where((topic) => statuses[topic.id] == ProgressService.completed)
        .length;
    final inProgressTopics = stage.topics
        .where((topic) => statuses[topic.id] == ProgressService.inProgress)
        .length;
    final progress = totalTopics == 0 ? 0.0 : completedTopics / totalTopics;
    final isComplete = totalTopics > 0 && completedTopics == totalTopics;
    final hasProgress = completedTopics > 0 || inProgressTopics > 0;
    final colorScheme = theme.colorScheme;
    final stageStatus = isComplete
        ? 'Completed'
        : hasProgress
        ? 'In progress'
        : isFirst
        ? 'Start here'
        : 'Not started';
    final stageColor = isComplete
        ? colorScheme.primary
        : hasProgress || isFirst
        ? colorScheme.primary
        : colorScheme.onSurfaceVariant;

    return Card(
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        tilePadding: const EdgeInsets.symmetric(horizontal: AppSpacing.medium),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppSpacing.medium,
          0,
          AppSpacing.medium,
          AppSpacing.medium,
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: _StageNumber(number: number, isFirst: isFirst),
        title: Text(
          stage.title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stage.description,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.small),
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          '$completedTopics/$totalTopics topics',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        if (isRecommended) ...[
                          const SizedBox(width: AppSpacing.small),
                          _StatusBadge(
                            label: 'Recommended start',
                            color: colorScheme.primary,
                          ),
                        ],
                      ],
                    ),
                  ),
                  _StatusBadge(label: stageStatus, color: stageColor),
                ],
              ),
              const SizedBox(height: AppSpacing.small),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 4,
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation(stageColor),
                ),
              ),
            ],
          ),
        ),
        children: [
          const Divider(height: AppSpacing.medium),
          for (final topic in stage.topics)
            _TopicRow(
              topic: topic,
              status: statuses[topic.id] ?? ProgressService.notStarted,
              onTap: () => onTopicTap(topic),
            ),
        ],
      ),
    );
  }
}

class _StageNumber extends StatelessWidget {
  const _StageNumber({required this.number, required this.isFirst});

  final int number;
  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    final color = isFirst
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.onSurfaceVariant;

    return Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '$number',
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _TopicRow extends StatelessWidget {
  const _TopicRow({
    required this.topic,
    required this.status,
    required this.onTap,
  });

  final RoadmapTopic topic;
  final String status;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final statusPresentation = _topicStatusPresentation(status, colorScheme);
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(
              statusPresentation.icon,
              size: 18,
              color: statusPresentation.color,
            ),
            const SizedBox(width: AppSpacing.small),
            Expanded(
              child: Text(
                topic.title,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(width: AppSpacing.small),
            _DifficultyBadge(label: topic.difficulty),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right_rounded, size: 20),
          ],
        ),
      ),
    );
  }
}

({IconData icon, Color color}) _topicStatusPresentation(
  String status,
  ColorScheme colorScheme,
) {
  switch (status) {
    case ProgressService.completed:
      return (icon: Icons.check_circle_rounded, color: colorScheme.primary);
    case ProgressService.inProgress:
      return (icon: Icons.play_circle_fill_rounded, color: colorScheme.primary);
    default:
      return (
        icon: Icons.radio_button_unchecked_rounded,
        color: colorScheme.onSurfaceVariant,
      );
  }
}

class _DifficultyBadge extends StatelessWidget {
  const _DifficultyBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
