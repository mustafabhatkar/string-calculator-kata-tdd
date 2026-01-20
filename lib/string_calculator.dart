class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    final numberList = numbers.split(',').map(int.parse);
    return numberList.reduce((sum, number) => sum + number);
  }
}
