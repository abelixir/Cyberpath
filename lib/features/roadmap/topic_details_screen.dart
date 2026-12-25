import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/data/cybersecurity_fundamentals_roadmap.dart';
import '../../core/data/quiz_questions.dart';
import '../../core/data/roadmap_catalog.dart';
import '../../core/data/topic_activities.dart';
import '../../core/data/topic_resources.dart';
import '../../core/services/progress_service.dart';
import '../../core/utils/app_spacing.dart';
import '../../shared/widgets/app_ui_components.dart';
import 'quiz_screen.dart';

class TopicDetailsScreen extends StatefulWidget {
  const TopicDetailsScreen({super.key, required this.topic});

  final RoadmapTopic topic;

  @override
  State<TopicDetailsScreen> createState() => _TopicDetailsScreenState();
}

class _TopicDetailsScreenState extends State<TopicDetailsScreen> {
  final _notesController = TextEditingController();
  String _status = ProgressService.notStarted;
  String? _notesMessage;
  bool _isLoading = true;
  bool _isSaving = false;

  RoadmapTopic get topic => widget.topic;
  String get _notesKey => 'topic_notes_${topic.id}';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _load() async {
    final status = await ProgressService.getTopicStatus(topic.id);
    final prefs = await SharedPreferences.getInstance();
    final notes = prefs.getString(_notesKey) ?? '';
    if (!mounted) return;
    setState(() {
      _status = status;
      _notesController.text = notes;
      _notesMessage = notes.trim().isEmpty ? null : 'Saved notes loaded';
      _isLoading = false;
    });
  }

