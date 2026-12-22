import 'package:flutter/material.dart';

import '../../core/data/cybersecurity_fundamentals_roadmap.dart';
import '../../core/data/roadmap_catalog.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/user_prefs.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_spacing.dart';
import '../../shared/widgets/app_ui_components.dart';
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
        leading: AppMenuButton(onPressed: widget.onMenuPressed),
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
                    const SizedBox(height: AppSpacing.medium),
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
    final success = AppSemanticColors.of(context).success;
    final stageColor = isComplete
        ? success
        : hasProgress || isFirst
        ? colorScheme.primary
        : colorScheme.onSurfaceVariant;
    final appStatus = isComplete
        ? AppStatus.completed
        : hasProgress
        ? AppStatus.inProgress
        : AppStatus.notStarted;

    return Card(
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        tilePadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.small,
        ),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppSpacing.medium,
          0,
          AppSpacing.medium,
          AppSpacing.medium,
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        leading: _StageNumber(number: number, color: stageColor),
        title: Text(
          stage.title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xsmall),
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
              Wrap(
                spacing: AppSpacing.small,
                runSpacing: AppSpacing.xsmall,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    '$completedTopics/$totalTopics topics',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (isRecommended)
                    Chip(
                      avatar: Icon(
                        Icons.auto_awesome_outlined,
                        size: 20,
                        color: colorScheme.primary,
                      ),
                      label: const Text('Recommended start'),
                      visualDensity: VisualDensity.compact,
                    ),
                  StatusChip(status: appStatus, label: stageStatus),
                ],
              ),
              const SizedBox(height: AppSpacing.medium),
              ProgressCardHeader(
                title: 'Stage progress',
                completion: progress,
                completedTopics: completedTopics,
                totalTopics: totalTopics,
                color: stageColor,
              ),
            ],
          ),
        ),
        children: [
          const Divider(height: AppSpacing.medium),
          for (var index = 0; index < stage.topics.length; index++) ...[
            _TopicRow(
              topic: stage.topics[index],
              status:
                  statuses[stage.topics[index].id] ??
                  ProgressService.notStarted,
              onTap: () => onTopicTap(stage.topics[index]),
            ),
            if (index != stage.topics.length - 1)
              const Divider(height: 1, indent: 28),
          ],
        ],
      ),
    );
  }
}

class _StageNumber extends StatelessWidget {
  const _StageNumber({required this.number, required this.color});

  final int number;
  final Color color;

  @override
  Widget build(BuildContext context) {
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
    final appStatus = _appStatusFor(status);
    final statusLabel = _topicStatusLabel(status);
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.medium,
          horizontal: AppSpacing.small,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    topic.title,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xsmall),
                  Wrap(
                    spacing: AppSpacing.small,
                    runSpacing: AppSpacing.xsmall,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      StatusChip(status: appStatus, label: statusLabel),
                      Text(
                        topic.difficulty,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.small),
            Icon(
              Icons.chevron_right_outlined,
              size: 20,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

AppStatus _appStatusFor(String status) => switch (status) {
  ProgressService.completed => AppStatus.completed,
  ProgressService.inProgress => AppStatus.inProgress,
  _ => AppStatus.notStarted,
};

String _topicStatusLabel(String status) => switch (status) {
  ProgressService.completed => 'Completed',
  ProgressService.inProgress => 'In Progress',
  _ => 'Not Started',
};
