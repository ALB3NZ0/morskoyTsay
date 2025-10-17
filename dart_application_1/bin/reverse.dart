import 'dart:io';

void main() {
  stdout.write('Введите строку: ');
  String? input = stdin.readLineSync();

  // Проверка на пустую строку или null
  if (input == null || input.isEmpty) {
    print('Неправильное значение');
    return;
  }

  // Переворачиваем строку
  String reversed = input.split('').reversed.join('');

  print(reversed);
}