  Future<void> _saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = await prefs.setString(_notesKey, _notesController.text);
    if (!mounted) return;
    if (saved) {
      setState(() => _notesMessage = 'Notes saved');
    } else {
      _showMessage('Unable to save notes.');
    }
  }

  Future<void> _setStatus(String status) async {
    final wasCompleted = _status == ProgressService.completed;
    setState(() => _isSaving = true);
    try {
      await ProgressService.setTopicStatus(topic.id, status);
      if (mounted) {
        setState(() => _status = status);
        if (status == ProgressService.completed && !wasCompleted) {
          _showMessage('Topic completed. Your progress has been saved.');
        }
      }
    } catch (error) {
      if (mounted) _showMessage('Unable to save progress: $error');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _takeQuiz() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => QuizScreen(topicId: topic.id)),
    );
    final status = await ProgressService.getTopicStatus(topic.id);
    if (mounted) setState(() => _status = status);
  }

  Future<void> _openLink(String url) async {
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }
    if (!opened && mounted) _showMessage('Unable to open the link.');
  }

  List<Widget> _section(String title, IconData icon, List<Widget> children) => [
    const SizedBox(height: AppSpacing.large),
    Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.medium,
              AppSpacing.medium,
              AppSpacing.medium,
              AppSpacing.small,
            ),
            child: Row(
              children: [
                AppListIcon(icon: icon, size: 36, iconSize: 20),
                const SizedBox(width: AppSpacing.small),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ...children,
        ],
      ),
    ),
  ];

  Widget _row(IconData icon, String text) => ListTile(
    dense: true,
    leading: AppListIcon(icon: icon, size: 36, iconSize: 20),
    title: Text(text),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isInProgress = _status == ProgressService.inProgress;
    final isCompleted = _status == ProgressService.completed;
    final canAct = !_isLoading && !_isSaving;
    final hasQuiz = quizQuestions.containsKey(topic.id);
    final resources = topicResources[topic.id] ?? const <LearningResource>[];
    final activities =
        topicActivities[topic.id] ??
        [
          'Create a quick reference sheet for ${topic.title}.',
          'Explain one objective in your own words with an example.',
          'Write three review questions and answer them without notes.',
        ];
    final statusLabel = isCompleted
        ? 'Completed'
        : isInProgress
        ? 'In Progress'
        : 'Not Started';
    final appStatus = isCompleted
        ? AppStatus.completed
        : isInProgress
        ? AppStatus.inProgress
        : AppStatus.notStarted;

    return Scaffold(
      appBar: AppBar(title: const Text('Topic details')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.medium,
                AppSpacing.medium,
                AppSpacing.medium,
                AppSpacing.large,
              ),
              children: [
                Card(
                  color: colors.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.large),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: colors.primary,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                Icons.menu_book_outlined,
                                color: colors.onPrimary,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.medium),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'TOPIC OVERVIEW',
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: colors.onPrimaryContainer
                                              .withValues(alpha: 0.76),
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.8,
                                        ),
                                  ),
                                  const SizedBox(height: AppSpacing.xsmall),
                                  Text(
                                    topic.title,
                                    style: theme.textTheme.headlineSmall
                                        ?.copyWith(
                                          color: colors.onPrimaryContainer,
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.medium),
                        Wrap(
                          spacing: AppSpacing.small,
                          runSpacing: AppSpacing.xsmall,
                          children: [
                            StatusChip(status: appStatus, label: statusLabel),
                            Chip(
                              label: Text(topic.difficulty),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                if (isCompleted) ...[
                  const SizedBox(height: AppSpacing.medium),
                  Card(
                    color: colors.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.medium),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: colors.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.check_rounded,
                              color: colors.onPrimary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.medium),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Topic completed',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    color: colors.onPrimaryContainer,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xsmall),
                                Text(
                                  'This topic is now part of your completed '
                                  'roadmap.',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onPrimaryContainer.withValues(
                                      alpha: 0.8,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                ..._section('About', Icons.info_outline, [
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.medium),
                    child: Text(
                      topic.description,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                    ),
                  ),
                ]),
                ..._section('Learning Objectives', Icons.flag_outlined, [
                  for (final objective in topic.objectives)
                    _row(Icons.flag_outlined, objective),
                ]),
                ..._section('Practical Activities', Icons.task_alt_outlined, [
                  for (final activity in activities)
                    _row(Icons.task_alt_outlined, activity),
                ]),
                if (topic.prerequisites.isNotEmpty)
                  ..._section('Prerequisites', Icons.checklist_outlined, [
                    for (final id in topic.prerequisites)
                      _row(
                        Icons.check_circle_outline,
                        topicTitleForId(id) ?? id,
                      ),
                  ]),
                if (resources.isNotEmpty)
                  ..._section('Learning Resources', Icons.link_outlined, [
                    for (final resource in resources)
                      ListTile(
                        leading: AppListIcon(
                          icon: _resourceIcon(resource.type),
                          size: 36,
                          iconSize: 20,
                        ),
                        title: Text(resource.title),
                        subtitle: Text(resource.type),
                        trailing: const Icon(
                          Icons.chevron_right_outlined,
                          size: 20,
                        ),
                        onTap: () => _openLink(resource.url),
                      ),
                  ]),
                if (hasQuiz)
                  ..._section('Quiz', Icons.quiz_outlined, [
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.medium),
                      child: Text(
                        'Check your understanding of this topic with a short '
                        'quiz.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ]),
                const SizedBox(height: AppSpacing.large),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.medium),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            const AppListIcon(
                              icon: Icons.notes_outlined,
                              size: 36,
                              iconSize: 20,
                            ),
                            const SizedBox(width: AppSpacing.small),
                            Text(
                              'My notes',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        if (_notesController.text.trim().isEmpty) ...[
                          const SizedBox(height: AppSpacing.small),
                          const EmptyState(
                            icon: Icons.notes_outlined,
                            message:
                                'No notes yet; jot down what you want to remember.',
                          ),
                        ],
                        TextField(
                          controller: _notesController,
                          minLines: 4,
                          maxLines: 8,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: const InputDecoration(
                            hintText: 'Write your notes for this topic...',
                          ),
                          onChanged: (_) =>
                              setState(() => _notesMessage = null),
                        ),
                        const SizedBox(height: AppSpacing.small),
                        FilledButton.icon(
                          onPressed: _saveNotes,
                          icon: const Icon(Icons.save_outlined),
                          label: const Text('Save Notes'),
                        ),
                        if (_notesMessage != null) ...[
                          const SizedBox(height: AppSpacing.small),
                          Text(
                            _notesMessage!,
                            style: TextStyle(color: theme.colorScheme.primary),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: colors.surface,
            border: Border(top: BorderSide(color: colors.outlineVariant)),
          ),
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: canAct && !isInProgress
                      ? () => _setStatus(ProgressService.inProgress)
                      : null,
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
                      : hasQuiz
                      ? _takeQuiz
                      : isCompleted
                      ? null
                      : () => _setStatus(ProgressService.completed),
                  child: Text(
                    hasQuiz
                        ? (isCompleted ? 'Retake Quiz' : 'Start Quiz')
                        : (isCompleted ? 'Completed' : 'Mark as Completed'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _resourceIcon(String type) {
    final normalizedType = type.toLowerCase();
    if (normalizedType.contains('video')) return Icons.play_circle_outline;
    if (normalizedType.contains('book') || normalizedType.contains('article')) {
      return Icons.menu_book_outlined;
    }
    if (normalizedType.contains('course')) return Icons.school_outlined;
    return Icons.link_outlined;
  }
}
