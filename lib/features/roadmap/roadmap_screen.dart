import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/app_spacing.dart';

class RoadmapScreen extends StatelessWidget {
  const RoadmapScreen({super.key});

  static const _stages = [
    _RoadmapStage(
      title: 'Computer Fundamentals',
      description:
          'Understand the systems and concepts computers are built on.',
      completedTopics: 8,
      totalTopics: 8,
      status: _StageStatus.completed,
      topics: [
        _RoadmapTopic('How computers work', 'Beginner', _TopicStatus.completed),
        _RoadmapTopic(
          'Operating systems overview',
          'Beginner',
          _TopicStatus.completed,
        ),
        _RoadmapTopic(
          'Files, processes, and memory',
          'Beginner',
          _TopicStatus.completed,
        ),
      ],
    ),
    _RoadmapStage(
      title: 'Networking Fundamentals',
      description:
          'Learn how devices communicate across networks and the internet.',
      completedTopics: 6,
      totalTopics: 6,
      status: _StageStatus.completed,
      topics: [
        _RoadmapTopic(
          'IP addresses and subnetting',
          'Beginner',
          _TopicStatus.completed,
        ),
        _RoadmapTopic(
          'DNS and common protocols',
          'Beginner',
          _TopicStatus.completed,
        ),
      ],
    ),
    _RoadmapStage(
      title: 'Linux Fundamentals',
      description:
          'Build confidence working with Linux systems and the terminal.',
      completedTopics: 2,
      totalTopics: 8,
      status: _StageStatus.inProgress,
      topics: [
        _RoadmapTopic(
          'Basic terminal commands',
          'Beginner',
          _TopicStatus.current,
        ),
        _RoadmapTopic(
          'Navigating files and directories',
          'Beginner',
          _TopicStatus.upNext,
        ),
        _RoadmapTopic(
          'Users, groups, and permissions',
          'Beginner',
          _TopicStatus.upNext,
        ),
        _RoadmapTopic(
          'Processes and package management',
          'Intermediate',
          _TopicStatus.upNext,
        ),
      ],
    ),
    _RoadmapStage(
      title: 'Windows Fundamentals',
      description:
          'Explore Windows administration, users, and system internals.',
      completedTopics: 0,
      totalTopics: 7,
      status: _StageStatus.notStarted,
      topics: [
        _RoadmapTopic('Windows command line', 'Beginner', _TopicStatus.upNext),
        _RoadmapTopic(
          'Users, groups, and permissions',
          'Beginner',
          _TopicStatus.upNext,
        ),
      ],
    ),
    _RoadmapStage(
      title: 'Programming Fundamentals',
      description: 'Learn scripting concepts used to automate security tasks.',
      completedTopics: 0,
      totalTopics: 8,
      status: _StageStatus.notStarted,
      topics: [
        _RoadmapTopic(
          'Python syntax and data types',
          'Beginner',
          _TopicStatus.upNext,
        ),
        _RoadmapTopic(
          'Control flow and functions',
          'Beginner',
          _TopicStatus.upNext,
        ),
      ],
    ),
    _RoadmapStage(
      title: 'Web Technologies',
      description: 'Understand how websites and web applications are built.',
      completedTopics: 0,
      totalTopics: 7,
      status: _StageStatus.locked,
    ),
    _RoadmapStage(
      title: 'Web Application Security',
      description: 'Study common web risks and secure testing principles.',
      completedTopics: 0,
      totalTopics: 9,
      status: _StageStatus.locked,
    ),
    _RoadmapStage(
      title: 'Security Tools',
      description:
          'Get familiar with tools used during authorized security testing.',
      completedTopics: 0,
      totalTopics: 8,
      status: _StageStatus.locked,
    ),
    _RoadmapStage(
      title: 'Penetration Testing Methodology',
      description: 'Follow a structured, responsible assessment workflow.',
      completedTopics: 0,
      totalTopics: 7,
      status: _StageStatus.locked,
    ),
    _RoadmapStage(
      title: 'Practical Penetration Testing',
      description:
          'Apply your knowledge in safe, controlled practice environments.',
      completedTopics: 0,
      totalTopics: 10,
      status: _StageStatus.locked,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Roadmap')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.medium),
        children: [
          Text(
            'Penetration Tester Roadmap',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          Text(
            'A structured path from core IT knowledge to practical security testing.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.large),
          for (var index = 0; index < _stages.length; index++) ...[
            _StageCard(number: index + 1, stage: _stages[index]),
            if (index != _stages.length - 1)
              const SizedBox(height: AppSpacing.small),
          ],
        ],
      ),
    );
  }
}

class _StageCard extends StatelessWidget {
  const _StageCard({required this.number, required this.stage});

