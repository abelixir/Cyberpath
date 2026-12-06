import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/app_spacing.dart';

class TopicDetailsScreen extends StatelessWidget {
  const TopicDetailsScreen({super.key});

  static const _topicTitle = 'Basic Terminal Commands';
  static const _stageTitle = 'Linux Fundamentals';

  static const _objectives = [
    'Navigate the file system using absolute and relative paths.',
    'Create, view, copy, move, and remove files and directories.',
    'Use command options and arguments to control command behavior.',
    'Read command help and manual pages to find relevant options.',
    'Combine simple commands to work more efficiently in the terminal.',
  ];

  static const _prerequisites = [
    'Computer Fundamentals',
    'Introduction to Linux',
  ];

  static const _resources = [
    _LearningResource(
      title: 'The Linux command line for beginners',
      source: 'Ubuntu Tutorials',
      note: 'A practical introduction to working in a Linux terminal.',
      type: _ResourceType.documentation,
    ),
    _LearningResource(
      title: 'Linux Command Line Basics',
      source: 'Video tutorial',
      note: 'A guided overview of essential commands and navigation.',
      type: _ResourceType.video,
    ),
    _LearningResource(
      title: 'Linux fundamentals practice',
      source: 'Interactive lab',
      note: 'Reinforce command-line skills in a safe practice environment.',
      type: _ResourceType.lab,
    ),
    _LearningResource(
      title: 'Essential Linux commands cheatsheet',
      source: 'Reference article',
      note: 'A quick reference for common commands and their usage.',
      type: _ResourceType.article,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text(_topicTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.medium),
        children: [
          Text(
            _topicTitle,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          Text(
            _stageTitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          const Wrap(
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: [
              _TopicBadge(
                label: 'Beginner',
                color: AppColors.secondary,
                icon: Icons.signal_cellular_alt_1_bar_rounded,
              ),
              _TopicBadge(
                label: 'In Progress',
                color: AppColors.primary,
                icon: Icons.play_circle_outline_rounded,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.large),
          const _SectionHeading(title: 'About this topic'),
          const SizedBox(height: AppSpacing.small),
          Text(
            'Get comfortable using a Linux shell to navigate directories and '
            'manage files. You will practice the core commands used to inspect '
            'and organize a system, and learn how to find help when you need it.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
              height: 1.55,
            ),
          ),
          const SizedBox(height: AppSpacing.large),
          const _SectionHeading(title: 'Learning Objectives'),
          const SizedBox(height: AppSpacing.small),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.medium),
              child: Column(
                children: [
                  for (final objective in _objectives)
                    _ObjectiveRow(text: objective),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.large),
          const _SectionHeading(title: 'Prerequisites'),
          const SizedBox(height: AppSpacing.small),
          Card(
            child: _prerequisites.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(AppSpacing.medium),
                    child: Text(
                      'No prerequisites',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(AppSpacing.medium),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (
                          var index = 0;
                          index < _prerequisites.length;
                          index++
                        ) ...[
                          if (index > 0)
                            const SizedBox(height: AppSpacing.small),
                          _PrerequisiteRow(title: _prerequisites[index]),
                        ],
                      ],
                    ),
                  ),
          ),
          const SizedBox(height: AppSpacing.large),
          const _SectionHeading(title: 'Learning Resources'),
          const SizedBox(height: AppSpacing.small),
          for (final resource in _resources) ...[
            _ResourceCard(resource: resource),
            const SizedBox(height: AppSpacing.small),
          ],
          const SizedBox(height: AppSpacing.large),
          const _SectionHeading(title: 'My Notes'),
          const SizedBox(height: AppSpacing.small),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.medium),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.edit_note_rounded,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.small),
                  Expanded(
                    child: Text(
                      'Add your notes here...',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.medium,
            AppSpacing.small,
            AppSpacing.medium,
            AppSpacing.medium,
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _showStatusMessage(
                    context,
                    'Topic marked as in progress.',
                  ),
                  child: const Text('Mark as In Progress'),
                ),
              ),
              const SizedBox(width: AppSpacing.small),
              Expanded(
                child: FilledButton(
                  onPressed: () =>
                      _showStatusMessage(context, 'Topic marked as completed.'),
                  child: const Text('Mark as Completed'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showStatusMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}

class _TopicBadge extends StatelessWidget {
  const _TopicBadge({
    required this.label,
    required this.color,
    required this.icon,
  });

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ObjectiveRow extends StatelessWidget {
  const _ObjectiveRow({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Icon(Icons.circle, size: 6, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.small),
          Expanded(
            child: Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrerequisiteRow extends StatelessWidget {
  const _PrerequisiteRow({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.check_circle_outline_rounded,
          size: 18,
          color: AppColors.secondary,
        ),
        const SizedBox(width: AppSpacing.small),
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.bodyMedium),
        ),
        const Icon(
          Icons.chevron_right_rounded,
          size: 20,
          color: AppColors.textSecondary,
        ),
      ],
    );
  }
}

class _ResourceCard extends StatelessWidget {
  const _ResourceCard({required this.resource});

  final _LearningResource resource;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text('${resource.source} resource coming soon.'),
              ),
            );
        },
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  resource.type.icon,
                  size: 21,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.medium),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      resource.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      resource.source,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                    if (resource.note != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        resource.note!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.small),
              const Icon(
                Icons.open_in_new_rounded,
                size: 18,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _ResourceType {
  video(Icons.play_circle_outline_rounded),
  documentation(Icons.article_outlined),
  article(Icons.menu_book_outlined),
  lab(Icons.science_outlined);

  const _ResourceType(this.icon);

  final IconData icon;
}

class _LearningResource {
  const _LearningResource({
    required this.title,
    required this.source,
    required this.type,
    this.note,
  });

  final String title;
  final String source;
  final String? note;
  final _ResourceType type;
}
