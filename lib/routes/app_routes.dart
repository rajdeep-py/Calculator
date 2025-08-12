import 'package:get/get.dart';
import '../screens/splash_screen.dart';
import '../screens/calculator_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String calculator = '/calculator';

  static List<GetPage> routes = [
    GetPage(
      name: splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: calculator,
      page: () => const CalculatorScreen(),
    ),
  ];
}