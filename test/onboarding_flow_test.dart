import 'package:flutter_test/flutter_test.dart';
import 'package:hamro_deals/app.dart';
import 'package:hamro_deals/pages/dashboard_page.dart';
import 'package:hamro_deals/pages/login_page.dart';
import 'package:hamro_deals/pages/sign_up_page.dart';
import 'package:hamro_deals/pages/welcome_page.dart';
import 'package:hamro_deals/utils/onboarding_flow.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets(
    'first launch completes onboarding and later launches show welcome',
    (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();

      expect(find.text('1 of 2'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Give your stuff\na second home.'), findsOneWidget);

      await tester.tap(find.text('Back'));
      await tester.pumpAndSettle();
      expect(find.text('Discover deals\nnear you.'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.byType(WelcomePage), findsOneWidget);
      expect(await hasCompletedOnboarding(), isTrue);

      await tester.pumpWidget(const MyApp());
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.byType(WelcomePage), findsOneWidget);
      expect(find.text('1 of 2'), findsNothing);
    },
  );

  testWidgets('skip opens welcome with sign-up, login, and guest choices', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(await hasCompletedOnboarding(), isTrue);

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.byType(SignUpPage), findsOneWidget);

    await tester.tap(find.text('Back to marketplace'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Sign in'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);

    await tester.tap(find.text('Back to marketplace'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Browse as a guest'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Browse as a guest'));
    await tester.pumpAndSettle();
    expect(find.byType(DashboardPage), findsOneWidget);
  });
}
