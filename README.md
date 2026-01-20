# String Calculator - TDD Kata

A Dart implementation of the String Calculator kata following Test-Driven Development (TDD) principles.

## About

This project is part of the [Incubyte TDD Assessment](https://blog.incubyte.co/blog/tdd-assessment/).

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
   - `"negative numbers not allowed <number>"`

## Setup

```bash
dart pub get
```

## Running Tests

```bash
dart test
```
