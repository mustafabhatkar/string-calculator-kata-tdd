import 'package:string_calculator/string_calculator.dart';

void main(List<String> arguments) {
  final calculator = StringCalculator();

  if (arguments.isNotEmpty) {
    try {
      final input = arguments[0].replaceAll(r'\n', '\n');
      final result = calculator.add(input);
      print('Input: "$input"');
      print('Result: $result');
    } catch (e) {
      print('Error: $e');
    }
  } else {
    print('Usage: dart run bin/main.dart "<numbers>"');
    print('Example: dart run bin/main.dart "1,2,3"');
  }
}
