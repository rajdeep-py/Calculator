import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/calculator_controller.dart';
import '../theme/app_theme.dart';

enum ButtonType { number, operator, function, equals, clear }

class CalculatorButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonType type;
  final bool isWide;

  const CalculatorButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.type,
    this.isWide = false,
  });

  @override
  Widget build(BuildContext context) {
    final CalculatorController controller = Get.find();
    
    return Obx(() => Expanded(
      flex: isWide ? 2 : 1,
      child: Container(
        margin: const EdgeInsets.all(4),
        child: Material(
          color: _getButtonColor(controller.isDarkMode.value),
          borderRadius: BorderRadius.circular(isWide ? 40 : 60),
          child: InkWell(
            borderRadius: BorderRadius.circular(isWide ? 40 : 60),
            onTap: onPressed,
            child: Container(
              height: 70,
              alignment: Alignment.center,
              child: Text(
                text,
                style: TextStyle(
                  fontSize: type == ButtonType.function ? 18 : 24,
                  fontWeight: FontWeight.w400,
                  color: _getTextColor(controller.isDarkMode.value),
                ),
              ),
            ),
          ),
        ),
      ),
    ));
  }

  Color _getButtonColor(bool isDarkMode) {
    if (isDarkMode) {
      switch (type) {
        case ButtonType.number:
          return AppTheme.darkNumberButton;
        case ButtonType.operator:
        case ButtonType.equals:
          return AppTheme.darkOperatorButton;
        case ButtonType.function:
        case ButtonType.clear:
          return AppTheme.darkFunctionButton;
      }
    } else {
      switch (type) {
        case ButtonType.number:
          return AppTheme.lightNumberButton;
        case ButtonType.operator:
        case ButtonType.equals:
          return AppTheme.lightOperatorButton;
        case ButtonType.function:
        case ButtonType.clear:
          return AppTheme.lightFunctionButton;
      }
    }
  }

  Color _getTextColor(bool isDarkMode) {
    if (type == ButtonType.operator || type == ButtonType.equals) {
      return Colors.white;
    }
    
    return isDarkMode ? AppTheme.darkButtonText : AppTheme.lightButtonText;
  }
}
