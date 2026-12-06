import 'package:flutter/material.dart';

import 'core/services/user_prefs.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'shared/widgets/main_navigation_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CyberPathApp());
}

class CyberPathApp extends StatelessWidget {
  const CyberPathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CyberPath',
      theme: AppTheme.dark,
      debugShowCheckedModeBanner: false,
      home: const _AppStart(),
    );
  }
}

class _AppStart extends StatelessWidget {
  const _AppStart();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: UserPrefs.isOnboardingDone(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final isDone = snapshot.data ?? false;
        return isDone
            ? const MainNavigationShell()
            : const OnboardingScreen();
      },
    );
  }
}