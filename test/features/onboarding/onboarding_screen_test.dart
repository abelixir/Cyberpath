import 'package:cyberpath/core/services/user_prefs.dart';
import 'package:cyberpath/features/onboarding/onboarding_screen.dart';
import 'package:cyberpath/shared/widgets/main_navigation_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('keeps the onboarding steps and saves the selected path', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
    await tester.pumpAndSettle();

    expect(
      find.text('Know What to Learn.\nKnow Where to Go Next.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('STEP 1 OF 3'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'Alex');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('STEP 2 OF 3'), findsOneWidget);
    await tester.tap(find.text('Networking Fundamentals'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('STEP 3 OF 3'), findsOneWidget);
    await tester.tap(find.text('Some Knowledge'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.byType(MainNavigationShell), findsOneWidget);
    expect(await UserPrefs.getName(), 'Alex');
    expect(await UserPrefs.getCareer(), 'Networking Fundamentals');
    expect(await UserPrefs.getLevel(), 'Some Knowledge');
  });
}
