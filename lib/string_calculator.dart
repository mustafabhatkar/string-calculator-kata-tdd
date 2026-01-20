class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final (delimiter, numbersString) = _parseDelimiter(numbers);
    final numberList = _parseNumbers(numbersString, delimiter);

    _validateNegatives(numberList);

    return numberList.fold(0, (sum, n) => sum + n);
  }

  (String, String) _parseDelimiter(String numbers) {
    if (numbers.startsWith('//')) {
      return (numbers[2], numbers.substring(4));
    }
    return (',', numbers);
  }

  List<int> _parseNumbers(String numbersString, String delimiter) {
    final normalized = numbersString.replaceAll('\n', delimiter);
    return normalized.split(delimiter).map(int.parse).toList();
  }

  void _validateNegatives(List<int> numbers) {
    final negatives = numbers.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception('negatives not allowed ${negatives.join(',')}');
    }
  }
}
