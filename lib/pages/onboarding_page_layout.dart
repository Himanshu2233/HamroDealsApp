import 'package:flutter_svg/flutter_svg.dart';
import 'package:hamro_deals/widgets/app_primary_button_widget.dart';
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

  static const _navy = Color(0xFF13233B);
  static const _blue = Color(0xFF2563EB);
  static const _muted = Color(0xFF637187);
  static const _inactive = Color(0xFFB0BACC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 58,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    SvgPicture.asset('assets/icons/login_brand_mark.svg'),
                    const SizedBox(width: 7),
                    const Text.rich(
                      TextSpan(
                        text: 'Hamro',
                        children: [
                          TextSpan(
                            text: 'Deal',
                            style: TextStyle(color: _blue),
                          ),
                        ],
                      ),
                      style: TextStyle(
                        color: _navy,
                        fontSize: 23,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 240,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(image, fit: BoxFit.cover),
                            Positioned(
                              left: 14,
                              bottom: 14,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SvgPicture.asset(
                                      'assets/icons/onboarding_location.svg',
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      location,
                                      style: const TextStyle(
                                        color: _navy,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildStepIndicator(1),
                      const SizedBox(width: 4),
                      _buildStepIndicator(2),
                      const SizedBox(width: 8),
                      Text(
                        '$step of 2',
                        style: const TextStyle(color: _muted, fontSize: 12),
                      ),
                    ],
                  ),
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

  Widget _buildStepIndicator(int indicatorStep) {
    final isActive = step == indicatorStep;
    return Container(
      width: isActive ? 16 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: isActive
            ? _blue
            : step > indicatorStep
            ? _muted
            : _inactive,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
