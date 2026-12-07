import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/services/user_prefs.dart';
import '../../core/utils/app_spacing.dart';
import '../../shared/widgets/main_navigation_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _careerPaths = [
    _CareerPathOption(
      title: 'Cybersecurity Fundamentals',
      description:
          'Perfect for complete beginners. Learn core security concepts, '
          'threats, and basic defensive practices.',
      icon: Icons.shield_outlined,
    ),
    _CareerPathOption(
      title: 'Networking Fundamentals',
      description:
          'Understand networks, protocols, and the foundations of secure '
          'communication.',
      icon: Icons.hub_outlined,
    ),
    _CareerPathOption(
      title: 'Penetration Testing',
      description:
          'Learn ethical testing methods for identifying and validating '
          'security weaknesses.',
      icon: Icons.bug_report_outlined,
    ),
    _CareerPathOption(
      title: 'SOC Analyst / Blue Team',
      description:
          'Build defensive skills for monitoring, investigating, and '
          'responding to security incidents.',
      icon: Icons.radar_rounded,
    ),
    _CareerPathOption(
      title: 'Web Application Security',
      description:
          'Explore common web risks and learn how to assess and protect '
          'web applications.',
      icon: Icons.language_rounded,
    ),
    _CareerPathOption(
      title: 'Linux and System Administration',
      description:
          'Develop Linux command-line and system management skills used in '
          'cybersecurity work.',
      icon: Icons.terminal_rounded,
    ),
  ];

  static const _experienceLevels = [
    _ExperienceOption(
      title: 'Complete Beginner',
      description:
          'I am new to cybersecurity and want to start with the basics.',
      icon: Icons.flag_outlined,
    ),
    _ExperienceOption(
      title: 'Some Knowledge',
      description: 'I know a little and want to build a stronger foundation.',
      icon: Icons.auto_graph_rounded,
    ),
    _ExperienceOption(
      title: 'Intermediate',
      description: 'I have some experience and want to strengthen my skills.',
      icon: Icons.trending_up_rounded,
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
      _showSelectionHint('Choose a starting path to continue.');
      return;
    }
    if (_currentStep == 3 && _selectedExperienceLevel == null) {
      _showSelectionHint('Choose your current level to continue.');
      return;
    }

    if (_currentStep == 3) {
      setState(() => _isSaving = true);

      try {
        await UserPrefs.saveOnboarding(
          name: _nameController.text,
          career: _selectedCareerPath!,
          level: _selectedExperienceLevel!,
        );
      } on ArgumentError catch (error) {
        _handleSaveError(error);
        return;
      } on StateError catch (error) {
        _handleSaveError(error);
        return;
      } on Exception catch (error) {
        _handleSaveError(error);
        return;
      }

      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const MainNavigationShell()),
        (route) => false,
      );
      return;
    }

    setState(() => _currentStep++);
  }

  void _goBack() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  void _showSelectionHint(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _handleSaveError(Object error) {
    if (!mounted) return;
    setState(() => _isSaving = false);
    _showSelectionHint('Unable to save your onboarding details: $error');
  }

  @override
  Widget build(BuildContext context) {
    final isWelcome = _currentStep == 0;

    return Scaffold(
      appBar: isWelcome
          ? null
          : AppBar(
              leading: IconButton(
                onPressed: _goBack,
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              title: const Text('Get started'),
            ),
      body: SafeArea(
        top: isWelcome,
        child: Column(
          children: [
            if (!isWelcome) _StepProgress(currentStep: _currentStep),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: KeyedSubtree(
                  key: ValueKey(_currentStep),
                  child: _buildCurrentStep(context),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.medium,
            AppSpacing.small,
            AppSpacing.medium,
            AppSpacing.medium,
          ),
          child: SizedBox(
            height: 52,
            child: FilledButton(
              onPressed: _isSaving ? null : _continue,
              child: _isSaving
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(isWelcome ? 'Get Started' : 'Continue'),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentStep(BuildContext context) {
    switch (_currentStep) {
      case 0:
        return const _WelcomeStep();
      case 1:
        return _NameStep(formKey: _nameFormKey, controller: _nameController);
      case 2:
        return _CareerPathStep(
          options: _careerPaths,
          selectedPath: _selectedCareerPath,
          onSelected: (path) => setState(() => _selectedCareerPath = path),
        );
      case 3:
        return _ExperienceLevelStep(
          options: _experienceLevels,
          selectedLevel: _selectedExperienceLevel,
          onSelected: (level) =>
              setState(() => _selectedExperienceLevel = level),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}

class _StepProgress extends StatelessWidget {
  const _StepProgress({required this.currentStep});

  final int currentStep;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.medium,
        AppSpacing.small,
        AppSpacing.medium,
        0,
      ),
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: currentStep / 3,
                minHeight: 4,
                backgroundColor: AppColors.card,
                valueColor: const AlwaysStoppedAnimation(AppColors.primary),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.small),
          Text(
            '$currentStep of 3',
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _WelcomeStep extends StatelessWidget {
  const _WelcomeStep();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.large),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.22),
              ),
            ),
            child: const Icon(
              Icons.shield_moon_outlined,
              size: 42,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.large),
          Text(
            'CyberPath',
            textAlign: TextAlign.center,
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          Text(
            'Know What to Learn.\nKnow Where to Go Next.',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
              height: 1.35,
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          Text(
            'Build your cybersecurity knowledge one clear step at a time. '
            'Follow a beginner-friendly path, track what you learn, and '
            'always know what comes next.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _NameStep extends StatelessWidget {
  const _NameStep({required this.formKey, required this.controller});

  final GlobalKey<FormState> formKey;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _StepHeading(
            title: 'What should we call you?',
            subtitle: 'A name helps us make your learning space feel personal.',
          ),
          const SizedBox(height: AppSpacing.large),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.medium),
              child: Form(
                key: formKey,
                child: TextFormField(
                  controller: controller,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    labelText: 'Your name',
                    hintText: 'e.g. Alex',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your name.';
                    }
                    return null;
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          Text(
            'You can change this later.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _CareerPathStep extends StatelessWidget {
  const _CareerPathStep({
    required this.options,
    required this.selectedPath,
    required this.onSelected,
  });

  final List<_CareerPathOption> options;
  final String? selectedPath;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _StepHeading(
            title: 'Choose your starting path',
            subtitle:
                'Start with the path that best matches where you are today.',
          ),
          const SizedBox(height: AppSpacing.large),
          for (final option in options) ...[
            _SelectableCard(
              selected: selectedPath == option.title,
              onTap: () => onSelected(option.title),
              icon: option.icon,
              title: option.title,
              description: option.description,
            ),
            const SizedBox(height: AppSpacing.small),
          ],
        ],
      ),
    );
  }
}

class _ExperienceLevelStep extends StatelessWidget {
  const _ExperienceLevelStep({
    required this.options,
    required this.selectedLevel,
    required this.onSelected,
  });

  final List<_ExperienceOption> options;
  final String? selectedLevel;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _StepHeading(
            title: "What's your current level?",
            subtitle: 'This helps us set a comfortable starting pace.',
          ),
          const SizedBox(height: AppSpacing.large),
          for (final option in options) ...[
            _SelectableCard(
              selected: selectedLevel == option.title,
              onTap: () => onSelected(option.title),
              icon: option.icon,
              title: option.title,
              description: option.description,
            ),
            const SizedBox(height: AppSpacing.small),
          ],
        ],
      ),
    );
  }
}

class _StepHeading extends StatelessWidget {
  const _StepHeading({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.small),
        Text(
          subtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _SelectableCard extends StatelessWidget {
  const _SelectableCard({
    required this.selected,
    required this.onTap,
    required this.icon,
    required this.title,
    required this.description,
  });

  final bool selected;
  final VoidCallback onTap;
  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: selected ? AppColors.primary : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: AppColors.primary),
              ),
              const SizedBox(width: AppSpacing.medium),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (selected)
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CareerPathOption {
  const _CareerPathOption({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}

class _ExperienceOption {
  const _ExperienceOption({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}
