import 'package:hamro_deals/pages/onboarding_discover_page.dart';
import 'package:hamro_deals/pages/welcome_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hamro_deals/utils/onboarding_flow.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), _openInitialPage);
  }

  Future<void> _openInitialPage() async {
    if (!mounted) return;
    try {
      // await resetOnboardingPreference(); // Temporary: remove after testing
      final onboardingComplete = await hasCompletedOnboarding();
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => onboardingComplete
              ? const WelcomePage()
              : const OnboardingDiscoverPage(),
        ),
      );
    } on Exception {
      if (!mounted) return;
      setState(() => _loadFailed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/hamro_deals_logo.png',
                width: 200,
                height: 200,
              ),
              if (_loadFailed) ...[
                const SizedBox(height: 20),
                const Text('Could not load the app. Check your settings.'),
                TextButton(
                  onPressed: () {
                    setState(() => _loadFailed = false);
                    _openInitialPage();
                  },
                  child: const Text('Try again'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
