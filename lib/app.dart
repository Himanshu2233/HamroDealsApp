import 'package:hamro_deals/pages/login_page.dart';
import 'package:hamro_deals/pages/sign_up_page.dart';
import 'package:hamro_deals/pages/splash_screen_page.dart';
import 'package:hamro_deals/pages/welcome_page.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: SplashScreenPage());
  }
}
