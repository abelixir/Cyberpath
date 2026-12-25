import 'package:cyberpath/core/data/cybersecurity_fundamentals_roadmap.dart';
import 'package:cyberpath/core/theme/app_theme.dart';
import 'package:cyberpath/features/home/home_screen.dart';
import 'package:cyberpath/features/onboarding/onboarding_screen.dart';
import 'package:cyberpath/features/profile/profile_screen.dart';
import 'package:cyberpath/features/progress/progress_screen.dart';
import 'package:cyberpath/features/roadmap/quiz_screen.dart';
import 'package:cyberpath/features/roadmap/roadmap_screen.dart';
import 'package:cyberpath/features/roadmap/topic_details_screen.dart';
import 'package:cyberpath/features/schedule/schedule_screen.dart';
import 'package:cyberpath/features/settings/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('main screens fit at 1.5x text scale in every theme', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final topic = cybersecurityFundamentalsRoadmap.stages.first.topics.first;
    final screens = <(String, Widget Function())>[
      ('Onboarding', () => const OnboardingScreen()),
      ('Home', () => const HomeScreen()),
      ('Roadmap', () => const RoadmapScreen()),
      ('Schedule', () => const ScheduleScreen()),
      ('Progress', () => const ProgressScreen()),
      ('Profile', () => const ProfileScreen()),
      ('Quiz', () => const QuizScreen(topicId: 'what_is_cybersecurity')),
      ('Settings', () => const SettingsScreen()),
      ('Topic', () => TopicDetailsScreen(topic: topic)),
    ];

    for (final mode in AppThemeMode.values) {
      for (final (name, createScreen) in screens) {
        SharedPreferences.setMockInitialValues({});
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.forMode(mode),
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(1.5)),
              child: child!,
            ),
            home: createScreen(),
          ),
        );
        await tester.pumpAndSettle();
        final exception = tester.takeException();
        expect(
          exception,
          isNull,
          reason:
              '$name overflows or throws in ${mode.name} theme at 1.5x: '
              '$exception',
        );
      }
    }
  });

  test('text and primary color contrast meets WCAG AA in every theme', () {
    for (final mode in AppThemeMode.values) {
      final colors = AppTheme.forMode(mode).colorScheme;
      expect(
        _contrastRatio(colors.onSurface, colors.surface),
        greaterThanOrEqualTo(4.5),
        reason: '${mode.name}: onSurface on surface',
      );
      expect(
        _contrastRatio(colors.onSurfaceVariant, colors.surface),
        greaterThanOrEqualTo(4.5),
        reason: '${mode.name}: onSurfaceVariant on surface',
      );
      expect(
        _contrastRatio(colors.onPrimary, colors.primary),
        greaterThanOrEqualTo(4.5),
        reason: '${mode.name}: onPrimary on primary',
      );
    }
  });
}

double _contrastRatio(Color first, Color second) {
  final firstLuminance = first.computeLuminance();
  final secondLuminance = second.computeLuminance();
  final lighter = firstLuminance > secondLuminance
      ? firstLuminance
      : secondLuminance;
  final darker = firstLuminance > secondLuminance
      ? secondLuminance
      : firstLuminance;
  return (lighter + 0.05) / (darker + 0.05);
}
