import 'package:flutter/material.dart';

import '../../core/data/roadmap_catalog.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/user_prefs.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_spacing.dart';
import '../../shared/widgets/app_ui_components.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key, this.refreshToken = 0, this.onMenuPressed});

  final int refreshToken;
  final VoidCallback? onMenuPressed;

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  RoadmapProgress? _progress;
  bool _isLoading = true;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  @override
  void didUpdateWidget(ProgressScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshToken != widget.refreshToken) _loadProgress();
  }

  Future<void> _loadProgress() async {
    try {
      final career = await UserPrefs.getCareer();
      final statuses = await ProgressService.getAllStatuses();
      final progress = ProgressService.calculateRoadmapProgress(
        roadmapForCareer(career),
        statuses,
      );
      if (!mounted) return;
      setState(() {
        _progress = progress;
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: AppMenuButton(onPressed: widget.onMenuPressed),
        title: const Text('Progress'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: Text('Unable to load progress: $_loadError'),
              ),
            )
          : _buildProgressContent(theme, _progress!),
    );
  }

  Widget _buildProgressContent(ThemeData theme, RoadmapProgress progress) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      children: [
        Card(
          color: theme.colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.large),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (progress.completedTopics == 0) ...[
                  EmptyState(
                    icon: progress.inProgressTopics == 0
                        ? Icons.flag_outlined
                        : Icons.trending_up_outlined,
                    title: progress.inProgressTopics == 0
                        ? 'Your learning journey starts here'
                        : "You're off to a great start",
                    message: progress.inProgressTopics == 0
                        ? 'Choose a roadmap topic and complete it to '
                              'celebrate your first milestone.'
                        : 'Finish a topic in progress to record your first '
                              'completed milestone.',
                  ),
                  const SizedBox(height: AppSpacing.medium),
                ] else ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          Icons.trending_up_outlined,
                          color: theme.colorScheme.onPrimary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.medium),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "You're building real momentum",
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xsmall),
                            Text(
                              'Keep growing your skills, one topic at a time.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onPrimaryContainer
                                    .withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.large),
                ],
                ProgressCardHeader(
                  completion: progress.completion,
                  completedTopics: progress.completedTopics,
                  totalTopics: progress.totalTopics,
                  title: 'Roadmap progress',
                ),
                const SizedBox(height: AppSpacing.small),
                Text(
                  progress.completedTopics == 0
                      ? 'Every expert starts with one topic.'
                      : 'Keep building your skills one topic at a time.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        _ProgressStatsRow(progress: progress),
        const SizedBox(height: AppSpacing.large),
        const SectionHeader(title: 'Stage progress'),
        const SizedBox(height: AppSpacing.medium),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: Column(
              children: [
                for (
                  var index = 0;
                  index < progress.stages.length;
                  index++
                ) ...[
                  _StageProgressRow(stage: progress.stages[index]),
                  if (index != progress.stages.length - 1)
                    const SizedBox(height: AppSpacing.medium),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
      ],
    );
  }
}

class _ProgressStatsRow extends StatelessWidget {
  const _ProgressStatsRow({required this.progress});

  final RoadmapProgress progress;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: StatCard(
            icon: Icons.check_circle,
            value: '${progress.completedTopics}',
            label: 'Completed',
          ),
        ),
        const SizedBox(width: AppSpacing.small),
        Expanded(
          child: StatCard(
            icon: Icons.timelapse_outlined,
            value: '${progress.inProgressTopics}',
            label: 'In progress',
          ),
        ),
        const SizedBox(width: AppSpacing.small),
        Expanded(
          child: StatCard(
            icon: Icons.circle_outlined,
            value: '${progress.remainingTopics}',
            label: 'Remaining',
          ),
        ),
      ],
    );
  }
}

class _StageProgressRow extends StatelessWidget {
  const _StageProgressRow({required this.stage});

  final RoadmapStageProgress stage;

  @override
  Widget build(BuildContext context) {
    final isComplete =
        stage.totalTopics > 0 && stage.completedTopics == stage.totalTopics;
    final isActive =
        (stage.completedTopics > 0 || stage.inProgressTopics > 0) &&
        !isComplete;
    final colorScheme = Theme.of(context).colorScheme;
    final color = isComplete
        ? AppSemanticColors.of(context).success
        : isActive
        ? colorScheme.primary
        : colorScheme.onSurfaceVariant;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                stage.title,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
            Text(
              '${stage.completedTopics}/${stage.totalTopics} · ${stage.completionPercent}%',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.small),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: stage.completion,
            minHeight: 5,
            backgroundColor: colorScheme.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}
