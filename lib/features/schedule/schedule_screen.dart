import 'package:flutter/material.dart';

import '../../core/data/cybersecurity_fundamentals_roadmap.dart';
import '../../core/data/roadmap_catalog.dart';
import '../../core/models/study_session.dart';
import '../../core/services/schedule_service.dart';
import '../../core/services/user_prefs.dart';
import '../../core/utils/app_spacing.dart';
import '../../shared/widgets/app_ui_components.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key, this.refreshToken = 0, this.onMenuPressed});

  final int refreshToken;
  final VoidCallback? onMenuPressed;

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  List<StudySession> _sessions = [];
  bool _isLoading = true;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _loadSessions(showLoading: true);
  }

  @override
  void didUpdateWidget(ScheduleScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshToken != widget.refreshToken) _loadSessions();
  }

  Future<void> _loadSessions({bool showLoading = false}) async {
    if (showLoading) {
      setState(() {
        _isLoading = true;
        _loadError = null;
      });
    }

    try {
      final sessions = await ScheduleService.getSessions();
      if (!mounted) return;
      setState(() {
        _sessions = sessions;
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

  Future<void> _createSession() async {
    final session = await showDialog<StudySession>(
      context: context,
      builder: (_) => const _CreateSessionDialog(),
    );
    if (session == null) return;

    try {
      final reminderScheduled = await ScheduleService.addSession(session);
      await _loadSessions();
      if (!reminderScheduled &&
          session.startTime.isAfter(DateTime.now()) &&
          await UserPrefs.areRemindersEnabled()) {
        _showReminderUnavailable();
      }
    } on Exception catch (error) {
      _showError('Unable to create study session: $error');
    }
  }

  Future<void> _editSession(StudySession session) async {
    final updated = await showDialog<StudySession>(
      context: context,
      builder: (_) => _CreateSessionDialog(session: session),
    );
    if (updated == null) return;

    try {
      final reminderScheduled = await ScheduleService.updateSession(updated);
      await _loadSessions();
      if (!reminderScheduled &&
          !updated.isCompleted &&
          updated.startTime.isAfter(DateTime.now()) &&
          await UserPrefs.areRemindersEnabled()) {
        _showReminderUnavailable();
      }
    } on Exception catch (error) {
      _showError('Unable to update study session: $error');
    }
  }

  Future<void> _toggleCompleted(StudySession session) async {
    try {
      final reminderUpdated = await ScheduleService.setCompleted(
        session.id,
        !session.isCompleted,
      );
      await _loadSessions();
      if (!reminderUpdated &&
          (session.isCompleted || session.startTime.isAfter(DateTime.now()))) {
        _showError(
          session.isCompleted
              ? 'The session was reopened, but no reminder was scheduled.'
              : 'The session was completed, but its reminder could not be '
                    'canceled.',
        );
      }
    } on Exception catch (error) {
      _showError('Unable to update study session: $error');
    }
  }

  Future<void> _deleteSession(StudySession session) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete study session?'),
        content: Text('“${session.title}” will be removed from your schedule.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (shouldDelete != true) return;

    try {
      final reminderCanceled = await ScheduleService.deleteSession(session.id);
      await _loadSessions();
      if (!reminderCanceled) {
        _showError(
          'The session was deleted, but its reminder could not be canceled.',
        );
      }
    } on Exception catch (error) {
      _showError('Unable to delete study session: $error');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _showReminderUnavailable() {
    _showError(
      'Session saved, but no reminder was scheduled. Allow notifications '
      'for CyberPath to receive study reminders.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final upcoming =
        _sessions
            .where(
              (session) =>
                  !session.isCompleted && !session.startTime.isBefore(now),
            )
            .toList()
          ..sort((a, b) => a.startTime.compareTo(b.startTime));
    final pastOrCompleted =
        _sessions
            .where(
              (session) =>
                  session.isCompleted || session.startTime.isBefore(now),
            )
            .toList()
          ..sort((a, b) => b.startTime.compareTo(a.startTime));

    return Scaffold(
      appBar: AppBar(
        leading: AppMenuButton(onPressed: widget.onMenuPressed),
        title: const Text('Schedule'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isLoading || _loadError != null ? null : _createSession,
        icon: const Icon(Icons.add_outlined),
        label: const Text('Add Study Session'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Unable to load study sessions: $_loadError'),
                    const SizedBox(height: AppSpacing.medium),
                    OutlinedButton.icon(
                      onPressed: () => _loadSessions(showLoading: true),
                      icon: const Icon(Icons.refresh_outlined),
                      label: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            )
          : _buildSessionList(upcoming, pastOrCompleted),
    );
  }

  Widget _buildSessionList(
    List<StudySession> upcoming,
    List<StudySession> pastOrCompleted,
  ) {
    final now = DateTime.now();
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.medium,
        AppSpacing.medium,
        AppSpacing.medium,
        96,
      ),
      children: [
        _ScheduleHeader(date: now),
        const SizedBox(height: AppSpacing.large),
        _SessionSection(
          title: 'Upcoming sessions',
          sessions: upcoming,
          emptyTitle: 'Make time for your next milestone',
          emptyMessage:
              'No sessions yet; plan your next study block whenever you are ready.',
          emptyAction: _createSession,
          emptyActionLabel: 'Create study session',
          onToggleCompleted: _toggleCompleted,
          onDelete: _deleteSession,
          onEdit: _editSession,
        ),
        const SizedBox(height: AppSpacing.large),
        _SessionSection(
          title: 'Past & completed',
          sessions: pastOrCompleted,
          emptyTitle: 'Your history will appear here',
          emptyMessage: 'No past or completed sessions yet.',
          onToggleCompleted: _toggleCompleted,
          onDelete: _deleteSession,
          onEdit: _editSession,
        ),
      ],
    );
  }
}

class _ScheduleHeader extends StatelessWidget {
  const _ScheduleHeader({required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      color: colors.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.calendar_month_outlined,
                size: 24,
                color: colors.onPrimary,
              ),
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${_monthName(date.month)} ${date.year}',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: colors.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your upcoming learning sessions',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onPrimaryContainer.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.event_available_outlined,
              color: colors.onPrimaryContainer.withValues(alpha: 0.7),
            ),
          ],
        ),
      ),
    );
  }
}

class _SessionSection extends StatelessWidget {
  const _SessionSection({
    required this.title,
    required this.sessions,
    required this.emptyTitle,
    required this.emptyMessage,
    this.emptyAction,
    this.emptyActionLabel,
    required this.onToggleCompleted,
    required this.onDelete,
    required this.onEdit,
  });

  final String title;
  final List<StudySession> sessions;
  final String emptyTitle;
  final String emptyMessage;
  final VoidCallback? emptyAction;
  final String? emptyActionLabel;
  final ValueChanged<StudySession> onToggleCompleted;
  final ValueChanged<StudySession> onDelete;
  final ValueChanged<StudySession> onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: title),
        const SizedBox(height: AppSpacing.medium),
        if (sessions.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.medium),
              child: Column(
                children: [
                  EmptyState(
                    icon: Icons.event_note_outlined,
                    title: emptyTitle,
                    message: emptyMessage,
                  ),
                  if (emptyAction != null)
                    FilledButton.icon(
                      onPressed: emptyAction,
                      icon: const Icon(Icons.add_outlined),
                      label: Text(emptyActionLabel ?? 'Add session'),
                    ),
                ],
              ),
            ),
          )
        else
          for (var index = 0; index < sessions.length; index++) ...[
            _SessionCard(
              session: sessions[index],
              onToggleCompleted: () => onToggleCompleted(sessions[index]),
              onDelete: () => onDelete(sessions[index]),
              onEdit: () => onEdit(sessions[index]),
            ),
            if (index != sessions.length - 1)
              const SizedBox(height: AppSpacing.small),
          ],
      ],
    );
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard({
    required this.session,
    required this.onToggleCompleted,
    required this.onDelete,
    required this.onEdit,
  });

  final StudySession session;
  final VoidCallback onToggleCompleted;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final statusLabel = session.isCompleted
        ? 'Completed'
        : session.startTime.isBefore(DateTime.now())
        ? 'Past'
        : 'Upcoming';
    final appStatus = session.isCompleted
        ? AppStatus.completed
        : session.startTime.isBefore(DateTime.now())
        ? AppStatus.notStarted
        : AppStatus.inProgress;
    final topicTitle = _topicTitle(session.topicId);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    session.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.small),
                StatusChip(status: appStatus, label: statusLabel),
              ],
            ),
            const SizedBox(height: AppSpacing.medium),
            Wrap(
              spacing: AppSpacing.medium,
              runSpacing: AppSpacing.small,
              children: [
                _SessionDetail(
                  icon: Icons.calendar_today_outlined,
                  label: _formatDate(session.date),
                ),
                _SessionDetail(
                  icon: Icons.schedule_outlined,
                  label:
                      '${_formatTime(context, session.startTime)} – ${_formatTime(context, session.endTime)}',
                ),
                _SessionDetail(
                  icon: Icons.timelapse_outlined,
                  label: '${session.durationMinutes} min',
                ),
                if (topicTitle != null)
                  _SessionDetail(
                    icon: Icons.menu_book_outlined,
                    label: topicTitle,
                  ),
              ],
            ),
            if (session.notes?.isNotEmpty == true) ...[
              const SizedBox(height: AppSpacing.small),
              Text(
                session.notes!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.small),
            Wrap(
              alignment: WrapAlignment.start,
              spacing: AppSpacing.xsmall,
              runSpacing: AppSpacing.xsmall,
              children: [
                TextButton.icon(
                  onPressed: onToggleCompleted,
                  icon: Icon(
                    session.isCompleted
                        ? Icons.undo_outlined
                        : Icons.check_circle_outline,
                    size: 20,
                  ),
                  label: Text(
                    session.isCompleted ? 'Mark incomplete' : 'Mark complete',
                  ),
                ),
                AppIconButton(
                  label: 'Edit session',
                  onPressed: onEdit,
                  icon: Icons.edit_outlined,
                  size: 20,
                ),
                AppIconButton(
                  label: 'Delete session',
                  onPressed: onDelete,
                  icon: Icons.delete_outline,
                  color: colorScheme.onSurfaceVariant,
                  size: 20,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SessionDetail extends StatelessWidget {
  const _SessionDetail({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: AppSpacing.xsmall),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: color),
        ),
      ],
    );
  }
}

