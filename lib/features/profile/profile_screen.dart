import 'package:flutter/material.dart';

import '../../core/data/career_paths.dart';
import '../../core/data/roadmap_catalog.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/schedule_service.dart';
import '../../core/services/user_prefs.dart';
import '../../core/utils/app_spacing.dart';
import '../../shared/widgets/app_ui_components.dart';

const _levels = ['Complete Beginner', 'Some Knowledge', 'Intermediate'];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    this.refreshToken = 0,
    this.onMenuPressed,
    this.onCareerChanged,
  });

  final int refreshToken;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onCareerChanged;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _name = 'Learner';
  String _career = 'Cybersecurity Fundamentals';
  String _level = 'Complete Beginner';
  RoadmapProgress? _progress;
  int _totalSessions = 0;
  int _completedSessions = 0;
  bool _isLoading = true;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(ProfileScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshToken != widget.refreshToken) _load();
  }

  Future<void> _load() async {
    try {
      final name = await UserPrefs.getName();
      final career = await UserPrefs.getCareer();
      final level = await UserPrefs.getLevel();
      final statuses = await ProgressService.getAllStatuses();
      final sessions = await ScheduleService.getSessions();
      if (!mounted) return;
      setState(() {
        _name = name;
        _career = career;
        _level = level;
        _progress = ProgressService.calculateRoadmapProgress(
          roadmapForCareer(career),
          statuses,
        );
        _totalSessions = sessions.length;
        _completedSessions = sessions.where((s) => s.isCompleted).length;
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

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _editName() async {
    var value = _name;
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit name'),
        content: TextFormField(
          initialValue: _name,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Name'),
          onChanged: (text) => value = text,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, value.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (name == null || name.isEmpty) return;

    try {
      await UserPrefs.saveName(name);
      await _load();
      if (mounted) _showMessage('Name updated.');
    } on Exception catch (error) {
      if (mounted) _showMessage('Unable to update your name: $error');
    }
  }

  Future<void> _changeCareer() async {
    final career = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.7,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.medium),
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.small),
                child: Text(
                  'Choose your career path',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              for (final option in careerPathOptions)
                ListTile(
                  title: Text(option.name),
                  subtitle: Text(option.description),
                  trailing: option.name == _career
                      ? Icon(
                          Icons.check_circle,
                          color: Theme.of(context).colorScheme.primary,
                        )
                      : null,
                  onTap: () => Navigator.pop(context, option.name),
                ),
            ],
          ),
        ),
      ),
    );
    if (career == null || career == _career) return;

    try {
      await UserPrefs.saveCareer(career);
      await _load();
      if (!mounted) return;
      widget.onCareerChanged?.call();
      _showMessage('Career path changed to $career.');
    } on Exception catch (error) {
      if (mounted) _showMessage('Unable to change your career path: $error');
    }
  }

  Future<void> _editPreferences() async {
    final careers = [for (final option in careerPathOptions) option.name];
    var career = careers.contains(_career) ? _career : careers.first;
    var level = _levels.contains(_level) ? _level : _levels.first;

    DropdownButton<String> dropdown(
      String value,
      List<String> options,
      ValueChanged<String?> onChanged,
    ) {
      return DropdownButton<String>(
        value: value,
        isExpanded: true,
        items: [
          for (final option in options)
            DropdownMenuItem(value: option, child: Text(option)),
        ],
        onChanged: onChanged,
      );
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Learning preferences'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Career path'),
              dropdown(career, careers, (v) {
                setDialogState(() => career = v!);
              }),
              const SizedBox(height: AppSpacing.medium),
              const Text('Experience level'),
              dropdown(level, _levels, (v) {
                setDialogState(() => level = v!);
              }),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (confirmed != true) return;

    try {
      final careerChanged = career != _career;
      await UserPrefs.saveOnboarding(name: _name, career: career, level: level);
      await _load();
      if (mounted) {
        if (careerChanged) widget.onCareerChanged?.call();
        _showMessage(
          careerChanged ? 'Career path updated.' : 'Preferences updated.',
        );
      }
    } on Exception catch (error) {
      if (mounted) _showMessage('Unable to save preferences: $error');
    }
  }

  Future<void> _resetProgress() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset progress?'),
        content: const Text(
          'This deletes all topic statuses and topic notes. Your profile and scheduled sessions will be kept.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reset progress'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await ProgressService.clearAllStatuses();
      await _load();
      if (mounted) _showMessage('Progress and notes have been reset.');
    } on Exception catch (error) {
      if (mounted) _showMessage('Unable to reset progress: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: AppMenuButton(onPressed: widget.onMenuPressed),
        title: const Text('Profile'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? Center(child: Text('Unable to load your profile: $_loadError'))
          : _buildProfile(Theme.of(context)),
    );
  }

  Widget _buildProfile(ThemeData theme) {
    final progress = _progress!;
    final heading = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      children: [
        Card(
          color: theme.colorScheme.primaryContainer,
          child: ListTile(
            contentPadding: const EdgeInsets.all(AppSpacing.medium),
            leading: CircleAvatar(
              radius: 28,
              backgroundColor: theme.colorScheme.primary,
              child: Text(
                _initialsFor(_name),
                style: TextStyle(
                  color: theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            title: Text(
              _name,
              style: heading?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
              ),
            ),
            subtitle: Text(
              _level,
              style: muted?.copyWith(
                color: theme.colorScheme.onPrimaryContainer.withValues(
                  alpha: 0.8,
                ),
              ),
            ),
            trailing: AppIconButton(
              label: 'Edit name',
              onPressed: _editName,
              icon: Icons.edit_outlined,
              color: theme.colorScheme.onPrimaryContainer,
              size: 20,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        const SectionHeader(title: 'Learning path'),
        const SizedBox(height: AppSpacing.small),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_career, style: heading),
                const SizedBox(height: AppSpacing.small),
                OutlinedButton.icon(
                  onPressed: _changeCareer,
                  icon: const Icon(Icons.swap_horiz),
                  label: const Text('Change career path'),
                ),
                const SizedBox(height: AppSpacing.medium),
                ProgressCardHeader(
                  completion: progress.completion,
                  completedTopics: progress.completedTopics,
                  totalTopics: progress.totalTopics,
                  title: 'Roadmap progress',
                  subtitle:
                      '${progress.completionPercent}% roadmap progress · '
                      '${progress.completedTopics} of ${progress.totalTopics} '
                      'topics completed',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.large),
        const SectionHeader(title: 'Learning statistics'),
        const SizedBox(height: AppSpacing.small),
        LayoutBuilder(
          builder: (context, constraints) => Wrap(
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: [
              for (final stat in [
                (
                  Icons.check_circle,
                  '${progress.completedTopics}',
                  'Completed topics',
                ),
                (
                  Icons.timelapse_outlined,
                  '${progress.inProgressTopics}',
                  'In-progress topics',
                ),
                (
                  Icons.calendar_month_outlined,
                  '$_totalSessions',
                  'Study sessions',
                ),
                (
                  Icons.event_available_outlined,
                  '$_completedSessions',
                  'Completed sessions',
                ),
              ])
                SizedBox(
                  width: (constraints.maxWidth - AppSpacing.small) / 2,
                  child: StatCard(
                    icon: stat.$1,
                    value: stat.$2,
                    label: stat.$3,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.large),
        const SectionHeader(title: 'Settings'),
        const SizedBox(height: AppSpacing.medium),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const AppListIcon(
                  icon: Icons.person_outline,
                  size: 36,
                  iconSize: 20,
                ),
                title: const Text('Edit Profile'),
                subtitle: Text('Update your display name', style: muted),
                onTap: _editName,
              ),
              ListTile(
                leading: const AppListIcon(
                  icon: Icons.tune_outlined,
                  size: 36,
                  iconSize: 20,
                ),
                title: const Text('Learning Preferences'),
                subtitle: Text('Change career path and level', style: muted),
                onTap: _editPreferences,
              ),
              ListTile(
                leading: Icon(
                  Icons.restart_alt_outlined,
                  color: theme.colorScheme.error,
                  size: 20,
                ),
                title: Text(
                  'Reset Progress',
                  style: TextStyle(color: theme.colorScheme.error),
                ),
                subtitle: Text('Delete topic statuses and notes', style: muted),
                onTap: _resetProgress,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

String _initialsFor(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'
      .toUpperCase();
}
