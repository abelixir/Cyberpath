import 'package:flutter/material.dart';

import '../../core/data/career_paths.dart';
import '../../core/services/user_prefs.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_spacing.dart';
import '../../shared/widgets/app_ui_components.dart';
import '../../shared/widgets/main_navigation_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.onThemeChanged});

  final ValueChanged<AppThemeMode>? onThemeChanged;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _experienceLevels = [
    _Option(
      'Complete Beginner',
      'I am new to cybersecurity and want to start with the basics.',
      Icons.flag_outlined,
    ),
    _Option(
      'Some Knowledge',
      'I know a little and want to build a stronger foundation.',
      Icons.insights_outlined,
    ),
    _Option(
      'Intermediate',
      'I have some experience and want to strengthen my skills.',
      Icons.show_chart_outlined,
    ),
  ];

  final _nameController = TextEditingController();
  final _nameFormKey = GlobalKey<FormState>();
  int _currentStep = 0;
  String? _selectedCareerPath;
  String? _selectedExperienceLevel;
  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (_currentStep == 1 &&
        !(_nameFormKey.currentState?.validate() ?? false)) {
      return;
    }
    if (_currentStep == 2 && _selectedCareerPath == null) {
      _showMessage('Choose a starting path to continue.');
      return;
    }
    if (_currentStep == 3 && _selectedExperienceLevel == null) {
      _showMessage('Choose your current level to continue.');
      return;
    }

    if (_currentStep < 3) {
      setState(() => _currentStep++);
      return;
    }

    setState(() => _isSaving = true);
    try {
      await UserPrefs.saveOnboarding(
        name: _nameController.text,
        career: _selectedCareerPath!,
        level: _selectedExperienceLevel!,
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      _showMessage('Unable to save your onboarding details: $error');
      return;
    }

    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) =>
            MainNavigationShell(onThemeChanged: widget.onThemeChanged),
      ),
      (route) => false,
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final isWelcome = _currentStep == 0;

    return Scaffold(
      appBar: isWelcome
          ? null
          : AppBar(
              leading: AppIconButton(
                label: 'Back',
                onPressed: () => setState(() => _currentStep--),
                icon: Icons.arrow_back_outlined,
              ),
              title: const Text('Get started'),
            ),
      body: SafeArea(
        top: isWelcome,
        child: Column(
          children: [
            if (!isWelcome)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.medium,
                ),
                child: LinearProgressIndicator(
                  value: _currentStep / 3,
                  minHeight: 4,
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.surfaceContainerHighest,
                ),
              ),
            Expanded(
              child: SingleChildScrollView(
                key: ValueKey(_currentStep),
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: _buildStep(Theme.of(context)),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: SizedBox(
            height: 52,
            child: FilledButton(
              onPressed: _isSaving ? null : _continue,
              child: _isSaving
                  ? const CircularProgressIndicator(strokeWidth: 2)
                  : Text(isWelcome ? 'Get Started' : 'Continue'),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStep(ThemeData theme) {
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    switch (_currentStep) {
      case 0:
        return _buildWelcome(theme);
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _stepHeading(
              theme,
              step: 1,
              title: 'What should we call you?',
              description:
                  'We’ll use your name to make your learning experience feel '
                  'personal.',
            ),
            Form(
              key: _nameFormKey,
              child: TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Your name',
                  hintText: 'e.g. Alex',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Please enter your name.'
                    : null,
              ),
            ),
            const SizedBox(height: AppSpacing.small),
            Text('You can change this later.', style: muted),
          ],
        );
      case 2:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _stepHeading(
              theme,
              step: 2,
              title: 'Choose your starting path',
              description:
                  'Pick the area you’re most interested in exploring. You '
                  'can change paths later.',
            ),
            for (final option in careerPathOptions)
              _optionCard(
                title: option.name,
                description: option.description,
                icon: option.icon,
                selected: _selectedCareerPath == option.name,
                onTap: () => setState(() => _selectedCareerPath = option.name),
              ),
          ],
        );
      default:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _stepHeading(
              theme,
              step: 3,
              title: "What's your current level?",
              description:
                  'We’ll use this to recommend a comfortable place to begin.',
            ),
            for (final option in _experienceLevels)
              _optionCard(
                title: option.title,
                description: option.description,
                icon: option.icon,
                selected: _selectedExperienceLevel == option.title,
                onTap: () =>
                    setState(() => _selectedExperienceLevel = option.title),
              ),
          ],
        );
    }
  }

  Widget _buildWelcome(ThemeData theme) {
    final colors = theme.colorScheme;
    return Column(
      children: [
        const SizedBox(height: AppSpacing.large),
        Card(
          color: colors.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.large),
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  padding: const EdgeInsets.all(AppSpacing.small),
                  child: Image.asset(
                    'assets/brand/logo_mark.png',
                    semanticLabel: 'CyberPath shield and route logo',
                  ),
                ),
                const SizedBox(height: AppSpacing.large),
                Text(
                  'CyberPath',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: colors.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.large),
                Text(
                  'Know What to Learn.\nKnow Where to Go Next.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colors.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: AppSpacing.medium),
                Text(
                  'Build your cybersecurity knowledge one clear step at a '
                  'time. Follow a beginner-friendly path, track what you '
                  'learn, and always know what comes next.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onPrimaryContainer.withValues(alpha: 0.82),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _stepHeading(
    ThemeData theme, {
    required int step,
    required String title,
    required String description,
  }) {
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.large),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'STEP $step OF 3',
            style: theme.textTheme.labelMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          Text(
            title,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          Text(
            description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _optionCard({
    required String title,
    required String description,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.small),
      color: selected
          ? colorScheme.primary.withValues(alpha: 0.08)
          : colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? colorScheme.primary : colorScheme.outlineVariant,
          width: selected ? 1.5 : 1,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        selected: selected,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.small,
        ),
        leading: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, size: 22, color: colorScheme.primary),
        ),
        title: Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xsmall),
          child: Text(
            description,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        trailing: selected
            ? Icon(Icons.check_circle, color: colorScheme.primary, size: 20)
            : Icon(
                Icons.circle_outlined,
                color: colorScheme.onSurfaceVariant,
                size: 20,
              ),
      ),
    );
  }
}

class _Option {
  const _Option(this.title, this.description, this.icon);

  final String title;
  final String description;
  final IconData icon;
}
