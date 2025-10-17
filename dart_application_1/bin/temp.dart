import 'dart:io';

void main() {
  // Ввод температуры
  stdout.write('Введите значение температуры: ');
  String? tempInput = stdin.readLineSync();

  if (tempInput == null || tempInput.isEmpty) {
    print('Неправильное значение');
    return;
  }

  double? temp = double.tryParse(tempInput);
  if (temp == null) {
    print('Неправильное значение');
    return;
  }

  // Ввод шкалы
  stdout.write('Введите шкалу для перевода (c/f): ');
  String? scaleInput = stdin.readLineSync();
  if (scaleInput == null || scaleInput.isEmpty) {
    print('Неправильное значение');
    return;
  }

  String scale = scaleInput.toLowerCase();

  if (scale == 'c') {
    // Перевод из Фаренгейта в Цельсий
    double result = (temp - 32) * 5 / 9;
    print('${result.toStringAsFixed(2)}c');
  } else if (scale == 'f') {
    // Перевод из Цельсия в Фаренгейт
    double result = (temp * 9 / 5) + 32;
    print('${result.toStringAsFixed(2)}f');
  } else {
    print('Неправильное значение');
  }
}
