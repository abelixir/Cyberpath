import 'package:flutter/material.dart';

import '../../core/services/user_prefs.dart';
import '../../core/services/schedule_service.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_spacing.dart';
import '../../shared/widgets/app_ui_components.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, this.onMenuPressed, this.onThemeChanged});

  final VoidCallback? onMenuPressed;
  final ValueChanged<AppThemeMode>? onThemeChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  AppThemeMode _themeMode = AppThemeMode.blue;
  bool _isLoading = true;
  bool _remindersEnabled = true;
  bool _isSavingReminders = false;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    try {
      final mode = await UserPrefs.getThemeMode();
      final remindersEnabled = await UserPrefs.areRemindersEnabled();
      if (!mounted) return;
      setState(() {
        _themeMode = mode;
        _remindersEnabled = remindersEnabled;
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

  Future<void> _selectTheme(AppThemeMode mode) async {
    if (_themeMode == mode) return;
    setState(() => _themeMode = mode);
    widget.onThemeChanged?.call(mode);
    try {
      await UserPrefs.saveThemeMode(mode);
    } on Exception catch (error) {
      if (mounted) _showMessage('Unable to save your theme preference: $error');
    }
  }

  Future<void> _setRemindersEnabled(bool enabled) async {
    setState(() => _isSavingReminders = true);
    try {
      await UserPrefs.saveRemindersEnabled(enabled);
      if (!mounted) return;
      setState(() => _remindersEnabled = enabled);
      final synced = await ScheduleService.syncReminders();
      if (!synced && mounted) {
        _showMessage(
          enabled
              ? 'Reminders are on, but notifications are not available. '
                    'Check notification permission in system settings.'
              : 'Unable to cancel all study reminders.',
        );
      }
    } on Exception catch (error) {
      if (mounted) _showMessage('Unable to update reminders: $error');
    } finally {
      if (mounted) setState(() => _isSavingReminders = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: AppMenuButton(onPressed: widget.onMenuPressed),
        title: const Text('Settings'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: Text('Unable to load settings: $_loadError'),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.medium),
              children: [
                Text(
                  'Make CyberPath yours',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xsmall),
                Text(
                  'Choose how the app looks and when it reminds you to study.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.large),
                const SectionHeader(title: 'Appearance'),
                const SizedBox(height: AppSpacing.medium),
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
                        child: Text(
                          'Choose a color theme for CyberPath.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      RadioGroup<AppThemeMode>(
                        groupValue: _themeMode,
                        onChanged: (mode) {
                          if (mode != null) _selectTheme(mode);
                        },
                        child: Column(
                          children: [
                            for (final mode in AppThemeMode.values)
                              RadioListTile<AppThemeMode>(
                                value: mode,
                                selected: _themeMode == mode,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.medium,
                                ),
                                title: Text(_themeLabel(mode)),
                                subtitle: Text(_themeDescription(mode)),
                                secondary: _ThemeSwatch(mode: mode),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.large),
                const SectionHeader(title: 'Study reminders'),
                const SizedBox(height: AppSpacing.medium),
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
                        child: Text(
                          'Get a notification when a study session begins.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      SwitchListTile(
                        value: _remindersEnabled,
                        onChanged: _isSavingReminders
                            ? null
                            : _setRemindersEnabled,
                        title: const Text('Study reminders'),
                        subtitle: Text(
                          _remindersEnabled ? 'On' : 'Off',
                          style: TextStyle(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

String _themeLabel(AppThemeMode mode) => switch (mode) {
  AppThemeMode.light => 'Light',
  AppThemeMode.dark => 'Dark',
  AppThemeMode.blue => 'Blue',
};

String _themeDescription(AppThemeMode mode) => switch (mode) {
  AppThemeMode.light => 'Warm, light surfaces',
  AppThemeMode.dark => 'Calm charcoal palette',
  AppThemeMode.blue => 'Deep navy with cool accents',
};

class _ThemeSwatch extends StatelessWidget {
  const _ThemeSwatch({required this.mode});

  final AppThemeMode mode;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.forMode(mode);
    final background = theme.scaffoldBackgroundColor;
    final accent = theme.colorScheme.primary;
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
      ),
    );
  }
}
