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
    setState(() => _isSaving = true);
    try {
      await ProgressService.setTopicStatus(topic.id, status);
      if (mounted) setState(() => _status = status);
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

  List<Widget> _section(String title, List<Widget> children) => [
    const SizedBox(height: AppSpacing.large),
    SectionHeader(title: title),
    const SizedBox(height: AppSpacing.small),
    Card(child: Column(children: children)),
  ];

  Widget _row(IconData icon, String text) => ListTile(
    dense: true,
    leading: AppListIcon(icon: icon, size: 36, iconSize: 20),
    title: Text(text),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
      appBar: AppBar(title: Text(topic.title)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.medium),
              children: [
                Text(
                  topic.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppSpacing.small),
                Wrap(
                  spacing: AppSpacing.small,
                  runSpacing: AppSpacing.small,
                  children: [
                    StatusChip(status: appStatus, label: statusLabel),
                    Chip(
                      label: Text(topic.difficulty),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                ..._section('About', [
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.medium),
                    child: Text(
                      topic.description,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                    ),
                  ),
                ]),
                ..._section('Learning Objectives', [
                  for (final objective in topic.objectives)
                    _row(Icons.flag_outlined, objective),
                ]),
                ..._section('Practical Activities', [
                  for (final activity in activities)
                    _row(Icons.task_alt_outlined, activity),
                ]),
                if (topic.prerequisites.isNotEmpty)
                  ..._section('Prerequisites', [
                    for (final id in topic.prerequisites)
                      _row(
                        Icons.check_circle_outline,
                        topicTitleForId(id) ?? id,
                      ),
                  ]),
                if (resources.isNotEmpty)
                  ..._section('Learning Resources', [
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
                const SizedBox(height: AppSpacing.large),
                const SectionHeader(title: 'My notes'),
                const SizedBox(height: AppSpacing.small),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.medium),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (_notesController.text.trim().isEmpty)
                          const EmptyState(
                            icon: Icons.notes_outlined,
                            message:
                                'No notes yet; jot down what you want to remember.',
                          ),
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
        child: Padding(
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
                        ? (isCompleted ? 'Retake Quiz' : 'Take Quiz')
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
