import 'package:hamro_deals/pages/welcome_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const onboardingCompletedPreferenceKey = 'onboarding_completed';

Future<bool> hasCompletedOnboarding() async {
  final preferences = await SharedPreferences.getInstance();
  return preferences.getBool(onboardingCompletedPreferenceKey) ?? false;
}

Future<void> completeOnboarding(BuildContext context) async {
  try {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setBool(
      onboardingCompletedPreferenceKey,
      true,
    );
    if (!saved) {
      if (!context.mounted) return;
      _showSaveError(context);
      return;
    }
  } on Exception {
    if (!context.mounted) return;
    _showSaveError(context);
    return;
  }

  if (!context.mounted) return;
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute<void>(builder: (_) => const WelcomePage()),
    (_) => false,
  );
}

void _showSaveError(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Could not save your onboarding choice. Please try again.'),
    ),
  );
}
