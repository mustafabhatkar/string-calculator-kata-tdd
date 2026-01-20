class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    var defaultDelimiter = ',';
    var numbersString = numbers;

    if (numbers.startsWith('//')) {
      defaultDelimiter = numbers[2];
      numbersString = numbers.substring(4);
    }

    final normalized = numbersString.replaceAll('\n', defaultDelimiter);
    final numberList = normalized.split(defaultDelimiter).map(int.parse);
    return numberList.reduce((sum, number) => sum + number);
  }
}
