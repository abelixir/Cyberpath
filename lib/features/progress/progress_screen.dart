import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/app_spacing.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  static const _stageProgress = [
    _StageProgress('Computer Fundamentals', 1),
    _StageProgress('Networking Fundamentals', 1),
    _StageProgress('Linux Fundamentals', 0.25),
    _StageProgress('Windows Fundamentals', 0),
  ];

  static const _activities = [
    _Activity(
      title: 'Completed: IP addresses and subnetting',
      detail: 'Networking Fundamentals · Dec 4',
      icon: Icons.check_circle_outline_rounded,
      completed: true,
    ),
    _Activity(
      title: 'Started: Basic terminal commands',
      detail: 'Linux Fundamentals · Dec 3',
      icon: Icons.play_circle_outline_rounded,
    ),
    _Activity(
      title: 'Completed: DNS and common protocols',
      detail: 'Networking Fundamentals · Dec 2',
      icon: Icons.check_circle_outline_rounded,
      completed: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: ListView(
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
                            value: 0.18,
                            strokeWidth: 8,
                            strokeCap: StrokeCap.round,
                            backgroundColor: AppColors.background,
                            valueColor: const AlwaysStoppedAnimation(
                              AppColors.primary,
                            ),
                          ),
                        ),
                        Text(
                          '18%',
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
                          '3 of 42 topics completed',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Keep building your skills one topic at a time.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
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
          const _ProgressStatsRow(),
          const SizedBox(height: AppSpacing.large),
          Text(
            'Recent Activity',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.medium,
              ),
              child: Column(
                children: [
                  for (var index = 0; index < _activities.length; index++) ...[
                    _ActivityRow(activity: _activities[index]),
                    if (index != _activities.length - 1)
                      const Divider(height: 1),
                  ],
                ],
              ),
            ),
          ),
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
                    index < _stageProgress.length;
                    index++
                  ) ...[
                    _StageProgressRow(stage: _stageProgress[index]),
                    if (index != _stageProgress.length - 1)
                      const SizedBox(height: AppSpacing.medium),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
        ],
      ),
    );
  }
}

class _ProgressStatsRow extends StatelessWidget {
  const _ProgressStatsRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: _ProgressStatCard(
            icon: Icons.schedule_rounded,
            value: '12h',
            label: 'Study Hours',
          ),
        ),
        SizedBox(width: AppSpacing.small),
        Expanded(
          child: _ProgressStatCard(
            icon: Icons.check_circle_outline_rounded,
            value: '3',
            label: 'Topics Done',
          ),
        ),
        SizedBox(width: AppSpacing.small),
        Expanded(
          child: _ProgressStatCard(
            icon: Icons.local_fire_department_outlined,
            value: '4 days',
            label: 'Streak',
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
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.small,
          vertical: AppSpacing.medium,
        ),
        child: Column(
          children: [
            Icon(icon, size: 19, color: AppColors.textSecondary),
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

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.activity});

  final _Activity activity;

  @override
  Widget build(BuildContext context) {
    final color = activity.completed ? AppColors.secondary : AppColors.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
      child: Row(
        children: [
          Icon(activity.icon, color: color, size: 21),
          const SizedBox(width: AppSpacing.medium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 4),
                Text(
                  activity.detail,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StageProgressRow extends StatelessWidget {
  const _StageProgressRow({required this.stage});

  final _StageProgress stage;

  @override
  Widget build(BuildContext context) {
    final isComplete = stage.progress >= 1;
    final isActive = stage.progress > 0 && !isComplete;
    final color = isComplete
        ? AppColors.secondary
        : isActive
        ? AppColors.primary
        : AppColors.textSecondary;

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
              '${(stage.progress * 100).round()}%',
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
            value: stage.progress,
            minHeight: 5,
            backgroundColor: AppColors.background,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}

class _Activity {
  const _Activity({
    required this.title,
    required this.detail,
    required this.icon,
    this.completed = false,
  });

  final String title;
  final String detail;
  final IconData icon;
  final bool completed;
}

class _StageProgress {
  const _StageProgress(this.title, this.progress);

  final String title;
  final double progress;
}
