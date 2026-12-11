import 'package:flutter/material.dart';

import 'core/services/user_prefs.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'shared/widgets/main_navigation_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CyberPathApp());
}

class CyberPathApp extends StatefulWidget {
  const CyberPathApp({super.key});

  @override
  State<CyberPathApp> createState() => _CyberPathAppState();
}

class _CyberPathAppState extends State<CyberPathApp> {
  AppThemeMode _themeMode = AppThemeMode.blue;

  @override
  void initState() {
    super.initState();
    UserPrefs.getThemeMode().then((mode) {
      if (mounted) setState(() => _themeMode = mode);
    });
  }

  void _applyTheme(AppThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CyberPath',
      theme: AppTheme.forMode(_themeMode),
      debugShowCheckedModeBanner: false,
      home: _AppStart(onThemeChanged: _applyTheme),
    );
  }
}

class _AppStart extends StatefulWidget {
  const _AppStart({required this.onThemeChanged});

  final ValueChanged<AppThemeMode> onThemeChanged;

  @override
  State<_AppStart> createState() => _AppStartState();
}

class _AppStartState extends State<_AppStart> {
  late final Future<bool> _onboardingDone = UserPrefs.isOnboardingDone();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _onboardingDone,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Unable to load your saved onboarding status: '
                  '${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }

        return snapshot.data == true
            ? MainNavigationShell(onThemeChanged: widget.onThemeChanged)
            : OnboardingScreen(onThemeChanged: widget.onThemeChanged);
      },
    );
  }
}
