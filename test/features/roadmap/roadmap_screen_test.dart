import 'package:cyberpath/core/services/progress_service.dart';
import 'package:cyberpath/features/roadmap/roadmap_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('shows the roadmap selected in onboarding', (tester) async {
    SharedPreferences.setMockInitialValues({
      'user_career': 'Networking Fundamentals',
      'topic_status_net_intro_computer_networks': ProgressService.completed,
    });

    await tester.pumpWidget(const MaterialApp(home: RoadmapScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Networking Fundamentals'), findsOneWidget);
    expect(find.text('Network Foundations and Models'), findsOneWidget);
    expect(find.text('Introduction to Cybersecurity'), findsNothing);
    expect(find.text('1/4 topics'), findsOneWidget);
    expect(find.text('Completed'), findsWidgets);
    expect(find.text('Not Started'), findsWidgets);
  });

  testWidgets('opens the recommended stage for an intermediate user', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'user_career': 'SOC Analyst / Blue Team',
      'user_level': 'Intermediate',
    });

    await tester.pumpWidget(const MaterialApp(home: RoadmapScreen()));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Phishing Investigation'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Recommended start'), findsOneWidget);
    expect(find.text('Incident Response'), findsWidgets);
  });
}
