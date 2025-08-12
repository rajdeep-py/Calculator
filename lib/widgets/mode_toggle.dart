import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/calculator_controller.dart';

class ModeToggle extends StatelessWidget {
  const ModeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final CalculatorController controller = Get.find();
    
    return Obx(() => Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: controller.isDarkMode.value 
            ? Colors.grey[900] 
            : Colors.grey[200],
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (controller.isScientificMode.value) {
                  controller.toggleMode();
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: !controller.isScientificMode.value
                      ? Colors.orange
                      : Colors.transparent,
                ),
                child: Text(
                  'Standard',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: !controller.isScientificMode.value
                        ? Colors.white
                        : (controller.isDarkMode.value ? Colors.white : Colors.black),
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (!controller.isScientificMode.value) {
                  controller.toggleMode();
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: controller.isScientificMode.value
                      ? Colors.orange
                      : Colors.transparent,
                ),
                child: Text(
                  'Scientific',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: controller.isScientificMode.value
                        ? Colors.white
                        : (controller.isDarkMode.value ? Colors.white : Colors.black),
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ));
  }
}
