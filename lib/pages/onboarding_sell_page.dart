import 'package:hamro_deals/widgets/onboarding_page_layout.dart';
import 'package:hamro_deals/utils/onboarding_flow.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingSellPage extends StatelessWidget {
  const OnboardingSellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingPageLayout(
      step: 2,
      image: 'assets/images/onboarding_sell.png',
      location: 'Baneshwor, Kathmandu',
      eyebrow: 'SELL LOCALLY',
      headline: 'Give your stuff\na second home.',
      description:
          'Add a photo and a price to list\nan item for nearby buyers.',
      primaryLabel: 'Continue',
      onPrimaryPressed: () => completeOnboarding(context),
      secondaryLabel: 'Back',
      onSecondaryPressed: () => Navigator.of(context).pop(),
    );
  }
}
