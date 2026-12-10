import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/cybersecurity_fundamentals_roadmap.dart';
import '../../core/services/progress_service.dart';
import '../../core/utils/app_spacing.dart';

class TopicDetailsScreen extends StatefulWidget {
  const TopicDetailsScreen({super.key, required this.topic});

  final RoadmapTopic topic;

  @override
  State<TopicDetailsScreen> createState() => _TopicDetailsScreenState();
}

class _TopicDetailsScreenState extends State<TopicDetailsScreen> {
  String _status = ProgressService.notStarted;
  bool _isLoading = true;
  bool _isSaving = false;
  Object? _loadError;

  RoadmapTopic get topic => widget.topic;

  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  Future<void> _loadStatus() async {
    try {
      final status = await ProgressService.getTopicStatus(topic.id);
      if (!mounted) return;
      setState(() {
        _status = status;
        _isLoading = false;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _loadError = error;
        _isLoading = false;
      });
    }
  }

  Future<void> _setStatus(String status) async {
    final previousStatus = _status;
    setState(() {
      _status = status;
      _isSaving = true;
    });

    try {
      await ProgressService.setTopicStatus(topic.id, status);
      if (!mounted) return;
      setState(() => _isSaving = false);
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _status = previousStatus;
        _isSaving = false;
      });
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text('Unable to save progress: $error')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusPresentation = _statusPresentation(_status);

    return Scaffold(
      appBar: AppBar(title: Text(topic.title)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: Text('Unable to load topic progress: $_loadError'),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.medium),
              children: [
                // Title
                Text(
                  topic.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.small),

                // Badges
                Wrap(
                  spacing: AppSpacing.small,
                  runSpacing: AppSpacing.small,
                  children: [
                    _TopicBadge(
                      label: topic.difficulty,
                      color: topic.difficulty == 'Beginner'
                          ? AppColors.secondary
                          : AppColors.primary,
                      icon: Icons.signal_cellular_alt_1_bar_rounded,
                    ),
                    _TopicBadge(
                      label: statusPresentation.label,
                      color: statusPresentation.color,
                      icon: statusPresentation.icon,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.large),

                // About
                const _SectionHeading(title: 'About this topic'),
                const SizedBox(height: AppSpacing.small),
                Text(
                  topic.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: AppSpacing.large),

                // Learning Objectives
                const _SectionHeading(title: 'Learning Objectives'),
                const SizedBox(height: AppSpacing.small),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.medium),
                    child: Column(
                      children: [
                        for (final objective in topic.objectives)
                          _ObjectiveRow(text: objective),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.large),

                if (topic.prerequisites.isNotEmpty) ...[
                  const _SectionHeading(title: 'Prerequisites'),
                  const SizedBox(height: AppSpacing.small),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.medium),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final prereq in topic.prerequisites) ...[
                            _PrerequisiteRow(title: _topicTitle(prereq)),
                            const SizedBox(height: AppSpacing.small),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.large),
                ],

                // Resources (placeholder for now)
                const _SectionHeading(title: 'Learning Resources'),
                const SizedBox(height: AppSpacing.small),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.medium),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.link_rounded,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: AppSpacing.small),
                        Expanded(
                          child: Text(
                            'Curated resources will be added here soon.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.large),

                // Notes placeholder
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
                const SizedBox(height: AppSpacing.large),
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
                  onPressed: _isLoading || _isSaving || _loadError != null
                      ? null
                      : () => _setStatus(ProgressService.inProgress),
                  child: const Text('Mark as In Progress'),
                ),
              ),
              const SizedBox(width: AppSpacing.small),
              Expanded(
                child: FilledButton(
                  onPressed: _isLoading || _isSaving || _loadError != null
                      ? null
                      : () => _setStatus(ProgressService.completed),
                  child: const Text('Mark as Completed'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

({String label, Color color, IconData icon}) _statusPresentation(
  String status,
) {
  switch (status) {
    case ProgressService.inProgress:
      return (
        label: 'In Progress',
        color: AppColors.primary,
        icon: Icons.play_circle_outline_rounded,
      );
    case ProgressService.completed:
      return (
        label: 'Completed',
        color: Colors.green,
        icon: Icons.check_circle_rounded,
      );
    default:
      return (
        label: 'Not Started',
        color: AppColors.textSecondary,
        icon: Icons.radio_button_unchecked_rounded,
      );
  }
}

String _topicTitle(String topicId) {
  for (final stage in cybersecurityFundamentalsRoadmap.stages) {
    for (final topic in stage.topics) {
      if (topic.id == topicId) return topic.title;
    }
  }
  return topicId.replaceAll('_', ' ');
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
      ],
    );
  }
}
@workspace

Continue improving CyberPath.

Current good state:
- ProgressService has calculateRoadmapProgress
- ProgressScreen is working well with real data
- Topic status system works

GOAL:
Make the HomeScreen overall progress and quick stats fully real and consistent with ProgressScreen.

Please do the following:

1. Update HomeScreen (lib/features/home/home_screen.dart)
   - Load overall progress using ProgressService.calculateRoadmapProgress (same as ProgressScreen)
   - Make the Overall Progress card show real percentage and real completed topics count
   - Make the Quick Stats row show:
     - Completed topics (real number)
     - In Progress topics (real number)
     - You can keep Study Time as 0h for now
   - When the user returns from TopicDetailsScreen, refresh the progress numbers (same way Continue Learning already refreshes)

2. Keep the design exactly the same (cards, colors, spacing).

3. Make sure both Home and Progress screens use the same calculation so numbers always match.

Important:
- Do not break existing Continue Learning functionality
- Keep code clean and consistent with current style
- No new packages

After changes, list the files you modified.