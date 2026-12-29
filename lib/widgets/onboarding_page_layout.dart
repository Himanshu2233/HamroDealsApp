import 'package:flutter_svg/flutter_svg.dart';
import 'package:hamro_deals/theme/theme_data.dart';
import 'package:hamro_deals/widgets/app_brand_header.dart';
import 'package:hamro_deals/widgets/app_primary_button_widget.dart';
import 'package:hamro_deals/widgets/onboarding_widgets.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPageLayout extends StatelessWidget {
  const OnboardingPageLayout({
    super.key,
    required this.step,
    required this.image,
    required this.location,
    required this.eyebrow,
    required this.headline,
    required this.description,
    required this.primaryLabel,
    required this.onPrimaryPressed,
    required this.secondaryLabel,
    required this.onSecondaryPressed,
  });

  final int step;
  final String image;
  final String location;
  final String eyebrow;
  final String headline;
  final String description;
  final String primaryLabel;
  final VoidCallback onPrimaryPressed;
  final String secondaryLabel;
  final VoidCallback onSecondaryPressed;

  static const _blue = AppTheme.blue;
  static const _navy = AppTheme.navy;
  static const _muted = AppTheme.muted;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppBrandHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    OnboardingHeroImage(image: image, location: location),
                    const SizedBox(height: 26),
                    Text(
                      eyebrow,
                      style: const TextStyle(
                        color: _blue,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      headline,
                      style: const TextStyle(
                        color: _navy,
                        fontSize: 32,
                        height: 1.15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      description,
                      style: const TextStyle(
                        color: _muted,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 44),
              child: Column(
                children: [
                  OnboardingProgressIndicator(step: step),
                  const SizedBox(height: 12),
                  AppPrimaryButton(
                    label: primaryLabel,
                    trailing: SvgPicture.asset(
                      'assets/icons/onboarding_continue.svg',
                    ),
                    onPressed: onPrimaryPressed,
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 44,
                    child: TextButton(
                      onPressed: onSecondaryPressed,
                      style: TextButton.styleFrom(
                        foregroundColor: _blue,
                        textStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      child: Text(secondaryLabel),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
