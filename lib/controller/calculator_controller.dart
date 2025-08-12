import 'package:get/get.dart';
import 'dart:math';

class CalculatorController extends GetxController {
  // Observable variables
  var display = '0'.obs;
  var isScientificMode = false.obs;
  var isDarkMode = true.obs;
  
  // Private variables for calculation logic
  double _currentNumber = 0;
  double _previousNumber = 0;
  String _operation = '';
  bool _waitingForOperand = false;
  bool _hasDecimal = false;
  
  // Toggle between standard and scientific modes
  void toggleMode() {
    isScientificMode.value = !isScientificMode.value;
  }
  
  // Toggle between dark and light themes
  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
  }
  
  // Clear display and reset calculator
  void clear() {
    display.value = '0';
    _currentNumber = 0;
    _previousNumber = 0;
    _operation = '';
    _waitingForOperand = false;
    _hasDecimal = false;
  }
  
  // Clear entry (only current number)
  void clearEntry() {
    display.value = '0';
    _currentNumber = 0;
    _waitingForOperand = false;
    _hasDecimal = false;
  }
  
  // Delete last digit
  void backspace() {
    if (display.value.length > 1) {
      display.value = display.value.substring(0, display.value.length - 1);
      _currentNumber = double.tryParse(display.value) ?? 0;
    } else {
      display.value = '0';
      _currentNumber = 0;
    }
    
    if (!display.value.contains('.')) {
      _hasDecimal = false;
    }
  }
  
  // Input number
  void inputNumber(String number) {
    if (_waitingForOperand) {
      display.value = number;
      _waitingForOperand = false;
      _hasDecimal = false;
    } else {
      if (display.value == '0') {
        display.value = number;
      } else {
        display.value += number;
      }
    }
    
    _currentNumber = double.tryParse(display.value) ?? 0;
  }
  
  // Input decimal point
  void inputDecimal() {
    if (_waitingForOperand) {
      display.value = '0.';
      _waitingForOperand = false;
      _hasDecimal = true;
    } else if (!_hasDecimal) {
      display.value += '.';
      _hasDecimal = true;
    }
  }
  
  // Handle basic operations
  void operation(String op) {
    if (_operation.isNotEmpty) {
      calculate();
    }
    
    _previousNumber = _currentNumber;
    _operation = op;
    _waitingForOperand = true;
  }
  
  // Calculate result
  void calculate() {
    if (_operation.isEmpty || _waitingForOperand) return;
    
    double result = 0;
    
    switch (_operation) {
      case '+':
        result = _previousNumber + _currentNumber;
        break;
      case '-':
        result = _previousNumber - _currentNumber;
        break;
      case '×':
        result = _previousNumber * _currentNumber;
        break;
      case '÷':
        if (_currentNumber == 0) {
          display.value = 'Error';
          return;
        }
        result = _previousNumber / _currentNumber;
        break;
      case '%':
        result = _previousNumber % _currentNumber;
        break;
      case '^':
        result = pow(_previousNumber, _currentNumber).toDouble();
        break;
    }
    
    _displayResult(result);
    _operation = '';
    _waitingForOperand = true;
  }
  
  // Scientific functions
  void scientificOperation(String op) {
    double value = _currentNumber;
    double result = 0;
    
    switch (op) {
      case 'sin':
        result = sin(value * pi / 180); // Convert to radians
        break;
      case 'cos':
        result = cos(value * pi / 180);
        break;
      case 'tan':
        result = tan(value * pi / 180);
        break;
      case 'log':
        if (value <= 0) {
          display.value = 'Error';
          return;
        }
        result = log(value) / ln10;
        break;
      case 'ln':
        if (value <= 0) {
          display.value = 'Error';
          return;
        }
        result = log(value);
        break;
      case '√':
        if (value < 0) {
          display.value = 'Error';
          return;
        }
        result = sqrt(value);
        break;
      case 'x²':
        result = pow(value, 2).toDouble();
        break;
      case '1/x':
        if (value == 0) {
          display.value = 'Error';
          return;
        }
        result = 1 / value;
        break;
      case '!':
        if (value < 0 || value != value.round()) {
          display.value = 'Error';
          return;
        }
        result = _factorial(value.round());
        break;
      case 'π':
        result = pi;
        break;
      case 'e':
        result = e;
        break;
    }
    
    _displayResult(result);
    _waitingForOperand = true;
  }
  
  // Plus/minus toggle
  void toggleSign() {
    if (_currentNumber != 0) {
      _currentNumber = -_currentNumber;
      display.value = _formatNumber(_currentNumber);
    }
  }
  
  // Helper function to calculate factorial
  double _factorial(int n) {
    if (n <= 1) return 1;
    double result = 1;
    for (int i = 2; i <= n; i++) {
      result *= i;
    }
    return result;
  }
  
  // Helper function to display result
  void _displayResult(double result) {
    if (result.isInfinite || result.isNaN) {
      display.value = 'Error';
      return;
    }
    
    _currentNumber = result;
    display.value = _formatNumber(result);
    _hasDecimal = display.value.contains('.');
  }
  
  // Helper function to format numbers
  String _formatNumber(double number) {
    if (number == number.round()) {
      return number.round().toString();
    } else {
      String formatted = number.toStringAsFixed(8);
      // Remove trailing zeros
      formatted = formatted.replaceAll(RegExp(r'0*$'), '');
      formatted = formatted.replaceAll(RegExp(r'\.$'), '');
      return formatted;
    }
  }
}
