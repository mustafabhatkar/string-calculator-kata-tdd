class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    final cleanedNumberList = numbers.replaceAll('\n', ',');
    final numberList = cleanedNumberList.split(',').map(int.parse);
    return numberList.reduce((sum, number) => sum + number);
  }
}
