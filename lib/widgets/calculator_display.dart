import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/calculator_controller.dart';

class CalculatorDisplay extends StatelessWidget {
  const CalculatorDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final CalculatorController controller = Get.find();
    
    return Obx(() => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Main display
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              controller.display.value,
              style: TextStyle(
                fontSize: _getFontSize(controller.display.value),
                fontWeight: FontWeight.w300,
                color: controller.isDarkMode.value ? Colors.white : Colors.black,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    ));
  }
  
  double _getFontSize(String display) {
    if (display.length <= 8) {
      return 64;
    } else if (display.length <= 12) {
      return 48;
    } else if (display.length <= 16) {
      return 36;
    } else {
      return 28;
    }
  }
}