  final int number;
  final _RoadmapStage stage;

  @override
  Widget build(BuildContext context) {
    final isLocked = stage.status == _StageStatus.locked;
    final foregroundColor = isLocked
        ? AppColors.textSecondary
        : AppColors.textPrimary;
    final progress = stage.completedTopics / stage.totalTopics;

    return Card(
      child: ExpansionTile(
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
        leading: _StageNumber(number: number, status: stage.status),
        title: Text(
          stage.title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: foregroundColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stage.description,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: AppSpacing.small),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${stage.completedTopics}/${stage.totalTopics} topics',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  _StageStatusBadge(status: stage.status),
                ],
              ),
              const SizedBox(height: AppSpacing.small),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 4,
                  backgroundColor: AppColors.background,
                  valueColor: AlwaysStoppedAnimation(
                    isLocked ? AppColors.textSecondary : AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        children: [
          const Divider(height: AppSpacing.medium),
          if (stage.topics.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.small),
            for (final topic in stage.topics) _TopicRow(topic: topic),
          ] else if (isLocked) ...[
            const SizedBox(height: AppSpacing.medium),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Complete the earlier stages to unlock these topics.',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StageNumber extends StatelessWidget {
  const _StageNumber({required this.number, required this.status});

  final int number;
  final _StageStatus status;

  @override
  Widget build(BuildContext context) {
    final isLocked = status == _StageStatus.locked;
    final color = status == _StageStatus.inProgress
        ? AppColors.primary
        : status == _StageStatus.completed
        ? AppColors.secondary
        : AppColors.textSecondary;

    return Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: isLocked ? 0.08 : 0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: isLocked
          ? Icon(Icons.lock_outline_rounded, size: 18, color: color)
          : Text(
              '$number',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
    );
  }
}

class _StageStatusBadge extends StatelessWidget {
  const _StageStatusBadge({required this.status});

  final _StageStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      _StageStatus.completed => AppColors.secondary,
      _StageStatus.inProgress => AppColors.primary,
      _StageStatus.notStarted || _StageStatus.locked => AppColors.textSecondary,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        status.label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _TopicRow extends StatelessWidget {
  const _TopicRow({required this.topic});

  final _RoadmapTopic topic;

  @override
  Widget build(BuildContext context) {
    final isComplete = topic.status == _TopicStatus.completed;
    final isCurrent = topic.status == _TopicStatus.current;
    final statusColor = isComplete
        ? AppColors.secondary
        : isCurrent
        ? AppColors.primary
        : AppColors.textSecondary;
    final statusIcon = isComplete
        ? Icons.check_circle_rounded
        : isCurrent
        ? Icons.play_circle_outline_rounded
        : Icons.radio_button_unchecked_rounded;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(statusIcon, size: 18, color: statusColor),
          const SizedBox(width: AppSpacing.small),
          Expanded(
            child: Text(
              topic.title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isCurrent
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
                fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.small),
          _DifficultyBadge(label: topic.difficulty),
        ],
      ),
    );
  }
}

class _DifficultyBadge extends StatelessWidget {
  const _DifficultyBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final isBeginner = label == 'Beginner';
    final color = isBeginner ? AppColors.secondary : AppColors.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelSmall?.copyWith(color: color, fontSize: 10),
      ),
    );
  }
}

enum _StageStatus {
  completed('Completed'),
  inProgress('In Progress'),
  notStarted('Not Started'),
  locked('Locked');

  const _StageStatus(this.label);

  final String label;
}

enum _TopicStatus { completed, current, upNext }

class _RoadmapStage {
  const _RoadmapStage({
    required this.title,
    required this.description,
    required this.completedTopics,
    required this.totalTopics,
    required this.status,
    this.topics = const [],
  });

  final String title;
  final String description;
  final int completedTopics;
  final int totalTopics;
  final _StageStatus status;
  final List<_RoadmapTopic> topics;
}

class _RoadmapTopic {
  const _RoadmapTopic(this.title, this.difficulty, this.status);

  final String title;
  final String difficulty;
  final _TopicStatus status;
}
