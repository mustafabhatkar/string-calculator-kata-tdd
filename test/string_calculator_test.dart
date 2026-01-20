import 'package:string_calculator/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  test('string calculator', () {
    final calculator = StringCalculator();
    expect(calculator.add(''), equals(0));
  });
}
