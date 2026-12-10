import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/cybersecurity_fundamentals_roadmap.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/schedule_service.dart';
import '../../core/services/user_prefs.dart';
import '../../core/utils/app_spacing.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _settings = [
    _ProfileSetting(
      title: 'Edit Profile',
      subtitle: 'Update your display name',
      icon: Icons.person_outline_rounded,
    ),
    _ProfileSetting(
      title: 'Learning Preferences',
      subtitle: 'Manage your goals and learning path',
      icon: Icons.tune_rounded,
    ),
    _ProfileSetting(
      title: 'Notifications',
      subtitle: 'Choose which reminders you receive',
      icon: Icons.notifications_none_rounded,
    ),
    _ProfileSetting(
      title: 'Account Settings',
      subtitle: 'Security and account preferences',
      icon: Icons.manage_accounts_outlined,
    ),
  ];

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
    _loadProfileData();
  }

  Future<void> _loadProfileData({bool showLoading = false}) async {
    if (showLoading) {
      setState(() {
        _isLoading = true;
        _loadError = null;
      });
    }

    try {
      final name = await UserPrefs.getName();
      final career = await UserPrefs.getCareer();
      final level = await UserPrefs.getLevel();
      final statuses = await ProgressService.getAllStatuses();
      final sessions = await ScheduleService.getSessions();
      final progress = ProgressService.calculateRoadmapProgress(
        cybersecurityFundamentalsRoadmap,
        statuses,
      );
      if (!mounted) return;
      setState(() {
        _name = name;
        _career = career;
        _level = level;
        _progress = progress;
        _totalSessions = sessions.length;
        _completedSessions = sessions
            .where((session) => session.isCompleted)
            .length;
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

  Future<void> _editName() async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _EditNameDialog(initialName: _name),
    );
    if (name == null) return;

    try {
      await UserPrefs.saveName(name);
      if (!mounted) return;
      setState(() => _name = name.trim());
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Name updated.')));
    } on Exception catch (error) {
      if (!mounted) return;
      _showError('Unable to update your name: $error');
    }
  }

  Future<void> _resetProgress() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset topic progress?'),
        content: const Text(
          'This clears all saved topic statuses. Your profile and scheduled sessions will be kept.',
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
      if (!mounted) return;
      setState(() {
        _progress = ProgressService.calculateRoadmapProgress(
          cybersecurityFundamentalsRoadmap,
          const {},
        );
      });
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Topic progress has been reset.')),
        );
    } on Exception catch (error) {
      if (!mounted) return;
      _showError('Unable to reset topic progress: $error');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Unable to load your profile: $_loadError'),
                    const SizedBox(height: AppSpacing.medium),
                    OutlinedButton.icon(
                      onPressed: () => _loadProfileData(showLoading: true),
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            )
          : _buildProfile(theme),
    );
  }

  Widget _buildProfile(ThemeData theme) {
    final progress = _progress!;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.14),
                  child: Text(
                    _initialsFor(_name),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.medium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _name,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _level,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Edit name',
                  onPressed: _editName,
                  icon: const Icon(Icons.edit_outlined),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CURRENT CAREER',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.textSecondary,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: AppSpacing.small),
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(
                        Icons.security_rounded,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.medium),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _career,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Experience: $_level',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.medium),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: progress.completion,
                    minHeight: 6,
                    backgroundColor: AppColors.background,
                    valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                  ),
                ),
                const SizedBox(height: AppSpacing.small),
                Text(
                  '${progress.completionPercent}% roadmap progress · ${progress.completedTopics} of ${progress.totalTopics} topics completed',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.large),
        Text(
          'Learning statistics',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: AppSpacing.small,
          mainAxisSpacing: AppSpacing.small,
          childAspectRatio: 1.55,
          children: [
            _ProfileStatCard(
              icon: Icons.check_circle_outline_rounded,
              value: '${progress.completedTopics}',
              label: 'Completed topics',
            ),
            _ProfileStatCard(
              icon: Icons.play_circle_outline_rounded,
              value: '${progress.inProgressTopics}',
              label: 'In-progress topics',
            ),
            _ProfileStatCard(
              icon: Icons.event_note_outlined,
              value: '$_totalSessions',
              label: 'Study sessions',
            ),
            _ProfileStatCard(
              icon: Icons.task_alt_rounded,
              value: '$_completedSessions',
              label: 'Completed sessions',
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.large),
        Text(
          'Settings',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        Card(
          child: Column(
            children: [
              for (var index = 0; index < _settings.length; index++) ...[
                _SettingTile(
                  setting: _settings[index],
                  onTap: index == 0 ? _editName : null,
                ),
                if (index != _settings.length - 1)
                  const Divider(height: 1, indent: 56),
              ],
              const Divider(height: 1, indent: 56),
              ListTile(
                leading: Icon(
                  Icons.restart_alt_rounded,
                  color: theme.colorScheme.error,
                ),
                title: Text(
                  'Reset Progress',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  'Clear saved topic statuses',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                onTap: _resetProgress,
              ),
              const Divider(height: 1, indent: 56),
              ListTile(
                leading: Icon(
                  Icons.logout_rounded,
                  color: theme.colorScheme.error,
                ),
                title: Text(
                  'Logout',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
      ],
    );
  }
}

class _EditNameDialog extends StatefulWidget {
  const _EditNameDialog({required this.initialName});

  final String initialName;

  @override
  State<_EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<_EditNameDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit name'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Name'),
          validator: (value) =>
              value == null || value.trim().isEmpty ? 'Enter your name.' : null,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            Navigator.pop(context, _controller.text.trim());
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  const _ProfileStatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.small),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: AppColors.textSecondary),
            const SizedBox(height: 4),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

String _initialsFor(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'
      .toUpperCase();
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({required this.setting, this.onTap});

  final _ProfileSetting setting;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(setting.icon, color: AppColors.textSecondary),
      title: Text(
        setting.title,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        setting.subtitle,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textSecondary,
      ),
      onTap: onTap,
    );
  }
}

class _ProfileSetting {
  const _ProfileSetting({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;
}
