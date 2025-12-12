import 'package:calculator_app/buttons.dart';
import 'package:math_expressions/math_expressions.dart';

class Functionality {
  static String myInput = "";
  static bool isDotUsed = false;
  static bool isOperatorUsed = false;

  /// Handles button input
  static void appendInput(String s, Function setState) {
    setState(() {
      switch (s) {
        // DIGITS
        case String digit when Buttons.digiButtons.contains(s):
          myInput += digit;
          isOperatorUsed = false;
          break;

        // CLEAR ALL
        case "AC":
          myInput = "";
          isDotUsed = false;
          isOperatorUsed = false;
          break;

        // BACKSPACE
        case "⌫":
          if (myInput.isNotEmpty) {
            myInput = myInput.substring(0, myInput.length - 1);
          }
          break;

        // DOT
        case ".":
          if (!isDotUsed) {
            if (myInput.isEmpty || isOperatorUsed) {
              // If input is empty or last pressed was operator → start with 0.
              myInput += "0.";
            } else {
              myInput += ".";
            }
            isDotUsed = true;
          }
          break;

        // OPERATORS (+ - * /)
        case String op when Buttons.operatorButtons.contains(s):
          if (op == "=" && myInput.isNotEmpty) {
            myInput = calculateResult(myInput);
            isOperatorUsed = false;
            isDotUsed = false;
          } else if (!isOperatorUsed && myInput.isNotEmpty) {
            myInput += op;
            isOperatorUsed = true;
            isDotUsed = false;
          }
          break;
      }
    });
  }

  /// Evaluates the math expression safely
  static String calculateResult(String expression) {
    try {
      ExpressionParser parser = GrammarParser();
      ContextModel contextModel = ContextModel();
      Expression exp = parser.parse(expression);

      // Use RealEvaluator (instead of deprecated evaluate)
      var evaluator = RealEvaluator(contextModel);
      num result = evaluator.evaluate(exp);

      return result.toString();
    } catch (e) {
      return "Error";
    }
  }

  static bool isInteger(double num) {
    if (num % 1 == 0) {
      return true;
    } else {
      return false;
    }
  }
}
