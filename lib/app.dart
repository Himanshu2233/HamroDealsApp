import 'package:hamro_deals/pages/splash_screen_page.dart';
import 'package:hamro_deals/theme/theme_data.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      home: const SplashScreenPage(),
    );
  }
}
