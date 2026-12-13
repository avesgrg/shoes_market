import 'package:material_ui/material_ui.dart';
import 'package:shoes_market/splash_screen_page.dart';
import 'package:shoes_market/login_page.dart';
import 'package:shoes_market/signup_page.dart';

void main() {
  runApp(const ShoesMarketApp());
}

class ShoesMarketApp extends StatelessWidget {
  const ShoesMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: const SplashScreenPage(),

      routes: {
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
      },
    );
  }
}
