import 'package:flutter_svg/flutter_svg.dart';
import 'package:hamro_deals/theme/theme_data.dart';
import 'package:material_ui/material_ui.dart';

class AppBrandHeader extends StatelessWidget {
  const AppBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
                    style: TextStyle(color: AppTheme.blue),
                  ),
                ],
              ),
              style: TextStyle(
                color: AppTheme.navy,
                fontSize: 23,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
