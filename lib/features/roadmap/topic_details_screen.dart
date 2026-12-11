import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/cybersecurity_fundamentals_roadmap.dart';
import '../../core/data/quiz_questions.dart';
import '../../core/data/roadmap_catalog.dart';
import '../../core/data/topic_resources.dart';
import '../../core/services/progress_service.dart';
import '../../core/utils/app_spacing.dart';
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
    Text(title, style: Theme.of(context).textTheme.titleMedium),
    const SizedBox(height: AppSpacing.small),
    Card(child: Column(children: children)),
  ];

  Widget _row(IconData icon, String text) => ListTile(
    dense: true,
    leading: Icon(icon, size: 18, color: AppColors.primary),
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
    final statusLabel = isCompleted
        ? 'Completed'
        : isInProgress
        ? 'In Progress'
        : 'Not Started';

    return Scaffold(
      appBar: AppBar(title: Text(topic.title)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.medium),
              children: [
                Text(topic.title, style: theme.textTheme.headlineSmall),
                const SizedBox(height: AppSpacing.small),
                Text(
                  '${topic.difficulty} · $statusLabel',
                  style: const TextStyle(color: AppColors.primary),
                ),
                const SizedBox(height: AppSpacing.medium),
                Text(topic.description),
                ..._section('Learning Objectives', [
                  for (final objective in topic.objectives)
                    _row(Icons.flag_outlined, objective),
                ]),
                ..._section('Practical Activities', [
                  _row(
                    Icons.edit_note_rounded,
                    'Create a quick reference sheet for ${topic.title}.',
                  ),
                  _row(
                    Icons.record_voice_over_outlined,
                    'Explain one objective in your own words with an example.',
                  ),
                  _row(
                    Icons.quiz_outlined,
                    'Write three review questions and answer them without notes.',
                  ),
                ]),
                if (topic.prerequisites.isNotEmpty)
                  ..._section('Prerequisites', [
                    for (final id in topic.prerequisites)
                      _row(
                        Icons.check_circle_outline_rounded,
                        topicTitleForId(id) ?? id,
                      ),
                  ]),
                if (resources.isNotEmpty)
                  ..._section('Learning Resources', [
                    for (final resource in resources)
                      ListTile(
                        title: Text(resource.title),
                        subtitle: Text(resource.type),
                        trailing: const Icon(Icons.open_in_new_rounded),
                        onTap: () => _openLink(resource.url),
                      ),
                  ]),
                const SizedBox(height: AppSpacing.large),
                Text('My Notes', style: theme.textTheme.titleMedium),
                const SizedBox(height: AppSpacing.small),
                TextField(
                  controller: _notesController,
                  minLines: 4,
                  maxLines: 8,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    hintText: 'Write your notes for this topic...',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => setState(() => _notesMessage = null),
                ),
                const SizedBox(height: AppSpacing.small),
                FilledButton.icon(
                  onPressed: _saveNotes,
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Save Notes'),
                ),
                if (_notesMessage != null)
                  Text(
                    _notesMessage!,
                    style: const TextStyle(color: AppColors.secondary),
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
}