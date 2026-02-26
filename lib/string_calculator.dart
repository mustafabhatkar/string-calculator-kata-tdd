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

    final (delimiters, numbersString) = _parseDelimiter(numbers);
    final numberList = _parseNumbers(numbersString, delimiters);

    _validateNoNegatives(numberList);

    return numberList.fold(0, (sum, n) => sum + n);
  }

  /// Parses the delimiters and the effective numbers string.
  (List<String> delimiters, String numbersOnly) _parseDelimiter(
    String numbers,
  ) {
    if (numbers.startsWith('//')) {
      final newlineIndex = numbers.indexOf('\n');
      final header = numbers.substring(2, newlineIndex);
      final numbersString = numbers.substring(newlineIndex + 1);

      if (header.contains('[')) {
        final delimiters = <String>[];
        int startIndex = 0;
        while (true) {
          final openIndex = header.indexOf('[', startIndex);
          if (openIndex == -1) break;
          final closeIndex = header.indexOf(']', openIndex);
          if (closeIndex == -1) break;

          delimiters.add(header.substring(openIndex + 1, closeIndex));
          startIndex = closeIndex + 1;
        }
        return (delimiters, numbersString);
      } else {
        return ([header], numbersString);
      }
    }
    return ([','], numbers);
  }

  /// Normalizes delimiters and parses the string into a list of integers.
  List<int> _parseNumbers(String numbersString, List<String> delimiters) {
    var normalized = numbersString;
    // Use the first delimiter as the primary one for splitting
    final primaryDelimiter = delimiters.isNotEmpty ? delimiters.first : ',';

    // Normalize newlines to primary delimiter
    normalized = normalized.replaceAll('\n', primaryDelimiter);

    // Normalize all other delimiters to primary delimiter
    for (final delimiter in delimiters) {
      if (delimiter != primaryDelimiter) {
        normalized = normalized.replaceAll(delimiter, primaryDelimiter);
      }
    }

    return normalized
        .split(primaryDelimiter)
        .where((s) => s.isNotEmpty)
        .map(int.parse)
        .where((n) => n <= 1000)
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
