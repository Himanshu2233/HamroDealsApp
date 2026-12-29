import 'package:hamro_deals/widgets/onboarding_page_layout.dart';
import 'package:hamro_deals/pages/onboarding_sell_page.dart';
import 'package:hamro_deals/utils/onboarding_flow.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingDiscoverPage extends StatelessWidget {
  const OnboardingDiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingPageLayout(
      step: 1,
      image: 'assets/images/onboarding_discover.png',
      location: 'Bhaisepati, Lalitpur',
      eyebrow: 'BUY NEARBY',
      headline: 'Discover deals\nnear you.',
      description: 'Find secondhand deals near you.\nMessage the seller to arrange pickup.',
      primaryLabel: 'Next',
      onPrimaryPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const OnboardingSellPage()),
        );
      },
      secondaryLabel: 'Skip',
      onSecondaryPressed: () => completeOnboarding(context),
    );
  }
}
