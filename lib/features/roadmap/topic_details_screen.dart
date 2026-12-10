import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/cybersecurity_fundamentals_roadmap.dart';
import '../../core/data/roadmap_catalog.dart';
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
  bool _isSavingNotes = false;
  bool _notesSaved = false;
  Object? _loadError;
  Object? _notesError;
  final TextEditingController _notesController = TextEditingController();

  RoadmapTopic get topic => widget.topic;
  String get _notesKey => 'topic_notes_${topic.id}';

  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  Future<void> _loadStatus() async {
    try {
      final status = await ProgressService.getTopicStatus(topic.id);
      final prefs = await SharedPreferences.getInstance();
      final notes = prefs.getString(_notesKey) ?? '';
      if (!mounted) return;
      setState(() {
        _status = status;
        _notesController.text = notes;
        _notesSaved = notes.trim().isNotEmpty;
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

  Future<void> _saveNotes() async {
    setState(() {
      _isSavingNotes = true;
      _notesSaved = false;
      _notesError = null;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = await prefs.setString(_notesKey, _notesController.text);
      if (!saved) {
        throw Exception('Unable to save notes for "${topic.title}".');
      }
      if (!mounted) return;
      setState(() {
        _isSavingNotes = false;
        _notesSaved = true;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _isSavingNotes = false;
        _notesError = error;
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
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusPresentation = _statusPresentation(_status);
    final activities = _practicalActivitiesFor(topic);
    final resources = _resourcesForTopic(topic);

    final canAct = !_isLoading && !_isSaving && _loadError == null;
    final isInProgress = _status == ProgressService.inProgress;
    final isCompleted = _status == ProgressService.completed;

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
                    Text(
                      topic.title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.small),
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
                    const _SectionHeading(title: 'Practical Activities'),
                    const SizedBox(height: AppSpacing.small),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.medium),
                        child: Column(
                          children: [
                            for (var index = 0;
                                index < activities.length;
                                index++) ...[
                              _PracticalActivityRow(
                                number: index + 1,
                                activity: activities[index],
                              ),
                              if (index != activities.length - 1)
                                const Divider(height: AppSpacing.medium),
                            ],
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
                    const _SectionHeading(title: 'Learning Resources'),
                    const SizedBox(height: AppSpacing.small),
                    for (var index = 0; index < resources.length; index++) ...[
                      _LearningResourceCard(resource: resources[index]),
                      if (index != resources.length - 1)
                        const SizedBox(height: AppSpacing.small),
                    ],
                    const SizedBox(height: AppSpacing.large),
                    const _SectionHeading(title: 'My Notes'),
                    const SizedBox(height: AppSpacing.small),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.medium),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TextField(
                              controller: _notesController,
                              enabled: !_isSavingNotes,
                              minLines: 4,
                              maxLines: 8,
                              textCapitalization: TextCapitalization.sentences,
                              decoration: const InputDecoration(
                                hintText: 'Write your notes for this topic...',
                                alignLabelWithHint: true,
                                border: OutlineInputBorder(),
                              ),
                              onChanged: (_) {
                                setState(() {
                                  _notesSaved = false;
                                  _notesError = null;
                                });
                              },
                            ),
                            const SizedBox(height: AppSpacing.small),
                            Row(
                              children: [
                                FilledButton.icon(
                                  onPressed: _isLoading || _isSavingNotes
                                      ? null
                                      : _saveNotes,
                                  icon: _isSavingNotes
                                      ? const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Icon(
                                          Icons.save_outlined,
                                          size: 18,
                                        ),
                                  label: Text(
                                    _isSavingNotes
                                        ? 'Saving...'
                                        : 'Save Notes',
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.small),
                                if (_notesSaved)
                                  Text(
                                    _notesController.text.trim().isEmpty
                                        ? 'Notes saved'
                                        : 'Saved notes loaded',
                                    style:
                                        theme.textTheme.bodySmall?.copyWith(
                                      color: AppColors.secondary,
                                    ),
                                  )
                                else if (_notesError != null)
                                  Expanded(
                                    child: Text(
                                      'Unable to save notes: $_notesError',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                        color: theme.colorScheme.error,
                                      ),
                                    ),
                                  ),
                              ],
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
                  onPressed: !canAct
                      ? null
                      : isInProgress
                          ? null
                          : () => _setStatus(ProgressService.inProgress),
                  child: Text(
                    isInProgress
                        ? 'In Progress'
                        : isCompleted
                            ? 'Back to In Progress'
                            : 'Mark as In Progress',
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.small),
              Expanded(
                child: FilledButton(
                  onPressed: !canAct
                      ? null
                      : isCompleted
                          ? null
                          : () => _setStatus(ProgressService.completed),
                  child: Text(
                    isCompleted ? 'Completed' : 'Mark as Completed',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

List<String> _practicalActivitiesFor(RoadmapTopic topic) {
  final firstObjective = topic.objectives.isEmpty
      ? 'one key idea from ${topic.title}'
      : topic.objectives.first;
  return [
    'Create a quick reference sheet for ${topic.title} using the learning objectives above.',
    'Explain "$firstObjective" in your own words and include a real-world example.',
    'Write three review questions about this topic, answer them without notes, then check what to revisit.',
  ];
}

List<_LearningResource> _resourcesForTopic(RoadmapTopic topic) => [
      _LearningResource(
        title: 'CISA Cybersecurity Guidance',
        description:
            'Read practical guidance related to ${topic.title} and how it supports safer everyday security.',
        type: 'Article',
      ),
      _LearningResource(
        title: 'TryHackMe: Pre Security',
        description:
            'Explore a beginner-friendly guided exercise that reinforces concepts from ${topic.title}.',
        type: 'Lab',
      ),
      _LearningResource(
        title: 'Cisco Networking Academy',
        description:
            'Watch introductory lessons and revisit the core ideas behind ${topic.title}.',
        type: 'Video',
      ),
      _LearningResource(
        title: 'NIST Cybersecurity Framework',
        description:
            'Consult official documentation and connect ${topic.title} to broader security practices.',
        type: 'Documentation',
      ),
    ];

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
  return topicTitleForId(topicId) ?? topicId.replaceAll('_', ' ');
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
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
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.45,
                  ),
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

class _PracticalActivityRow extends StatelessWidget {
  const _PracticalActivityRow({
    required this.number,
    required this.activity,
  });

  final int number;
  final String activity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.small),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text(
              '$number',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
          const SizedBox(width: AppSpacing.small),
          Expanded(
            child: Text(
              activity,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.45,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LearningResource {
  const _LearningResource({
    required this.title,
    required this.description,
    required this.type,
  });

  final String title;
  final String description;
  final String type;
}

class _LearningResourceCard extends StatelessWidget {
  const _LearningResourceCard({required this.resource});

  final _LearningResource resource;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final icon = switch (resource.type) {
      'Lab' => Icons.science_outlined,
      'Video' => Icons.play_circle_outline_rounded,
      'Documentation' => Icons.menu_book_outlined,
      _ => Icons.article_outlined,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: AppSpacing.small),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          resource.title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.small),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          resource.type,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    resource.description,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.4,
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