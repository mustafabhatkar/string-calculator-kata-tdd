import 'package:string_calculator/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  group('Step 1', () {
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

  group('Step 2', () {
    test('returns sum of any amount of comma-separated numbers', () {
      final calculator = StringCalculator();
      expect(calculator.add('1,2,3,4'), equals(10));
    });
  });

  group('Step 3', () {
    test('handles newlines between numbers', () {
      final calculator = StringCalculator();
      expect(calculator.add('1\n2,3'), equals(6));
    });
  });

  group('Step 4', () {
    test('supports custom delimiter', () {
      final calculator = StringCalculator();
      expect(calculator.add('//;\n1;2'), equals(3));
    });
  });

  group('Step 5', () {
    test('throws exception for single negative number', () {
      final calculator = StringCalculator();
      expect(
        () => calculator.add('-1,2'),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('negatives not allowed -1'),
          ),
        ),
      );
    });

    test('throws exception for multiple negative numbers', () {
      final calculator = StringCalculator();
      expect(
        () => calculator.add('1,-2,3,-4'),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('negatives not allowed -2,-4'),
          ),
        ),
      );
    });
  });

  group('Step 6', () {
    test('number greater than 1000 should be ignored', () {
      final calculator = StringCalculator();
      expect(calculator.add('1001,2'), equals(2));
    });
  });

  group('Step 7', () {
    test('delimeter can be of any length', () {
      final calculator = StringCalculator();
      expect(calculator.add('//[***]\n1***2***3'), equals(6));
    });
  });

  group('Step 8', () {
    test('Allow multiple delimiters', () {
      final calculator = StringCalculator();
      expect(calculator.add('//[*][;]\n1*2;3'), equals(6));
    });
  });
}
