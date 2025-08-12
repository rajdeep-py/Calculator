import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/calculator_controller.dart';
import '../widgets/calculator_display.dart';
import '../widgets/calculator_keypad.dart';
import '../widgets/mode_toggle.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CalculatorController controller = Get.put(CalculatorController());
    
    return Obx(() => Scaffold(
      backgroundColor: controller.isDarkMode.value ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: controller.isDarkMode.value ? Colors.black : Colors.white,
        elevation: 0,
        title: Text(
          controller.isScientificMode.value ? 'Scientific Calculator' : 'Calculator',
          style: TextStyle(
            color: controller.isDarkMode.value ? Colors.white : Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => controller.toggleTheme(),
            icon: Icon(
              controller.isDarkMode.value ? Icons.light_mode : Icons.dark_mode,
              color: controller.isDarkMode.value ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            return Column(
              children: [
                // Mode Toggle
                const ModeToggle(),
                
                // Calculator Display
                Expanded(
                  flex: orientation == Orientation.portrait ? 2 : 1,
                  child: const CalculatorDisplay(),
                ),
                
                // Calculator Keypad
                Expanded(
                  flex: orientation == Orientation.portrait ? 3 : 2,
                  child: const CalculatorKeypad(),
                ),
              ],
            );
          },
        ),
      ),
    ));
  }
}
