import 'package:cyberpath/core/services/progress_service.dart';
import 'package:cyberpath/shared/widgets/main_navigation_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({
      'user_name': 'Ada Lovelace',
      'user_career': 'Networking Fundamentals',
    });
  });

  testWidgets('drawer shows profile and navigates to selected pages', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: MainNavigationShell()));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsNothing);
    await tester.tap(find.byTooltip('Open navigation menu').first);
    await tester.pumpAndSettle();

    expect(find.text('Ada Lovelace'), findsOneWidget);
    expect(find.text('Networking Fundamentals'), findsWidgets);
    for (final page in [
      'Home',
      'Roadmap',
      'Schedule',
      'Progress',
      'Profile',
      'Settings',
    ]) {
      expect(find.text(page), findsWidgets);
    }

    await tester.tap(find.text('Roadmap').last);
    await tester.pumpAndSettle();
    expect(find.text('Networking Basics'), findsOneWidget);
    expect(find.byType(Drawer), findsNothing);

    await tester.tap(find.byTooltip('Open navigation menu').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();
    expect(find.text('Continue Learning'), findsOneWidget);
  });

  testWidgets('reselecting a page reloads its data', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: MainNavigationShell()));
    await tester.pumpAndSettle();

    await SharedPreferences.getInstance().then((prefs) async {
      await prefs.setString('user_career', 'Networking Fundamentals');
      await prefs.setString(
        'topic_status_net_intro_computer_networks',
        ProgressService.completed,
      );
    });

    await tester.tap(find.byTooltip('Open navigation menu').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Roadmap').last);
    await tester.pumpAndSettle();

    expect(find.text('Networking Fundamentals'), findsOneWidget);
    expect(find.text('Networking Basics'), findsOneWidget);
    expect(find.text('1/4 topics'), findsOneWidget);
  });

  testWidgets('back closes the drawer, then returns to Home', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: MainNavigationShell()));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open navigation menu').first);
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(Drawer), findsNothing);
    expect(find.text('Continue Learning'), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Schedule').last);
    await tester.pumpAndSettle();
    expect(find.text('Upcoming sessions'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Continue Learning'), findsOneWidget);
  });
}
