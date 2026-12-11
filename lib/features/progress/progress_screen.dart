import 'package:flutter/material.dart';

import '../../core/data/roadmap_catalog.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/user_prefs.dart';
import '../../core/utils/app_spacing.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key, this.onMenuPressed});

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
        leading: IconButton(
          tooltip: 'Open navigation menu',
          onPressed: widget.onMenuPressed,
          icon: const Icon(Icons.more_vert),
        ),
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
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: Row(
              children: [
                SizedBox(
                  width: 88,
                  height: 88,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox.expand(
                        child: CircularProgressIndicator(
                          value: progress.completion,
                          strokeWidth: 8,
                          strokeCap: StrokeCap.round,
                          backgroundColor:
                              theme.colorScheme.surfaceContainerHighest,
                          valueColor: AlwaysStoppedAnimation(
                            theme.colorScheme.primary,
                          ),
                        ),
                      ),
                      Text(
                        '${progress.completionPercent}%',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.medium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Overall completion',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.small),
                      Text(
                        '${progress.completedTopics} of ${progress.totalTopics} topics completed',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Keep building your skills one topic at a time.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        _ProgressStatsRow(progress: progress),
        const SizedBox(height: AppSpacing.large),
        Text(
          'Stage Progress',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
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
          child: _ProgressStatCard(
            icon: Icons.check_circle_outline_rounded,
            value: '${progress.completedTopics}',
            label: 'Completed',
          ),
        ),
        SizedBox(width: AppSpacing.small),
        Expanded(
          child: _ProgressStatCard(
            icon: Icons.play_circle_outline_rounded,
            value: '${progress.inProgressTopics}',
            label: 'In progress',
          ),
        ),
        SizedBox(width: AppSpacing.small),
        Expanded(
          child: _ProgressStatCard(
            icon: Icons.radio_button_unchecked_rounded,
            value: '${progress.remainingTopics}',
            label: 'Remaining',
          ),
        ),
      ],
    );
  }
}

class _ProgressStatCard extends StatelessWidget {
  const _ProgressStatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.small,
          vertical: AppSpacing.medium,
        ),
        child: Column(
          children: [
            Icon(icon, size: 19, color: colorScheme.onSurfaceVariant),
            const SizedBox(height: AppSpacing.small),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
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
    final color = isComplete || isActive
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
