import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/calculator_controller.dart';
import '../widgets/calculator_button.dart';

class CalculatorKeypad extends StatelessWidget {
  const CalculatorKeypad({super.key});

  @override
  Widget build(BuildContext context) {
    final CalculatorController controller = Get.find();
    
    return Obx(() => Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: controller.isScientificMode.value
          ? _buildScientificKeypad(controller)
          : _buildStandardKeypad(controller),
    ));
  }

  Widget _buildStandardKeypad(CalculatorController controller) {
    return Column(
      children: [
        // Row 1: Clear, +/-, %, ÷
        Expanded(
          child: Row(
            children: [
              CalculatorButton(
                text: 'C',
                onPressed: () => controller.clear(),
                type: ButtonType.clear,
              ),
              CalculatorButton(
                text: '+/-',
                onPressed: () => controller.toggleSign(),
                type: ButtonType.function,
              ),
              CalculatorButton(
                text: '%',
                onPressed: () => controller.operation('%'),
                type: ButtonType.function,
              ),
              CalculatorButton(
                text: '÷',
                onPressed: () => controller.operation('÷'),
                type: ButtonType.operator,
              ),
            ],
          ),
        ),
        // Row 2: 7, 8, 9, ×
        Expanded(
          child: Row(
            children: [
              CalculatorButton(
                text: '7',
                onPressed: () => controller.inputNumber('7'),
                type: ButtonType.number,
              ),
              CalculatorButton(
                text: '8',
                onPressed: () => controller.inputNumber('8'),
                type: ButtonType.number,
              ),
              CalculatorButton(
                text: '9',
                onPressed: () => controller.inputNumber('9'),
                type: ButtonType.number,
              ),
              CalculatorButton(
                text: '×',
                onPressed: () => controller.operation('×'),
                type: ButtonType.operator,
              ),
            ],
          ),
        ),
        // Row 3: 4, 5, 6, -
        Expanded(
          child: Row(
            children: [
              CalculatorButton(
                text: '4',
                onPressed: () => controller.inputNumber('4'),
                type: ButtonType.number,
              ),
              CalculatorButton(
                text: '5',
                onPressed: () => controller.inputNumber('5'),
                type: ButtonType.number,
              ),
              CalculatorButton(
                text: '6',
                onPressed: () => controller.inputNumber('6'),
                type: ButtonType.number,
              ),
              CalculatorButton(
                text: '-',
                onPressed: () => controller.operation('-'),
                type: ButtonType.operator,
              ),
            ],
          ),
        ),
        // Row 4: 1, 2, 3, +
        Expanded(
          child: Row(
            children: [
              CalculatorButton(
                text: '1',
                onPressed: () => controller.inputNumber('1'),
                type: ButtonType.number,
              ),
              CalculatorButton(
                text: '2',
                onPressed: () => controller.inputNumber('2'),
                type: ButtonType.number,
              ),
              CalculatorButton(
                text: '3',
                onPressed: () => controller.inputNumber('3'),
                type: ButtonType.number,
              ),
              CalculatorButton(
                text: '+',
                onPressed: () => controller.operation('+'),
                type: ButtonType.operator,
              ),
            ],
          ),
        ),
        // Row 5: 0, ., =
        Expanded(
          child: Row(
            children: [
              CalculatorButton(
                text: '0',
                onPressed: () => controller.inputNumber('0'),
                type: ButtonType.number,
                isWide: true,
              ),
              CalculatorButton(
                text: '.',
                onPressed: () => controller.inputDecimal(),
                type: ButtonType.number,
              ),
              CalculatorButton(
                text: '=',
                onPressed: () => controller.calculate(),
                type: ButtonType.equals,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildScientificKeypad(CalculatorController controller) {
    return OrientationBuilder(
      builder: (context, orientation) {
        if (orientation == Orientation.landscape) {
          return _buildLandscapeScientificKeypad(controller);
        } else {
          return _buildPortraitScientificKeypad(controller);
        }
      },
    );
  }

  Widget _buildPortraitScientificKeypad(CalculatorController controller) {
    return Column(
      children: [
        // Row 1: Scientific functions
        Expanded(
          child: Row(
            children: [
              CalculatorButton(
                text: 'sin',
                onPressed: () => controller.scientificOperation('sin'),
                type: ButtonType.function,
              ),
              CalculatorButton(
                text: 'cos',
                onPressed: () => controller.scientificOperation('cos'),
                type: ButtonType.function,
              ),
              CalculatorButton(
                text: 'tan',
                onPressed: () => controller.scientificOperation('tan'),
                type: ButtonType.function,
              ),
              CalculatorButton(
                text: 'log',
                onPressed: () => controller.scientificOperation('log'),
                type: ButtonType.function,
              ),
            ],
          ),
        ),
        // Row 2: More scientific functions
        Expanded(
          child: Row(
            children: [
              CalculatorButton(
                text: 'ln',
                onPressed: () => controller.scientificOperation('ln'),
                type: ButtonType.function,
              ),
              CalculatorButton(
                text: '√',
                onPressed: () => controller.scientificOperation('√'),
                type: ButtonType.function,
              ),
              CalculatorButton(
                text: 'x²',
                onPressed: () => controller.scientificOperation('x²'),
                type: ButtonType.function,
              ),
              CalculatorButton(
                text: 'x^y',
                onPressed: () => controller.operation('^'),
                type: ButtonType.function,
              ),
            ],
          ),
        ),
        // Row 3: Constants and functions
        Expanded(
          child: Row(
            children: [
              CalculatorButton(
                text: 'π',
                onPressed: () => controller.scientificOperation('π'),
                type: ButtonType.function,
              ),
              CalculatorButton(
                text: 'e',
                onPressed: () => controller.scientificOperation('e'),
                type: ButtonType.function,
              ),
              CalculatorButton(
                text: 'x!',
                onPressed: () => controller.scientificOperation('!'),
                type: ButtonType.function,
              ),
              CalculatorButton(
                text: '1/x',
                onPressed: () => controller.scientificOperation('1/x'),
                type: ButtonType.function,
              ),
            ],
          ),
        ),
        // Standard calculator rows below
        ..._getStandardRows(controller),
      ],
    );
  }

  Widget _buildLandscapeScientificKeypad(CalculatorController controller) {
    return Row(
      children: [
        // Scientific functions column
        Expanded(
          flex: 2,
          child: Column(
            children: [
              Expanded(
                child: Row(
                  children: [
                    CalculatorButton(
                      text: 'sin',
                      onPressed: () => controller.scientificOperation('sin'),
                      type: ButtonType.function,
                    ),
                    CalculatorButton(
                      text: 'cos',
                      onPressed: () => controller.scientificOperation('cos'),
                      type: ButtonType.function,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    CalculatorButton(
                      text: 'tan',
                      onPressed: () => controller.scientificOperation('tan'),
                      type: ButtonType.function,
                    ),
                    CalculatorButton(
                      text: 'log',
                      onPressed: () => controller.scientificOperation('log'),
                      type: ButtonType.function,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    CalculatorButton(
                      text: 'ln',
                      onPressed: () => controller.scientificOperation('ln'),
                      type: ButtonType.function,
                    ),
                    CalculatorButton(
                      text: '√',
                      onPressed: () => controller.scientificOperation('√'),
                      type: ButtonType.function,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    CalculatorButton(
                      text: 'x²',
                      onPressed: () => controller.scientificOperation('x²'),
                      type: ButtonType.function,
                    ),
                    CalculatorButton(
                      text: 'x^y',
                      onPressed: () => controller.operation('^'),
                      type: ButtonType.function,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    CalculatorButton(
                      text: 'π',
                      onPressed: () => controller.scientificOperation('π'),
                      type: ButtonType.function,
                    ),
                    CalculatorButton(
                      text: 'e',
                      onPressed: () => controller.scientificOperation('e'),
                      type: ButtonType.function,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Standard calculator
        Expanded(
          flex: 3,
          child: _buildStandardKeypad(controller),
        ),
      ],
    );
  }

  List<Widget> _getStandardRows(CalculatorController controller) {
    return [
      // Row: C, +/-, %, ÷
      Expanded(
        child: Row(
          children: [
            CalculatorButton(
              text: 'C',
              onPressed: () => controller.clear(),
              type: ButtonType.clear,
            ),
            CalculatorButton(
              text: '+/-',
              onPressed: () => controller.toggleSign(),
              type: ButtonType.function,
            ),
            CalculatorButton(
              text: '%',
              onPressed: () => controller.operation('%'),
              type: ButtonType.function,
            ),
            CalculatorButton(
              text: '÷',
              onPressed: () => controller.operation('÷'),
              type: ButtonType.operator,
            ),
          ],
        ),
      ),
      // Row: 7, 8, 9, ×
      Expanded(
        child: Row(
          children: [
            CalculatorButton(
              text: '7',
              onPressed: () => controller.inputNumber('7'),
              type: ButtonType.number,
            ),
            CalculatorButton(
              text: '8',
              onPressed: () => controller.inputNumber('8'),
              type: ButtonType.number,
            ),
            CalculatorButton(
              text: '9',
              onPressed: () => controller.inputNumber('9'),
              type: ButtonType.number,
            ),
            CalculatorButton(
              text: '×',
              onPressed: () => controller.operation('×'),
              type: ButtonType.operator,
            ),
          ],
        ),
      ),
      // Row: 4, 5, 6, -
      Expanded(
        child: Row(
          children: [
            CalculatorButton(
              text: '4',
              onPressed: () => controller.inputNumber('4'),
              type: ButtonType.number,
            ),
            CalculatorButton(
              text: '5',
              onPressed: () => controller.inputNumber('5'),
              type: ButtonType.number,
            ),
            CalculatorButton(
              text: '6',
              onPressed: () => controller.inputNumber('6'),
              type: ButtonType.number,
            ),
            CalculatorButton(
              text: '-',
              onPressed: () => controller.operation('-'),
              type: ButtonType.operator,
            ),
          ],
        ),
      ),
      // Row: 1, 2, 3, +
      Expanded(
        child: Row(
          children: [
            CalculatorButton(
              text: '1',
              onPressed: () => controller.inputNumber('1'),
              type: ButtonType.number,
            ),
            CalculatorButton(
              text: '2',
              onPressed: () => controller.inputNumber('2'),
              type: ButtonType.number,
            ),
            CalculatorButton(
              text: '3',
              onPressed: () => controller.inputNumber('3'),
              type: ButtonType.number,
            ),
            CalculatorButton(
              text: '+',
              onPressed: () => controller.operation('+'),
              type: ButtonType.operator,
            ),
          ],
        ),
      ),
      // Row: 0, ., =
      Expanded(
        child: Row(
          children: [
            CalculatorButton(
              text: '0',
              onPressed: () => controller.inputNumber('0'),
              type: ButtonType.number,
              isWide: true,
            ),
            CalculatorButton(
              text: '.',
              onPressed: () => controller.inputDecimal(),
              type: ButtonType.number,
            ),
            CalculatorButton(
              text: '=',
              onPressed: () => controller.calculate(),
              type: ButtonType.equals,
            ),
          ],
        ),
      ),
    ];
  }
}
