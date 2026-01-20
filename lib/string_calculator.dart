class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    var delimiter = ',';
    var numbersString = numbers;

    if (numbers.startsWith('//')) {
      delimiter = numbers[2];
      numbersString = numbers.substring(4);
    }

    final cleaned = numbersString.replaceAll('\n', delimiter);
    final list = cleaned.split(delimiter).map(int.parse);
    return list.reduce((sum, number) => sum + number);
  }
}
