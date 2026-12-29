import 'package:flutter_svg/flutter_svg.dart';
import 'package:hamro_deals/theme/theme_data.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingHeroImage extends StatelessWidget {
  const OnboardingHeroImage({
    super.key,
    required this.image,
    required this.location,
  });

  final String image;
  final String location;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
                    SvgPicture.asset('assets/icons/onboarding_location.svg'),
                    const SizedBox(width: 6),
                    Text(
                      location,
                      style: const TextStyle(
                        color: AppTheme.navy,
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
    );
  }
}

class OnboardingProgressIndicator extends StatelessWidget {
  const OnboardingProgressIndicator({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildStep(1),
        const SizedBox(width: 4),
        _buildStep(2),
        const SizedBox(width: 8),
        Text(
          '$step of 2',
          style: const TextStyle(color: AppTheme.muted, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildStep(int indicatorStep) {
    final isActive = step == indicatorStep;
    return Container(
      width: isActive ? 16 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: isActive
            ? AppTheme.blue
            : step > indicatorStep
            ? AppTheme.muted
            : AppTheme.inactive,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
