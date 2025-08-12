import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/calculator_controller.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    final CalculatorController controller = Get.put(CalculatorController());
    
    return Obx(() => GetMaterialApp(
      title: 'Scientific Calculator',
      debugShowCheckedModeBanner: false,
      theme: controller.isDarkMode.value 
          ? AppTheme.darkTheme 
          : AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      getPages: AppRoutes.routes,
    ));
  }
}
