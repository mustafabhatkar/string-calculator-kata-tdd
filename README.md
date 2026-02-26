# String Calculator - TDD Kata

A Dart implementation of the String Calculator kata following Test-Driven Development (TDD) principles.

## About

This project implements the String Calculator kata to demonstrate Test-Driven Development (TDD) practices in Dart.

## Requirements

Create a String Calculator with an `add(String numbers)` method that:

1. Returns the sum of comma-separated numbers in a string
   - `""` → `0`
   - `"1"` → `1`
   - `"1,5"` → `6`

2. Allow the add method to handle any amount of numbers.

3. Allow the add method to handle new lines between numbers (instead of commas). ("1\n2,3" should return 6)

4. Supports different delimiters
   - `"//;\n1;2"` → `3`

5. Calling add with a negative number will throw an exception: 
   - `"negatives not allowed <number>"`

## Setup

```bash
dart pub get
```

## Usage

### Library Usage

```dart
import 'package:string_calculator/string_calculator.dart';

void main() {
  final calculator = StringCalculator();

  print(calculator.add(""));        // Output: 0
  print(calculator.add("1,2,5"));   // Output: 8
  print(calculator.add("1\n2,3"));  // Output: 6
  print(calculator.add("//;\n1;2")); // Output: 3
}
```

### CLI Usage

```bash
# Basic sum
dart run bin/main.dart "1,2,3"

# Using newlines
dart run bin/main.dart "1\n2,3"

# Custom delimiter
dart run bin/main.dart "//;\n1;2"
```

## Running Tests

```bash
dart test
```

