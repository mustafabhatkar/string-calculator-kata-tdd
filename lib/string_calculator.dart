/// A calculator that parses numbers from strings and performs addition.
class StringCalculator {
  /// Adds numbers in a string separated by fixed or custom delimiters.
  ///
  /// Returns 0 if [numbers] is empty.
  /// Throws an [Exception] if any negative numbers are provided.
  ///
  /// Delimiter defaults to a comma (`,`), but can be customized using the
  /// syntax `//[delimiter]\n[numbers]` at the start of the string.
  /// Newlines (`\n`) are also supported as delimiters.
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final (delimiter, numbersString) = _parseDelimiter(numbers);
    final numberList = _parseNumbers(numbersString, delimiter);

    _validateNoNegatives(numberList);

    return numberList.fold(0, (sum, n) => sum + n);
  }

  /// Parses the delimiter and the effective numbers string.
  (String delimiter, String numbersOnly) _parseDelimiter(String numbers) {
    if (numbers.startsWith('//')) {
      if (numbers.contains('[')) {
        for (var i = 3; i < numbers.length; i++) {
          if (numbers[i] == ']') {
            final delimiter = numbers.substring(3, i);
            final numbersString = numbers.substring(i + 2);
            return (delimiter, numbersString);
          }
        }
      }
      final delimiter = numbers[2];
      final numbersString = numbers.substring(4);
      return (delimiter, numbersString);
    }
    return (',', numbers);
  }

  /// Normalizes delimiters and parses the string into a list of integers.
  List<int> _parseNumbers(String numbersString, String delimiter) {
    final normalized = numbersString.replaceAll('\n', delimiter);
    return normalized
        .split(delimiter)
        .where(
          (s) => s.isNotEmpty && int.parse(s) <= 1000,
        ) // Handle trailing/multiple delimiters if needed
        .map(int.parse)
        .toList();
  }

  /// Validates that no negative numbers are present in the list.
  void _validateNoNegatives(List<int> numbers) {
    final negatives = numbers.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception('negatives not allowed ${negatives.join(',')}');
    }
  }
}