class _CreateSessionDialog extends StatefulWidget {
  const _CreateSessionDialog({this.session});

  final StudySession? session;

  @override
  State<_CreateSessionDialog> createState() => _CreateSessionDialogState();
}

class _CreateSessionDialogState extends State<_CreateSessionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  DateTime _date = DateTime.now();
  TimeOfDay _startTime = TimeOfDay.now();
  int _durationMinutes = 45;
  String? _topicId;
  List<RoadmapTopic> _topics = [];
  bool _isLoadingTopics = true;
  Object? _topicsError;

  @override
  void initState() {
    super.initState();
    final session = widget.session;
    if (session != null) {
      _titleController.text = session.title;
      _date = session.date;
      _startTime = TimeOfDay.fromDateTime(session.startTime);
      _durationMinutes = session.durationMinutes;
      _topicId = session.topicId;
    }
    _loadTopics();
  }

  Future<void> _loadTopics() async {
    try {
      final career = await UserPrefs.getCareer();
      final topics = roadmapForCareer(
        career,
      ).stages.expand((stage) => stage.topics).toList();
      if (!mounted) return;
      setState(() {
        _topics = topics;
        if (_topicId != null && !topics.any((topic) => topic.id == _topicId)) {
          _topicId = null;
        }
        _isLoadingTopics = false;
        _topicsError = null;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoadingTopics = false;
        _topicsError = error;
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (selectedDate != null) {
      setState(() => _date = selectedDate);
    }
  }

  Future<void> _pickStartTime() async {
    final selectedTime = await showTimePicker(
      context: context,
      initialTime: _startTime,
    );
    if (selectedTime != null) {
      setState(() => _startTime = selectedTime);
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final start = DateTime(
      _date.year,
      _date.month,
      _date.day,
      _startTime.hour,
      _startTime.minute,
    );
    final original = widget.session;
    Navigator.of(context).pop(
      StudySession(
        id: original?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        topicId: _topicId,
        startTime: start,
        durationMinutes: _durationMinutes,
        isCompleted: original?.isCompleted ?? false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.session == null ? 'New study session' : 'Edit study session',
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Session title',
                  hintText: 'e.g. Review network basics',
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a session title.'
                    : null,
              ),
              const SizedBox(height: AppSpacing.medium),
              OutlinedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.calendar_today_outlined),
                label: Text(_formatDate(_date)),
              ),
              const SizedBox(height: AppSpacing.small),
              OutlinedButton.icon(
                onPressed: _pickStartTime,
                icon: const Icon(Icons.schedule_outlined),
                label: Text(
                  _formatTime(context, _dateWithTime(_date, _startTime)),
                ),
              ),
              const SizedBox(height: AppSpacing.small),
              DropdownButtonFormField<int>(
                initialValue: _durationMinutes,
                decoration: const InputDecoration(labelText: 'Duration'),
                items: const [30, 45, 60, 90, 120]
                    .map(
                      (minutes) => DropdownMenuItem(
                        value: minutes,
                        child: Text('$minutes minutes'),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _durationMinutes = value);
                  }
                },
              ),
              const SizedBox(height: AppSpacing.small),
              if (_topicsError != null)
                Text('Unable to load roadmap topics: $_topicsError')
              else if (_isLoadingTopics)
                const LinearProgressIndicator(),
              DropdownButtonFormField<String>(
                initialValue: _topicId ?? '',
                decoration: const InputDecoration(
                  labelText: 'Related topic (optional)',
                ),
                items: [
                  const DropdownMenuItem(value: '', child: Text('No topic')),
                  for (final topic in _topics)
                    DropdownMenuItem(
                      value: topic.id,
                      child: Text(topic.title, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: _isLoadingTopics || _topicsError != null
                    ? null
                    : (value) {
                        setState(
                          () => _topicId = value == null || value.isEmpty
                              ? null
                              : value,
                        );
                      },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _save,
          child: Text(
            widget.session == null ? 'Create session' : 'Save changes',
          ),
        ),
      ],
    );
  }
}

String? _topicTitle(String? topicId) {
  if (topicId == null) return null;
  return topicTitleForId(topicId) ?? topicId;
}

DateTime _dateWithTime(DateTime date, TimeOfDay time) =>
    DateTime(date.year, date.month, date.day, time.hour, time.minute);

String _formatDate(DateTime date) =>
    '${_monthName(date.month)} ${date.day}, ${date.year}';

String _formatTime(BuildContext context, DateTime dateTime) =>
    MaterialLocalizations.of(
      context,
    ).formatTimeOfDay(TimeOfDay.fromDateTime(dateTime));

String _monthName(int month) => const [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
][month - 1];
