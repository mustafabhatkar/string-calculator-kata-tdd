import 'package:string_calculator/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  group('String Calculator - Step 1', () {
    test('returns 0 for empty string', () {
      final calculator = StringCalculator();
      expect(calculator.add(''), equals(0));
    });
    test('returns the number itself for single number', () {
      final calculator = StringCalculator();
      expect(calculator.add('1'), equals(1));
    });

    test('returns sum of two comma-separated numbers', () {
      final calculator = StringCalculator();
      expect(calculator.add('1,2'), equals(3));
    });
  });

  group('String Calculator - Step 2', () {
    test('returns sum of any amount of comma-separated numbers', () {
      final calculator = StringCalculator();
      expect(calculator.add('1,2,3,4'), equals(10));
    });
  });

  group('String Calculator - Step 3', () {
    test('handles newlines between numbers', () {
      final calculator = StringCalculator();
      expect(calculator.add('1\n2,3'), equals(6));
    });
  });
}
