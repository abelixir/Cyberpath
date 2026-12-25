import 'package:cyberpath/core/services/progress_service.dart';
import 'package:cyberpath/core/data/cybersecurity_fundamentals_roadmap.dart';
import 'package:cyberpath/features/home/home_screen.dart';
import 'package:cyberpath/shared/widgets/app_ui_components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('shows an encouraging empty progress state for a new learner', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.byType(EmptyState), findsOneWidget);
    expect(find.text('Your first milestone starts here'), findsOneWidget);
  });

  testWidgets('progress and continue learning use the selected roadmap', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'user_career': 'Networking Fundamentals',
      'topic_status_net_intro_computer_networks': ProgressService.completed,
      'topic_status_what_is_cybersecurity': ProgressService.completed,
    });

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Network Components'), findsOneWidget);
    expect(find.text('Continue Learning'), findsOneWidget);
    expect(find.textContaining('1 of '), findsOneWidget);
    expect(find.text('What Is Cybersecurity?'), findsNothing);

    await tester.tap(find.text('Continue Learning'));
    await tester.pumpAndSettle();

    expect(find.text('About'), findsOneWidget);
    expect(find.text('Network Components'), findsWidgets);
  });

  testWidgets('shows the recommended topic for a new intermediate user', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'user_career': 'SOC Analyst / Blue Team',
      'user_level': 'Intermediate',
    });

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Incident Response'), findsWidgets);
    expect(find.text('Recommended start for your level'), findsOneWidget);
  });

  testWidgets('celebrates completion of the entire roadmap', (tester) async {
    SharedPreferences.setMockInitialValues({
      for (final topic in cybersecurityFundamentalsRoadmap.stages.expand(
        (stage) => stage.topics,
      ))
        'topic_status_${topic.id}': ProgressService.completed,
    });

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text('ROADMAP COMPLETE'), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);
    expect(find.text('You have completed every topic.'), findsNothing);
  });
}
