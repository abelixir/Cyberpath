import 'package:flutter/material.dart';

import '../../core/data/roadmap_catalog.dart';
import '../../core/services/user_prefs.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_spacing.dart';
import '../../shared/widgets/main_navigation_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.onThemeChanged});

  final ValueChanged<AppThemeMode>? onThemeChanged;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _careerPaths = [
    _Option(
      'Cybersecurity Fundamentals',
      'Perfect for complete beginners. Learn core security concepts, threats, and basic defensive practices.',
      Icons.shield_outlined,
    ),
    _Option(
      'Networking Fundamentals',
      'Understand networks, protocols, and the foundations of secure communication.',
      Icons.hub_outlined,
    ),
    _Option(
      'Penetration Testing',
      'Learn ethical testing methods for identifying and validating security weaknesses.',
      Icons.bug_report_outlined,
    ),
    _Option(
      'SOC Analyst / Blue Team',
      'Build defensive skills for monitoring, investigating, and responding to security incidents.',
      Icons.radar_rounded,
    ),
    _Option(
      'Web Application Security',
      'Explore common web risks and learn how to assess and protect web applications.',
      Icons.language_rounded,
    ),
    _Option(
      'Linux and System Administration',
      'Develop Linux command-line and system management skills used in cybersecurity work.',
      Icons.terminal_rounded,
    ),
  ];

  static const _experienceLevels = [
    _Option(
      'Complete Beginner',
      'I am new to cybersecurity and want to start with the basics.',
      Icons.flag_outlined,
    ),
    _Option(
      'Some Knowledge',
      'I know a little and want to build a stronger foundation.',
      Icons.auto_graph_rounded,
    ),
    _Option(
      'Intermediate',
      'I have some experience and want to strengthen my skills.',
      Icons.trending_up_rounded,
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
              leading: IconButton(
                onPressed: () => setState(() => _currentStep--),
                icon: const Icon(Icons.arrow_back_rounded),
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
    final title = theme.textTheme.headlineSmall?.copyWith(
      fontWeight: FontWeight.w700,
    );
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    switch (_currentStep) {
      case 0:
        return Column(
          children: [
            const SizedBox(height: 56),
            Icon(
              Icons.shield_moon_outlined,
              size: 72,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: AppSpacing.large),
            Text('CyberPath', style: theme.textTheme.displaySmall),
            const SizedBox(height: AppSpacing.medium),
            Text(
              'Know What to Learn.\nKnow Where to Go Next.',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Text(
              'Build your cybersecurity knowledge one clear step at a time. '
              'Follow a beginner-friendly path, track what you learn, and '
              'always know what comes next.',
              textAlign: TextAlign.center,
              style: muted,
            ),
          ],
        );
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('What should we call you?', style: title),
            const SizedBox(height: AppSpacing.large),
            Form(
              key: _nameFormKey,
              child: TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Your name',
                  hintText: 'e.g. Alex',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Please enter your name.'
                    : null,
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Text('You can change this later.', style: muted),
          ],
        );
      case 2:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Choose your starting path', style: title),
            const SizedBox(height: AppSpacing.large),
            for (final option in _careerPaths)
              _optionCard(
                option,
                selected: _selectedCareerPath == option.title,
                comingSoon: comingSoonCareers.contains(option.title),
                onTap: () => setState(() => _selectedCareerPath = option.title),
              ),
          ],
        );
      default:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("What's your current level?", style: title),
            const SizedBox(height: AppSpacing.large),
            for (final option in _experienceLevels)
              _optionCard(
                option,
                selected: _selectedExperienceLevel == option.title,
                onTap: () =>
                    setState(() => _selectedExperienceLevel = option.title),
              ),
          ],
        );
    }
  }

  Widget _optionCard(
    _Option option, {
    required bool selected,
    required VoidCallback onTap,
    bool comingSoon = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.small),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: selected ? colorScheme.primary : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: ListTile(
        enabled: !comingSoon,
        onTap: onTap,
        contentPadding: const EdgeInsets.all(AppSpacing.medium),
        leading: Icon(option.icon),
        title: Text(
          comingSoon ? '${option.title} (Coming soon)' : option.title,
        ),
        subtitle: Text(option.description),
        trailing: selected
            ? Icon(Icons.check_circle_rounded, color: colorScheme.primary)
            : null,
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
