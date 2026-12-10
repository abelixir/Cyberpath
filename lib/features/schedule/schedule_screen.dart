import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/cybersecurity_fundamentals_roadmap.dart';
import '../../core/data/roadmap_catalog.dart';
import '../../core/models/study_session.dart';
import '../../core/services/schedule_service.dart';
import '../../core/services/user_prefs.dart';
import '../../core/utils/app_spacing.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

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
      await ScheduleService.addSession(session);
      await _loadSessions();
    } on Exception catch (error) {
      _showError('Unable to create study session: $error');
    }
  }

  Future<void> _markCompleted(StudySession session) async {
    try {
      await ScheduleService.markCompleted(session.id);
      await _loadSessions();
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
      await ScheduleService.deleteSession(session.id);
      await _loadSessions();
    } on Exception catch (error) {
      _showError('Unable to delete study session: $error');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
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
      appBar: AppBar(title: const Text('Schedule')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isLoading || _loadError != null ? null : _createSession,
        icon: const Icon(Icons.add_rounded),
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
                      icon: const Icon(Icons.refresh_rounded),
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
          emptyMessage:
              'No upcoming sessions. Add one to plan your next study block.',
          onMarkCompleted: _markCompleted,
          onDelete: _deleteSession,
        ),
        const SizedBox(height: AppSpacing.large),
        _SessionSection(
          title: 'Past & completed',
          sessions: pastOrCompleted,
          emptyMessage: 'Past and completed sessions will appear here.',
          onMarkCompleted: _markCompleted,
          onDelete: _deleteSession,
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
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.calendar_month_rounded,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${_monthName(date.month)} ${date.year}',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your upcoming learning sessions',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.event_available_outlined,
              color: AppColors.textSecondary,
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
    required this.emptyMessage,
    required this.onMarkCompleted,
    required this.onDelete,
  });

  final String title;
  final List<StudySession> sessions;
  final String emptyMessage;
  final ValueChanged<StudySession> onMarkCompleted;
  final ValueChanged<StudySession> onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        if (sessions.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.medium),
              child: Text(
                emptyMessage,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          )
        else
          for (var index = 0; index < sessions.length; index++) ...[
            _SessionCard(
              session: sessions[index],
              onMarkCompleted: () => onMarkCompleted(sessions[index]),
              onDelete: () => onDelete(sessions[index]),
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
    required this.onMarkCompleted,
    required this.onDelete,
  });

  final StudySession session;
  final VoidCallback onMarkCompleted;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusColor = session.isCompleted
        ? AppColors.secondary
        : session.startTime.isBefore(DateTime.now())
        ? AppColors.textSecondary
        : AppColors.primary;
    final statusLabel = session.isCompleted
        ? 'Completed'
        : session.startTime.isBefore(DateTime.now())
        ? 'Past'
        : 'Upcoming';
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
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    statusLabel,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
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
                  icon: Icons.schedule_rounded,
                  label:
                      '${_formatTime(context, session.startTime)} – ${_formatTime(context, session.endTime)}',
                ),
                _SessionDetail(
                  icon: Icons.timelapse_rounded,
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
                  color: AppColors.textSecondary,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.small),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (!session.isCompleted)
                  TextButton.icon(
                    onPressed: onMarkCompleted,
                    icon: const Icon(Icons.check_rounded, size: 18),
                    label: const Text('Mark complete'),
                  ),
                IconButton(
                  tooltip: 'Delete session',
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline_rounded),
                  color: AppColors.textSecondary,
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
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: AppColors.textSecondary),
        const SizedBox(width: 6),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

class _CreateSessionDialog extends StatefulWidget {
  const _CreateSessionDialog();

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
    Navigator.of(context).pop(
      StudySession(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        topicId: _topicId,
        startTime: start,
        durationMinutes: _durationMinutes,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New study session'),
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
                icon: const Icon(Icons.schedule_rounded),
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
        FilledButton(onPressed: _save, child: const Text('Create session')),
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
